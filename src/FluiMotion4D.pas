unit FluiMotion4D;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Math,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  FluiMotion.Types,
  FluiMotion.GDI,
  FluiMotion.Engine,
  FluiMotion.Builder,
  FluiMotion.Helper,
  FluiMotion.Controls;

type
  TFluiMotion = class(TComponent)
  private
    FEnabled: Boolean;
    FReducedMotion: Boolean;
    FPreset: TFluiMotionPreset;
    FSpeedMultiplier: Single;
    FDefaultEase: TFluiEase;
    FBorderBeamColorStart: TColor;
    FBorderBeamColorEnd: TColor;
    FAutoPropagate: Boolean;
    FOnConfigChange: TNotifyEvent;

    function IsSpeedMultiplierStored: Boolean;
    procedure SyncEngineAndBroadcast;
    procedure BroadcastToTree(ARoot: TComponent);

    procedure SetEnabled(const Value: Boolean);
    procedure SetReducedMotion(const Value: Boolean);
    procedure SetPreset(const Value: TFluiMotionPreset);
    procedure SetSpeedMultiplier(const Value: Single);
    procedure SetDefaultEase(const Value: TFluiEase);
    procedure SetBorderBeamColorStart(const Value: TColor);
    procedure SetBorderBeamColorEnd(const Value: TColor);
    procedure SetAutoPropagate(const Value: Boolean);
  protected
    procedure Loaded; override;
    procedure DoConfigChange; virtual;
  public
    constructor Create(AOwner: TComponent); override;

    procedure ApplyMotionConfig(ARoot: TComponent);
    procedure StopAll;
    procedure TriggerShake(AControl: TControl; AAmplitude: Integer = 8);
    procedure TriggerPulse(AControl: TControl; ADeltaPx: Integer = 6);
    procedure TriggerBounce(AControl: TControl; AHeightPx: Integer = 14);
    procedure TriggerSlideIn(AControl: TControl;
      ADir: TFluiTransitionDirection = tdFromLeft; ADistance: Integer = 36);
    procedure AnimateTabTransition(APage: TWinControl; AForward: Boolean = True;
      ADistance: Integer = 44);
  published
    property Enabled: Boolean read FEnabled write SetEnabled default True;
    property ReducedMotion: Boolean read FReducedMotion write SetReducedMotion default False;
    property Preset: TFluiMotionPreset read FPreset write SetPreset default fmpFluent;
    property SpeedMultiplier: Single read FSpeedMultiplier write SetSpeedMultiplier stored IsSpeedMultiplierStored;
    property DefaultEase: TFluiEase read FDefaultEase write SetDefaultEase default feOutCubic;
    property BorderBeamColorStart: TColor read FBorderBeamColorStart write SetBorderBeamColorStart default FLUI_BLUE_600;
    property BorderBeamColorEnd: TColor read FBorderBeamColorEnd write SetBorderBeamColorEnd default FLUI_VIOLET;
    property AutoPropagate: Boolean read FAutoPropagate write SetAutoPropagate default True;
    property OnConfigChange: TNotifyEvent read FOnConfigChange write FOnConfigChange;
  end;

procedure Register;

implementation

{ TFluiMotion }

constructor TFluiMotion.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEnabled := True;
  FReducedMotion := False;
  FPreset := fmpFluent;
  FSpeedMultiplier := 1.0;
  FDefaultEase := feOutCubic;
  FBorderBeamColorStart := FLUI_BLUE_600;
  FBorderBeamColorEnd := FLUI_VIOLET;
  FAutoPropagate := True;
end;

procedure TFluiMotion.Loaded;
begin
  inherited Loaded;
  if FAutoPropagate and (not (csDesigning in ComponentState)) then
    SyncEngineAndBroadcast;
end;

function TFluiMotion.IsSpeedMultiplierStored: Boolean;
begin
  Result := Abs(FSpeedMultiplier - 1.0) > 0.001;
end;

procedure TFluiMotion.DoConfigChange;
begin
  if Assigned(FOnConfigChange) and (not (csLoading in ComponentState)) then
    FOnConfigChange(Self);
end;

procedure TFluiMotion.BroadcastToTree(ARoot: TComponent);
var
  I: Integer;
  LWin: TWinControl;
begin
  if ARoot = nil then
    Exit;

  if ARoot is TWinControl then
  begin
    LWin := TWinControl(ARoot);
    if LWin.HandleAllocated then
      SendMessage(LWin.Handle, WM_FLUI_MOTION_CONFIG,
        WPARAM(Ord(FReducedMotion)), LPARAM(Self));

    for I := 0 to LWin.ControlCount - 1 do
      BroadcastToTree(LWin.Controls[I]);
  end;
end;

procedure TFluiMotion.SyncEngineAndBroadcast;
begin
  if csDesigning in ComponentState then
    Exit;

  TFluiMotionEngine.Instance.GlobalEnabled := FEnabled;
  TFluiMotionEngine.Instance.ReducedMotion := FReducedMotion or (FPreset = fmpReduced);
  TFluiMotionEngine.Instance.SpeedMultiplier := FSpeedMultiplier;

  if FAutoPropagate and (Owner <> nil) then
    BroadcastToTree(Owner);

  DoConfigChange;
end;

procedure TFluiMotion.ApplyMotionConfig(ARoot: TComponent);
begin
  if csDesigning in ComponentState then
    Exit;

  TFluiMotionEngine.Instance.GlobalEnabled := FEnabled;
  TFluiMotionEngine.Instance.ReducedMotion := FReducedMotion or (FPreset = fmpReduced);
  TFluiMotionEngine.Instance.SpeedMultiplier := FSpeedMultiplier;

  if ARoot <> nil then
    BroadcastToTree(ARoot);

  DoConfigChange;
end;

procedure TFluiMotion.SetEnabled(const Value: Boolean);
begin
  if FEnabled <> Value then
  begin
    FEnabled := Value;
    if not (csLoading in ComponentState) then
      SyncEngineAndBroadcast;
  end;
end;

procedure TFluiMotion.SetReducedMotion(const Value: Boolean);
begin
  if FReducedMotion <> Value then
  begin
    FReducedMotion := Value;
    if not (csLoading in ComponentState) then
      SyncEngineAndBroadcast;
  end;
end;

procedure TFluiMotion.SetPreset(const Value: TFluiMotionPreset);
begin
  if FPreset <> Value then
  begin
    FPreset := Value;
    case FPreset of
      fmpSubtle:
        begin
          FReducedMotion := False;
          FSpeedMultiplier := 1.25;
          FDefaultEase := feOutQuad;
        end;
      fmpFluent:
        begin
          FReducedMotion := False;
          FSpeedMultiplier := 1.0;
          FDefaultEase := feOutCubic;
        end;
      fmpBouncy:
        begin
          FReducedMotion := False;
          FSpeedMultiplier := 0.92;
          FDefaultEase := feOutBack;
        end;
      fmpReduced:
        begin
          FReducedMotion := True;
          FSpeedMultiplier := 1.0;
          FDefaultEase := feLinear;
        end;
    end;
    if not (csLoading in ComponentState) then
      SyncEngineAndBroadcast;
  end;
end;

procedure TFluiMotion.SetSpeedMultiplier(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := EnsureRange(Value, 0.2, 4.0);
  if Abs(FSpeedMultiplier - LClamped) > 0.001 then
  begin
    FSpeedMultiplier := LClamped;
    if not (csLoading in ComponentState) then
      SyncEngineAndBroadcast;
  end;
end;

procedure TFluiMotion.SetDefaultEase(const Value: TFluiEase);
begin
  if FDefaultEase <> Value then
  begin
    FDefaultEase := Value;
    if not (csLoading in ComponentState) then
      DoConfigChange;
  end;
end;

procedure TFluiMotion.SetBorderBeamColorStart(const Value: TColor);
begin
  if FBorderBeamColorStart <> Value then
  begin
    FBorderBeamColorStart := Value;
    if not (csLoading in ComponentState) then
      SyncEngineAndBroadcast;
  end;
end;

procedure TFluiMotion.SetBorderBeamColorEnd(const Value: TColor);
begin
  if FBorderBeamColorEnd <> Value then
  begin
    FBorderBeamColorEnd := Value;
    if not (csLoading in ComponentState) then
      SyncEngineAndBroadcast;
  end;
end;

procedure TFluiMotion.SetAutoPropagate(const Value: Boolean);
begin
  if FAutoPropagate <> Value then
    FAutoPropagate := Value;
end;

procedure TFluiMotion.StopAll;
begin
  TFluiMotionEngine.Instance.StopAll;
end;

procedure TFluiMotion.TriggerShake(AControl: TControl; AAmplitude: Integer);
begin
  if AControl <> nil then
    AControl.FluiShake(AAmplitude, 420);
end;

procedure TFluiMotion.TriggerPulse(AControl: TControl; ADeltaPx: Integer);
begin
  if AControl <> nil then
    AControl.FluiPulse(ADeltaPx, 340);
end;

procedure TFluiMotion.TriggerBounce(AControl: TControl; AHeightPx: Integer);
begin
  if AControl <> nil then
    AControl.FluiBounce(AHeightPx, 480);
end;

procedure TFluiMotion.TriggerSlideIn(AControl: TControl;
  ADir: TFluiTransitionDirection; ADistance: Integer);
begin
  if AControl <> nil then
  begin
    if FPreset = fmpBouncy then
      AControl.FluiMotion.SlideIn(ADir, ADistance, 360).WithSpring(TFluiSpring.Bouncy).Start
    else
      AControl.FluiMotion.SlideIn(ADir, ADistance, 320).WithEase(FDefaultEase).Start;
  end;
end;

procedure TFluiMotion.AnimateTabTransition(APage: TWinControl;
  AForward: Boolean; ADistance: Integer);
var
  LDir: TFluiTransitionDirection;
begin
  if APage = nil then
    Exit;

  if AForward then
    LDir := tdFromRight
  else
    LDir := tdFromLeft;

  if FPreset = fmpBouncy then
    APage.FluiMotion.SlideIn(LDir, ADistance, 340).WithSpring(TFluiSpring.Snappy).Start
  else
    APage.FluiMotion.SlideIn(LDir, ADistance, 280).WithEase(FDefaultEase).Start;
end;

procedure Register;
begin
  RegisterComponents('FLUI', [
    TFluiMotion,
    TFluiMotionCard,
    TFluiMotionButton,
    TFluiMotionEffect
  ]);
end;

end.
