unit FluiMotion.Engine;

interface

uses
  Winapi.Windows,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.Math,
  System.Generics.Collections,
  Vcl.Controls,
  Vcl.ExtCtrls,
  FluiMotion.Types;

type
  TFluiMotionProgressProc = reference to procedure(AProgress: Single);
  TFluiMotionNotifyProc = reference to procedure;

  TFluiMotionTrack = class
  public
    Target: TComponent;
    DurationMs: Integer;
    DelayMs: Integer;
    Ease: TFluiEase;
    UseSpring: Boolean;
    Spring: TFluiSpring;
    RepeatCount: Integer; // 0 = 1x, -1 = infinito, >0 = repetições extras
    AutoReverse: Boolean;
    OnProgress: TFluiMotionProgressProc;
    OnComplete: TFluiMotionNotifyProc;
    NextTrack: TFluiMotionTrack;

    // Estado interno de execução
    Started: Boolean;
    Paused: Boolean;
    Reversing: Boolean;
    RepeatsDone: Integer;
    ElapsedMs: Single;
    DelayElapsedMs: Single;

    constructor Create;
    destructor Destroy; override;
  end;

  TFluiMotionEngine = class;

  TFluiMotionObserver = class(TComponent)
  private
    FEngine: TFluiMotionEngine;
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AEngine: TFluiMotionEngine); reintroduce;
  end;

  TFluiMotionEngine = class
  private
    class var FInstance: TFluiMotionEngine;
  private
    FObserver: TFluiMotionObserver;
    FTimer: TTimer;
    FTracks: TObjectList<TFluiMotionTrack>;
    FRestBounds: TDictionary<TControl, TRect>;
    FLastTick: Cardinal;
    FGlobalEnabled: Boolean;
    FReducedMotion: Boolean;
    FSpeedMultiplier: Single;
    FPaused: Boolean;

    procedure EnsureTimer;
    procedure UpdateTimerState;
    procedure TimerTick(Sender: TObject);
    procedure DetachComponent(AComponent: TComponent);
    procedure RegisterTarget(ATarget: TComponent);
    procedure SetSpeedMultiplier(const Value: Single);
  public
    constructor Create;
    destructor Destroy; override;

    class function Instance: TFluiMotionEngine;
    class procedure ReleaseInstance;

    procedure Enqueue(ATrack: TFluiMotionTrack);
    procedure StopTarget(ATarget: TComponent);
    procedure StopAll;
    procedure PauseAll;
    procedure ResumeAll;
    function ActiveCount: Integer;
    function HasRunningFor(ATarget: TComponent): Boolean;

    // Preserva âncora original do controle para evitar drift em cliques rápidos
    function CaptureOrGetRestBounds(AControl: TControl): TRect;
    procedure ClearRestBounds(AControl: TControl);

    property GlobalEnabled: Boolean read FGlobalEnabled write FGlobalEnabled;
    property ReducedMotion: Boolean read FReducedMotion write FReducedMotion;
    property SpeedMultiplier: Single read FSpeedMultiplier write SetSpeedMultiplier;
    property Paused: Boolean read FPaused;
  end;

implementation

{ TFluiMotionTrack }

constructor TFluiMotionTrack.Create;
begin
  inherited Create;
  Target := nil;
  DurationMs := 280;
  DelayMs := 0;
  Ease := feOutCubic;
  UseSpring := False;
  Spring := TFluiSpring.Snappy;
  RepeatCount := 0;
  AutoReverse := False;
  NextTrack := nil;
  Started := False;
  Paused := False;
  Reversing := False;
  RepeatsDone := 0;
  ElapsedMs := 0.0;
  DelayElapsedMs := 0.0;
end;

destructor TFluiMotionTrack.Destroy;
begin
  FreeAndNil(NextTrack);
  inherited Destroy;
end;

{ TFluiMotionObserver }

constructor TFluiMotionObserver.Create(AEngine: TFluiMotionEngine);
begin
  inherited Create(nil);
  FEngine := AEngine;
end;

procedure TFluiMotionObserver.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and Assigned(FEngine) then
    FEngine.DetachComponent(AComponent);
end;

{ TFluiMotionEngine }

constructor TFluiMotionEngine.Create;
begin
  inherited Create;
  FObserver := TFluiMotionObserver.Create(Self);
  FTimer := nil;
  FTracks := TObjectList<TFluiMotionTrack>.Create(True);
  FRestBounds := TDictionary<TControl, TRect>.Create;
  FLastTick := 0;
  FGlobalEnabled := True;
  FReducedMotion := False;
  FSpeedMultiplier := 1.0;
  FPaused := False;
end;

destructor TFluiMotionEngine.Destroy;
begin
  if Assigned(FTimer) then
    FTimer.Enabled := False;
  FreeAndNil(FTimer);
  FreeAndNil(FTracks);
  FreeAndNil(FRestBounds);
  FreeAndNil(FObserver);
  inherited Destroy;
end;

class function TFluiMotionEngine.Instance: TFluiMotionEngine;
begin
  if FInstance = nil then
    FInstance := TFluiMotionEngine.Create;
  Result := FInstance;
end;

class procedure TFluiMotionEngine.ReleaseInstance;
begin
  FreeAndNil(FInstance);
end;

procedure TFluiMotionEngine.SetSpeedMultiplier(const Value: Single);
begin
  FSpeedMultiplier := EnsureRange(Value, 0.1, 5.0);
end;

procedure TFluiMotionEngine.EnsureTimer;
begin
  if FTimer = nil then
  begin
    FTimer := TTimer.Create(FObserver);
    FTimer.Enabled := False;
    FTimer.Interval := 16; // ~60fps compartilhado
    FTimer.OnTimer := TimerTick;
  end;
end;

procedure TFluiMotionEngine.UpdateTimerState;
var
  LShouldRun: Boolean;
begin
  LShouldRun := (not FPaused) and (FTracks.Count > 0);
  if LShouldRun then
  begin
    EnsureTimer;
    if not FTimer.Enabled then
    begin
      FLastTick := GetTickCount;
      FTimer.Enabled := True;
    end;
  end
  else if Assigned(FTimer) then
    FTimer.Enabled := False;
end;

procedure TFluiMotionEngine.RegisterTarget(ATarget: TComponent);
begin
  if (ATarget <> nil) and Assigned(FObserver) then
    ATarget.FreeNotification(FObserver);
end;

procedure TFluiMotionEngine.DetachComponent(AComponent: TComponent);
var
  I: Integer;
begin
  if AComponent = nil then
    Exit;

  if (AComponent is TControl) and Assigned(FRestBounds) then
    FRestBounds.Remove(TControl(AComponent));

  if Assigned(FTracks) then
  begin
    for I := FTracks.Count - 1 downto 0 do
      if FTracks[I].Target = AComponent then
        FTracks.Delete(I);
  end;

  UpdateTimerState;
end;

function TFluiMotionEngine.CaptureOrGetRestBounds(AControl: TControl): TRect;
begin
  if AControl = nil then
  begin
    Result := Rect(0, 0, 0, 0);
    Exit;
  end;

  if not FRestBounds.TryGetValue(AControl, Result) then
  begin
    Result := AControl.BoundsRect;
    FRestBounds.Add(AControl, Result);
    RegisterTarget(AControl);
  end;
end;

procedure TFluiMotionEngine.ClearRestBounds(AControl: TControl);
begin
  if (AControl <> nil) and Assigned(FRestBounds) then
    FRestBounds.Remove(AControl);
end;

procedure TFluiMotionEngine.Enqueue(ATrack: TFluiMotionTrack);
var
  LNext: TFluiMotionTrack;
begin
  if ATrack = nil then
    Exit;

  // Nunca roda timer em Design-Time
  if (ATrack.Target <> nil) and (csDesigning in ATrack.Target.ComponentState) then
  begin
    ATrack.Free;
    Exit;
  end;

  // Modo ReducedMotion ou desabilitado: conclui instantaneamente de forma segura
  if (not FGlobalEnabled) or FReducedMotion then
  begin
    try
      if Assigned(ATrack.OnProgress) then
        ATrack.OnProgress(1.0);
      if Assigned(ATrack.OnComplete) then
        ATrack.OnComplete();
      LNext := ATrack.NextTrack;
      ATrack.NextTrack := nil;
    finally
      ATrack.Free;
    end;
    if LNext <> nil then
      Enqueue(LNext);
    Exit;
  end;

  RegisterTarget(ATrack.Target);
  FTracks.Add(ATrack);
  UpdateTimerState;
end;

procedure TFluiMotionEngine.StopTarget(ATarget: TComponent);
var
  I: Integer;
begin
  if ATarget = nil then
    Exit;

  for I := FTracks.Count - 1 downto 0 do
    if FTracks[I].Target = ATarget then
      FTracks.Delete(I);

  UpdateTimerState;
end;

procedure TFluiMotionEngine.StopAll;
begin
  FTracks.Clear;
  FRestBounds.Clear;
  UpdateTimerState;
end;

procedure TFluiMotionEngine.PauseAll;
begin
  FPaused := True;
  UpdateTimerState;
end;

procedure TFluiMotionEngine.ResumeAll;
begin
  FPaused := False;
  FLastTick := GetTickCount;
  UpdateTimerState;
end;

function TFluiMotionEngine.ActiveCount: Integer;
begin
  Result := FTracks.Count;
end;

function TFluiMotionEngine.HasRunningFor(ATarget: TComponent): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to FTracks.Count - 1 do
    if FTracks[I].Target = ATarget then
    begin
      Result := True;
      Exit;
    end;
end;

procedure TFluiMotionEngine.TimerTick(Sender: TObject);
var
  LNow: Cardinal;
  LDeltaMs: Single;
  I: Integer;
  LTrack: TFluiMotionTrack;
  LRawT: Single;
  LEvalT: Single;
  LDone: Boolean;
  LOnComplete: TFluiMotionNotifyProc;
  LNext: TFluiMotionTrack;
  LCompletedNexts: TList<TFluiMotionTrack>;
  LCallbacks: TList<TFluiMotionNotifyProc>;
begin
  if FPaused or (FTracks.Count = 0) then
  begin
    UpdateTimerState;
    Exit;
  end;

  LNow := GetTickCount;
  if FLastTick = 0 then
    LDeltaMs := 16.0
  else
    LDeltaMs := EnsureRange(Single(LNow - FLastTick), 1.0, 64.0);
  FLastTick := LNow;
  LDeltaMs := LDeltaMs * FSpeedMultiplier;

  LCompletedNexts := TList<TFluiMotionTrack>.Create;
  LCallbacks := TList<TFluiMotionNotifyProc>.Create;
  try
    for I := FTracks.Count - 1 downto 0 do
    begin
      LTrack := FTracks[I];
      if LTrack.Paused then
        Continue;

      // Delay inicial
      if LTrack.DelayElapsedMs < LTrack.DelayMs then
      begin
        LTrack.DelayElapsedMs := LTrack.DelayElapsedMs + LDeltaMs;
        if LTrack.DelayElapsedMs < LTrack.DelayMs then
          Continue;
      end;

      LTrack.Started := True;
      LTrack.ElapsedMs := LTrack.ElapsedMs + LDeltaMs;
      LDone := False;

      if LTrack.UseSpring then
      begin
        LEvalT := LTrack.Spring.Solve(LTrack.ElapsedMs / 1000.0);
        if LTrack.Reversing then
          LEvalT := 1.0 - LEvalT;

        if LTrack.Spring.IsSettled(LTrack.ElapsedMs / 1000.0) then
        begin
          if LTrack.Reversing then
            LEvalT := 0.0
          else
            LEvalT := 1.0;
          LDone := True;
        end;
      end
      else
      begin
        if LTrack.DurationMs <= 0 then
          LRawT := 1.0
        else
          LRawT := EnsureRange(LTrack.ElapsedMs / LTrack.DurationMs, 0.0, 1.0);

        if LTrack.Reversing then
          LEvalT := TFluiEaseEvaluator.Evaluate(LTrack.Ease, 1.0 - LRawT)
        else
          LEvalT := TFluiEaseEvaluator.Evaluate(LTrack.Ease, LRawT);

        if LRawT >= 1.0 then
          LDone := True;
      end;

      if Assigned(LTrack.OnProgress) then
        LTrack.OnProgress(LEvalT);

      if LDone then
      begin
        if LTrack.AutoReverse and (not LTrack.Reversing) then
        begin
          LTrack.Reversing := True;
          LTrack.ElapsedMs := 0.0;
        end
        else if (LTrack.RepeatCount < 0) or (LTrack.RepeatsDone < LTrack.RepeatCount) then
        begin
          Inc(LTrack.RepeatsDone);
          LTrack.Reversing := False;
          LTrack.ElapsedMs := 0.0;
        end
        else
        begin
          LOnComplete := LTrack.OnComplete;
          LNext := LTrack.NextTrack;
          LTrack.NextTrack := nil;

          if Assigned(LOnComplete) then
            LCallbacks.Add(LOnComplete);
          if LNext <> nil then
            LCompletedNexts.Add(LNext);

          FTracks.Delete(I);
        end;
      end;
    end;

    // Dispara callbacks e fases sequenciais fora do loop de iteração
    for I := 0 to LCallbacks.Count - 1 do
    begin
      LOnComplete := LCallbacks[I];
      LOnComplete();
    end;

    for I := 0 to LCompletedNexts.Count - 1 do
      Enqueue(LCompletedNexts[I]);
  finally
    LCallbacks.Free;
    LCompletedNexts.Free;
  end;

  UpdateTimerState;
end;

initialization

finalization
  TFluiMotionEngine.ReleaseInstance;

end.
