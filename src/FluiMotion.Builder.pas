unit FluiMotion.Builder;

interface

uses
  Winapi.Windows,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.TypInfo,
  System.Math,
  System.Generics.Collections,
  Vcl.Graphics,
  Vcl.Controls,
  FluiMotion.Types,
  FluiMotion.Engine;

type
  IFluiMotionBuilder = interface
    ['{D7C9E4A2-5B18-4F63-8A2E-9C4D6F1B3E80}']
    function Translate(ADX, ADY: Integer; ADurationMs: Integer = 280): IFluiMotionBuilder;
    function MoveTo(AX, AY: Integer; ADurationMs: Integer = 280): IFluiMotionBuilder;
    function Resize(AWidth, AHeight: Integer; ADurationMs: Integer = 280): IFluiMotionBuilder;
    function Shake(AAmplitude: Integer = 8; ADurationMs: Integer = 420): IFluiMotionBuilder;
    function Pulse(ADeltaPx: Integer = 6; ADurationMs: Integer = 340): IFluiMotionBuilder;
    function Bounce(AHeightPx: Integer = 14; ADurationMs: Integer = 480): IFluiMotionBuilder;
    function HoverLift(ADeltaY: Integer = -4; ADurationMs: Integer = 180): IFluiMotionBuilder;
    function SlideIn(ADir: TFluiTransitionDirection; ADistance: Integer = 36; ADurationMs: Integer = 320): IFluiMotionBuilder;
    function ColorTo(ATargetColor: TColor; ADurationMs: Integer = 260): IFluiMotionBuilder;
    function Custom(ADurationMs: Integer; const AOnProgress: TFluiMotionProgressProc): IFluiMotionBuilder;

    function WithEase(AEase: TFluiEase): IFluiMotionBuilder;
    function WithSpring(const ASpring: TFluiSpring): IFluiMotionBuilder;
    function Delay(ADelayMs: Integer): IFluiMotionBuilder;
    function RepeatCount(ACount: Integer): IFluiMotionBuilder;
    function AutoReverse(AValue: Boolean = True): IFluiMotionBuilder;
    function &Then: IFluiMotionBuilder;
    function OnComplete(const AProc: TFluiMotionNotifyProc): IFluiMotionBuilder;
    procedure Start;
  end;

  TFluiMotionBuilder = class(TInterfacedObject, IFluiMotionBuilder)
  private
    FControl: TControl;
    FPhases: TObjectList<TObjectList<TFluiMotionTrack>>;
    FCurrentPhase: TObjectList<TFluiMotionTrack>;
    FLastTrack: TFluiMotionTrack;
    FStopExistingOnStart: Boolean;

    function AddTrack(ADurationMs: Integer; const AProgress: TFluiMotionProgressProc): TFluiMotionTrack;
    class function ReadControlColor(AControl: TControl): TColor;
    class procedure WriteControlColor(AControl: TControl; AColor: TColor);
  public
    constructor Create(AControl: TControl);
    destructor Destroy; override;

    function Translate(ADX, ADY: Integer; ADurationMs: Integer = 280): IFluiMotionBuilder;
    function MoveTo(AX, AY: Integer; ADurationMs: Integer = 280): IFluiMotionBuilder;
    function Resize(AWidth, AHeight: Integer; ADurationMs: Integer = 280): IFluiMotionBuilder;
    function Shake(AAmplitude: Integer = 8; ADurationMs: Integer = 420): IFluiMotionBuilder;
    function Pulse(ADeltaPx: Integer = 6; ADurationMs: Integer = 340): IFluiMotionBuilder;
    function Bounce(AHeightPx: Integer = 14; ADurationMs: Integer = 480): IFluiMotionBuilder;
    function HoverLift(ADeltaY: Integer = -4; ADurationMs: Integer = 180): IFluiMotionBuilder;
    function SlideIn(ADir: TFluiTransitionDirection; ADistance: Integer = 36; ADurationMs: Integer = 320): IFluiMotionBuilder;
    function ColorTo(ATargetColor: TColor; ADurationMs: Integer = 260): IFluiMotionBuilder;
    function Custom(ADurationMs: Integer; const AOnProgress: TFluiMotionProgressProc): IFluiMotionBuilder;

    function WithEase(AEase: TFluiEase): IFluiMotionBuilder;
    function WithSpring(const ASpring: TFluiSpring): IFluiMotionBuilder;
    function Delay(ADelayMs: Integer): IFluiMotionBuilder;
    function RepeatCount(ACount: Integer): IFluiMotionBuilder;
    function AutoReverse(AValue: Boolean = True): IFluiMotionBuilder;
    function &Then: IFluiMotionBuilder;
    function OnComplete(const AProc: TFluiMotionNotifyProc): IFluiMotionBuilder;
    procedure Start;
  end;

implementation

{ TFluiMotionBuilder }

constructor TFluiMotionBuilder.Create(AControl: TControl);
begin
  inherited Create;
  FControl := AControl;
  FPhases := TObjectList<TObjectList<TFluiMotionTrack>>.Create(True);
  FCurrentPhase := TObjectList<TFluiMotionTrack>.Create(True);
  FPhases.Add(FCurrentPhase);
  FLastTrack := nil;
  FStopExistingOnStart := False;
end;

destructor TFluiMotionBuilder.Destroy;
begin
  FreeAndNil(FPhases);
  inherited Destroy;
end;

class function TFluiMotionBuilder.ReadControlColor(AControl: TControl): TColor;
var
  LProp: PPropInfo;
begin
  Result := clWhite;
  if AControl = nil then
    Exit;

  LProp := GetPropInfo(AControl, 'BackgroundColor');
  if (LProp <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    Result := TColor(GetOrdProp(AControl, LProp));
    Exit;
  end;

  LProp := GetPropInfo(AControl, 'ButtonColor');
  if (LProp <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    Result := TColor(GetOrdProp(AControl, LProp));
    Exit;
  end;

  LProp := GetPropInfo(AControl, 'Color');
  if (LProp <> nil) and (LProp^.PropType^.Kind = tkInteger) then
    Result := TColor(GetOrdProp(AControl, LProp));
end;

class procedure TFluiMotionBuilder.WriteControlColor(AControl: TControl;
  AColor: TColor);
var
  LProp: PPropInfo;
begin
  if AControl = nil then
    Exit;

  LProp := GetPropInfo(AControl, 'BackgroundColor');
  if (LProp <> nil) and (LProp^.SetProc <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    SetOrdProp(AControl, LProp, Integer(AColor));
    AControl.Invalidate;
    Exit;
  end;

  LProp := GetPropInfo(AControl, 'ButtonColor');
  if (LProp <> nil) and (LProp^.SetProc <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    SetOrdProp(AControl, LProp, Integer(AColor));
    AControl.Invalidate;
    Exit;
  end;

  LProp := GetPropInfo(AControl, 'Color');
  if (LProp <> nil) and (LProp^.SetProc <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    SetOrdProp(AControl, LProp, Integer(AColor));
    AControl.Invalidate;
  end;
end;

function TFluiMotionBuilder.AddTrack(ADurationMs: Integer;
  const AProgress: TFluiMotionProgressProc): TFluiMotionTrack;
begin
  Result := TFluiMotionTrack.Create;
  Result.Target := FControl;
  Result.DurationMs := Max(16, ADurationMs);
  Result.Ease := feOutCubic;
  Result.OnProgress := AProgress;
  FCurrentPhase.Add(Result);
  FLastTrack := Result;
end;

function TFluiMotionBuilder.Translate(ADX, ADY, ADurationMs: Integer): IFluiMotionBuilder;
var
  LCtrl: TControl;
  LInit: Boolean;
  LStartX, LStartY: Integer;
begin
  Result := Self;
  if FControl = nil then
    Exit;

  LCtrl := FControl;
  LInit := False;
  LStartX := 0;
  LStartY := 0;

  AddTrack(ADurationMs,
    procedure(AProgress: Single)
    begin
      if not LInit then
      begin
        LStartX := LCtrl.Left;
        LStartY := LCtrl.Top;
        LInit := True;
      end;
      LCtrl.SetBounds(
        LStartX + Round(ADX * AProgress),
        LStartY + Round(ADY * AProgress),
        LCtrl.Width,
        LCtrl.Height
      );
    end);
end;

function TFluiMotionBuilder.MoveTo(AX, AY, ADurationMs: Integer): IFluiMotionBuilder;
var
  LCtrl: TControl;
  LInit: Boolean;
  LStartX, LStartY: Integer;
begin
  Result := Self;
  if FControl = nil then
    Exit;

  LCtrl := FControl;
  LInit := False;
  LStartX := 0;
  LStartY := 0;

  AddTrack(ADurationMs,
    procedure(AProgress: Single)
    begin
      if not LInit then
      begin
        LStartX := LCtrl.Left;
        LStartY := LCtrl.Top;
        LInit := True;
      end;
      LCtrl.SetBounds(
        LStartX + Round((AX - LStartX) * AProgress),
        LStartY + Round((AY - LStartY) * AProgress),
        LCtrl.Width,
        LCtrl.Height
      );
    end);
end;

function TFluiMotionBuilder.Resize(AWidth, AHeight, ADurationMs: Integer): IFluiMotionBuilder;
var
  LCtrl: TControl;
  LInit: Boolean;
  LStartW, LStartH: Integer;
begin
  Result := Self;
  if FControl = nil then
    Exit;

  LCtrl := FControl;
  LInit := False;
  LStartW := 0;
  LStartH := 0;

  AddTrack(ADurationMs,
    procedure(AProgress: Single)
    begin
      if not LInit then
      begin
        LStartW := LCtrl.Width;
        LStartH := LCtrl.Height;
        LInit := True;
      end;
      LCtrl.SetBounds(
        LCtrl.Left,
        LCtrl.Top,
        Max(4, LStartW + Round((AWidth - LStartW) * AProgress)),
        Max(4, LStartH + Round((AHeight - LStartH) * AProgress))
      );
    end);
end;

function TFluiMotionBuilder.Shake(AAmplitude, ADurationMs: Integer): IFluiMotionBuilder;
var
  LCtrl: TControl;
  LRest: TRect;
  LTrack: TFluiMotionTrack;
begin
  Result := Self;
  if FControl = nil then
    Exit;

  FStopExistingOnStart := True;
  LCtrl := FControl;
  LRest := TFluiMotionEngine.Instance.CaptureOrGetRestBounds(LCtrl);

  LTrack := AddTrack(ADurationMs,
    procedure(AProgress: Single)
    var
      LOffset: Integer;
    begin
      if AProgress >= 1.0 then
        LOffset := 0
      else
        LOffset := Round(Sin(AProgress * Pi * 6.0) * AAmplitude * (1.0 - AProgress));

      LCtrl.SetBounds(LRest.Left + LOffset, LRest.Top, LRest.Width, LRest.Height);
    end);
  LTrack.Ease := feLinear;
end;

function TFluiMotionBuilder.Pulse(ADeltaPx, ADurationMs: Integer): IFluiMotionBuilder;
var
  LCtrl: TControl;
  LRest: TRect;
  LTrack: TFluiMotionTrack;
begin
  Result := Self;
  if FControl = nil then
    Exit;

  FStopExistingOnStart := True;
  LCtrl := FControl;
  LRest := TFluiMotionEngine.Instance.CaptureOrGetRestBounds(LCtrl);

  LTrack := AddTrack(ADurationMs,
    procedure(AProgress: Single)
    var
      LExpand: Integer;
    begin
      if AProgress >= 1.0 then
        LExpand := 0
      else
        LExpand := Round(Sin(AProgress * Pi) * ADeltaPx);

      LCtrl.SetBounds(
        LRest.Left - LExpand,
        LRest.Top - LExpand,
        LRest.Width + LExpand * 2,
        LRest.Height + LExpand * 2
      );
    end);
  LTrack.Ease := feInOutSine;
end;

function TFluiMotionBuilder.Bounce(AHeightPx, ADurationMs: Integer): IFluiMotionBuilder;
var
  LCtrl: TControl;
  LRest: TRect;
  LTrack: TFluiMotionTrack;
begin
  Result := Self;
  if FControl = nil then
    Exit;

  FStopExistingOnStart := True;
  LCtrl := FControl;
  LRest := TFluiMotionEngine.Instance.CaptureOrGetRestBounds(LCtrl);

  LTrack := AddTrack(ADurationMs,
    procedure(AProgress: Single)
    var
      LDY: Integer;
    begin
      if AProgress >= 1.0 then
        LDY := 0
      else
        LDY := -Round(Abs(Sin(AProgress * Pi * 2.0)) * AHeightPx * (1.0 - AProgress * 0.55));

      LCtrl.SetBounds(LRest.Left, LRest.Top + LDY, LRest.Width, LRest.Height);
    end);
  LTrack.Ease := feLinear;
end;

function TFluiMotionBuilder.HoverLift(ADeltaY, ADurationMs: Integer): IFluiMotionBuilder;
var
  LCtrl: TControl;
  LRest: TRect;
  LStartY: Integer;
  LTargetY: Integer;
  LInit: Boolean;
begin
  Result := Self;
  if FControl = nil then
    Exit;

  FStopExistingOnStart := True;
  LCtrl := FControl;
  LRest := TFluiMotionEngine.Instance.CaptureOrGetRestBounds(LCtrl);
  LTargetY := LRest.Top + ADeltaY;
  LStartY := 0;
  LInit := False;

  AddTrack(ADurationMs,
    procedure(AProgress: Single)
    begin
      if not LInit then
      begin
        LStartY := LCtrl.Top;
        LInit := True;
      end;
      LCtrl.SetBounds(LRest.Left, LStartY + Round((LTargetY - LStartY) * AProgress),
        LRest.Width, LRest.Height);
    end);
end;

function TFluiMotionBuilder.SlideIn(ADir: TFluiTransitionDirection;
  ADistance, ADurationMs: Integer): IFluiMotionBuilder;
var
  LCtrl: TControl;
  LRest: TRect;
  LFromX, LFromY: Integer;
  LTrack: TFluiMotionTrack;
begin
  Result := Self;
  if FControl = nil then
    Exit;

  FStopExistingOnStart := True;
  LCtrl := FControl;
  LRest := TFluiMotionEngine.Instance.CaptureOrGetRestBounds(LCtrl);
  LFromX := LRest.Left;
  LFromY := LRest.Top;

  case ADir of
    tdFromLeft:   LFromX := LRest.Left - ADistance;
    tdFromRight:  LFromX := LRest.Left + ADistance;
    tdFromTop:    LFromY := LRest.Top - ADistance;
    tdFromBottom: LFromY := LRest.Top + ADistance;
  end;

  LTrack := AddTrack(ADurationMs,
    procedure(AProgress: Single)
    begin
      LCtrl.SetBounds(
        LFromX + Round((LRest.Left - LFromX) * AProgress),
        LFromY + Round((LRest.Top - LFromY) * AProgress),
        LRest.Width,
        LRest.Height
      );
    end);
  LTrack.Ease := feOutCubic;
end;

function TFluiMotionBuilder.ColorTo(ATargetColor: TColor;
  ADurationMs: Integer): IFluiMotionBuilder;
var
  LCtrl: TControl;
  LInit: Boolean;
  LStartColor: TColor;
begin
  Result := Self;
  if FControl = nil then
    Exit;

  LCtrl := FControl;
  LInit := False;
  LStartColor := clWhite;

  AddTrack(ADurationMs,
    procedure(AProgress: Single)
    begin
      if not LInit then
      begin
        LStartColor := ReadControlColor(LCtrl);
        LInit := True;
      end;
      WriteControlColor(LCtrl, FluiLerpColor(LStartColor, ATargetColor, AProgress));
    end);
end;

function TFluiMotionBuilder.Custom(ADurationMs: Integer;
  const AOnProgress: TFluiMotionProgressProc): IFluiMotionBuilder;
begin
  Result := Self;
  AddTrack(ADurationMs, AOnProgress);
end;

function TFluiMotionBuilder.WithEase(AEase: TFluiEase): IFluiMotionBuilder;
var
  I: Integer;
begin
  Result := Self;
  if FLastTrack <> nil then
  begin
    FLastTrack.Ease := AEase;
    FLastTrack.UseSpring := False;
  end
  else
    for I := 0 to FCurrentPhase.Count - 1 do
    begin
      FCurrentPhase[I].Ease := AEase;
      FCurrentPhase[I].UseSpring := False;
    end;
end;

function TFluiMotionBuilder.WithSpring(const ASpring: TFluiSpring): IFluiMotionBuilder;
begin
  Result := Self;
  if FLastTrack <> nil then
  begin
    FLastTrack.UseSpring := True;
    FLastTrack.Spring := ASpring;
  end;
end;

function TFluiMotionBuilder.Delay(ADelayMs: Integer): IFluiMotionBuilder;
begin
  Result := Self;
  if FLastTrack <> nil then
    FLastTrack.DelayMs := Max(0, ADelayMs);
end;

function TFluiMotionBuilder.RepeatCount(ACount: Integer): IFluiMotionBuilder;
begin
  Result := Self;
  if FLastTrack <> nil then
    FLastTrack.RepeatCount := ACount;
end;

function TFluiMotionBuilder.AutoReverse(AValue: Boolean): IFluiMotionBuilder;
begin
  Result := Self;
  if FLastTrack <> nil then
    FLastTrack.AutoReverse := AValue;
end;

function TFluiMotionBuilder.&Then: IFluiMotionBuilder;
begin
  Result := Self;
  if FCurrentPhase.Count > 0 then
  begin
    FCurrentPhase := TObjectList<TFluiMotionTrack>.Create(True);
    FPhases.Add(FCurrentPhase);
    FLastTrack := nil;
  end;
end;

function TFluiMotionBuilder.OnComplete(const AProc: TFluiMotionNotifyProc): IFluiMotionBuilder;
begin
  Result := Self;
  if FLastTrack <> nil then
    FLastTrack.OnComplete := AProc;
end;

procedure TFluiMotionBuilder.Start;
var
  P, I: Integer;
  LPhase: TObjectList<TFluiMotionTrack>;
  LNextPhase: TObjectList<TFluiMotionTrack>;
  LTrack: TFluiMotionTrack;
  LNextHead: TFluiMotionTrack;
  LNextTail: TFluiMotionTrack;
begin
  if (FPhases.Count = 0) or (FPhases[0].Count = 0) then
    Exit;

  if FStopExistingOnStart and (FControl <> nil) then
    TFluiMotionEngine.Instance.StopTarget(FControl);

  // Encadeia fases sequenciais no último track da fase anterior
  for P := FPhases.Count - 2 downto 0 do
  begin
    LPhase := FPhases[P];
    LNextPhase := FPhases[P + 1];
    if (LPhase.Count > 0) and (LNextPhase.Count > 0) then
    begin
      LNextHead := LNextPhase[0];
      LNextPhase.OwnsObjects := False;
      LNextTail := LNextHead;
      for I := 1 to LNextPhase.Count - 1 do
      begin
        LNextTail.NextTrack := LNextPhase[I];
        LNextTail := LNextPhase[I];
      end;
      LNextPhase.Clear;
      LPhase[LPhase.Count - 1].NextTrack := LNextHead;
    end;
  end;

  // Enfileira todos os tracks da fase 0 em paralelo no Engine
  LPhase := FPhases[0];
  LPhase.OwnsObjects := False;
  for I := 0 to LPhase.Count - 1 do
  begin
    LTrack := LPhase[I];
    TFluiMotionEngine.Instance.Enqueue(LTrack);
  end;
  LPhase.Clear;
  FLastTrack := nil;
end;

end.
