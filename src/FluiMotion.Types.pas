unit FluiMotion.Types;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Math,
  System.UITypes,
  Vcl.Graphics,
  Winapi.GDIPAPI;

const
  WM_FLUI_MOTION_CONFIG = WM_USER + 751;

  // Paleta FLUI (BGR $00BBGGRR)
  FLUI_WHITE     = $00FFFFFF; // #FFFFFF
  FLUI_ZINC_50   = $00FAFAFA; // #FAFAFA
  FLUI_ZINC_100  = $00F5F4F4; // #F4F4F5
  FLUI_ZINC_200  = $00E7E4E4; // #E4E4E7
  FLUI_ZINC_300  = $00D8D4D4; // #D4D4D8
  FLUI_ZINC_400  = $00AAA1A1; // #A1A1AA
  FLUI_ZINC_500  = $007A7171; // #71717A
  FLUI_ZINC_700  = $00463F3F; // #3F3F46
  FLUI_ZINC_800  = $002A2727; // #27272A
  FLUI_ZINC_900  = $001B1818; // #18181B
  FLUI_ZINC_950  = $000B0909; // #09090B

  FLUI_BLUE_600  = $00EB6325; // #2563EB
  FLUI_BLUE_500  = $00F6823B; // #3B82F6
  FLUI_VIOLET    = $00ED3A7C; // #7C3AED
  FLUI_CYAN      = $00D4B606; // #06B6D4
  FLUI_EMERALD   = $00699605; // #059669
  FLUI_AMBER     = $000677D9; // #D97706
  FLUI_ROSE      = $00481DE1; // #E11D48

type
  // 31 curvas de easing clássicas (Penner / CSS)
  TFluiEase = (
    feLinear,
    feInQuad,
    feOutQuad,
    feInOutQuad,
    feInCubic,
    feOutCubic,
    feInOutCubic,
    feInQuart,
    feOutQuart,
    feInOutQuart,
    feInQuint,
    feOutQuint,
    feInOutQuint,
    feInSine,
    feOutSine,
    feInOutSine,
    feInExpo,
    feOutExpo,
    feInOutExpo,
    feInCirc,
    feOutCirc,
    feInOutCirc,
    feInBack,
    feOutBack,
    feInOutBack,
    feInElastic,
    feOutElastic,
    feInOutElastic,
    feInBounce,
    feOutBounce,
    feInOutBounce
  );

  TFluiMotionTrigger = (
    mtAlways,
    mtOnHover,
    mtOnClick,
    mtOnFocus
  );

  TFluiHoverEffect = (
    heNone,
    heLift,
    heShimmer,
    heSpotlight,
    heBorderBeam,
    hePulse
  );

  TFluiClickEffect = (
    ceNone,
    ceRipple,
    cePressBounce,
    cePulse,
    ceShake,
    ceBorderBeamBurst
  );

  TFluiTransitionDirection = (
    tdFromLeft,
    tdFromRight,
    tdFromTop,
    tdFromBottom
  );

  TFluiMotionPreset = (
    fmpSubtle,
    fmpFluent,
    fmpBouncy,
    fmpReduced
  );

  TFluiEaseEvaluator = class
  private
    class function EvalOutBounce(T: Single): Single;
  public
    class function Evaluate(AEase: TFluiEase; T: Single): Single;
  end;

  // Física analítica de mola (oscilador harmônico amortecido)
  TFluiSpring = record
    Response: Single;        // Período natural em segundos (ex: 0.35)
    DampingFraction: Single; // <1 bouncy, =1 smooth, >1 overdamped
    class function Create(AResponse, ADampingFraction: Single): TFluiSpring; static;
    class function Snappy: TFluiSpring; static;
    class function Bouncy: TFluiSpring; static;
    class function Smooth: TFluiSpring; static;
    class function Gentle: TFluiSpring; static;
    class function Stiff: TFluiSpring; static;
    function Solve(AElapsedSec: Single): Single;
    function EstimatedDurationMs: Integer;
    function IsSettled(AElapsedSec: Single): Boolean;
  end;

  TFluiBorderBeamConfig = class(TPersistent)
  private
    FColorStart: TColor;
    FColorEnd: TColor;
    FBeamWidth: Single;
    FBeamLength: Single;
    FDurationMs: Integer;
    FGlowAlpha: Byte;
    FOnChange: TNotifyEvent;
    function IsBeamWidthStored: Boolean;
    function IsBeamLengthStored: Boolean;
    procedure Changed;
    procedure SetColorStart(const Value: TColor);
    procedure SetColorEnd(const Value: TColor);
    procedure SetBeamWidth(const Value: Single);
    procedure SetBeamLength(const Value: Single);
    procedure SetDurationMs(const Value: Integer);
    procedure SetGlowAlpha(const Value: Byte);
  public
    constructor Create;
    procedure Assign(Source: TPersistent); override;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  published
    property ColorStart: TColor read FColorStart write SetColorStart default FLUI_BLUE_600;
    property ColorEnd: TColor read FColorEnd write SetColorEnd default FLUI_VIOLET;
    property BeamWidth: Single read FBeamWidth write SetBeamWidth stored IsBeamWidthStored;
    property BeamLength: Single read FBeamLength write SetBeamLength stored IsBeamLengthStored;
    property DurationMs: Integer read FDurationMs write SetDurationMs default 2600;
    property GlowAlpha: Byte read FGlowAlpha write SetGlowAlpha default 150;
  end;

function FluiClampByte(AValue: Integer): Byte;
function FluiColorToGDIP(AColor: TColor; AAlpha: Byte = 255): TGPColor;
function FluiLerpColor(AFrom, ATo: TColor; T: Single): TColor;

implementation

function FluiClampByte(AValue: Integer): Byte;
begin
  if AValue < 0 then
    Result := 0
  else if AValue > 255 then
    Result := 255
  else
    Result := Byte(AValue);
end;

function FluiColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
var
  LRGB: COLORREF;
begin
  LRGB := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(LRGB), GetGValue(LRGB), GetBValue(LRGB));
end;

function FluiLerpColor(AFrom, ATo: TColor; T: Single): TColor;
var
  LC1, LC2: COLORREF;
  LClamped: Single;
  LR, LG, LB: Byte;
begin
  LClamped := EnsureRange(T, 0.0, 1.0);
  LC1 := ColorToRGB(AFrom);
  LC2 := ColorToRGB(ATo);
  LR := FluiClampByte(Round(GetRValue(LC1) + (GetRValue(LC2) - GetRValue(LC1)) * LClamped));
  LG := FluiClampByte(Round(GetGValue(LC1) + (GetGValue(LC2) - GetGValue(LC1)) * LClamped));
  LB := FluiClampByte(Round(GetBValue(LC1) + (GetBValue(LC2) - GetBValue(LC1)) * LClamped));
  Result := RGB(LR, LG, LB);
end;

{ TFluiEaseEvaluator }

class function TFluiEaseEvaluator.EvalOutBounce(T: Single): Single;
const
  N1 = 7.5625;
  D1 = 2.75;
var
  X: Single;
begin
  if T < (1.0 / D1) then
    Result := N1 * T * T
  else if T < (2.0 / D1) then
  begin
    X := T - (1.5 / D1);
    Result := N1 * X * X + 0.75;
  end
  else if T < (2.5 / D1) then
  begin
    X := T - (2.25 / D1);
    Result := N1 * X * X + 0.9375;
  end
  else
  begin
    X := T - (2.625 / D1);
    Result := N1 * X * X + 0.984375;
  end;
end;

class function TFluiEaseEvaluator.Evaluate(AEase: TFluiEase; T: Single): Single;
const
  C1 = 1.70158;
  C2 = C1 * 1.525;
  C3 = C1 + 1.0;
  C4 = (2.0 * Pi) / 3.0;
  C5 = (2.0 * Pi) / 4.5;
var
  X: Single;
  Inv: Single;
begin
  X := EnsureRange(T, 0.0, 1.0);
  if X <= 0.0 then
  begin
    Result := 0.0;
    Exit;
  end;
  if X >= 1.0 then
  begin
    Result := 1.0;
    Exit;
  end;

  case AEase of
    feLinear:
      Result := X;

    feInQuad:
      Result := X * X;
    feOutQuad:
      Result := 1.0 - (1.0 - X) * (1.0 - X);
    feInOutQuad:
      if X < 0.5 then
        Result := 2.0 * X * X
      else
        Result := 1.0 - Power(-2.0 * X + 2.0, 2.0) * 0.5;

    feInCubic:
      Result := X * X * X;
    feOutCubic:
      begin
        Inv := 1.0 - X;
        Result := 1.0 - Inv * Inv * Inv;
      end;
    feInOutCubic:
      if X < 0.5 then
        Result := 4.0 * X * X * X
      else
        Result := 1.0 - Power(-2.0 * X + 2.0, 3.0) * 0.5;

    feInQuart:
      Result := X * X * X * X;
    feOutQuart:
      Result := 1.0 - Power(1.0 - X, 4.0);
    feInOutQuart:
      if X < 0.5 then
        Result := 8.0 * X * X * X * X
      else
        Result := 1.0 - Power(-2.0 * X + 2.0, 4.0) * 0.5;

    feInQuint:
      Result := X * X * X * X * X;
    feOutQuint:
      Result := 1.0 - Power(1.0 - X, 5.0);
    feInOutQuint:
      if X < 0.5 then
        Result := 16.0 * X * X * X * X * X
      else
        Result := 1.0 - Power(-2.0 * X + 2.0, 5.0) * 0.5;

    feInSine:
      Result := 1.0 - Cos((X * Pi) * 0.5);
    feOutSine:
      Result := Sin((X * Pi) * 0.5);
    feInOutSine:
      Result := -(Cos(Pi * X) - 1.0) * 0.5;

    feInExpo:
      Result := Power(2.0, 10.0 * X - 10.0);
    feOutExpo:
      Result := 1.0 - Power(2.0, -10.0 * X);
    feInOutExpo:
      if X < 0.5 then
        Result := Power(2.0, 20.0 * X - 10.0) * 0.5
      else
        Result := (2.0 - Power(2.0, -20.0 * X + 10.0)) * 0.5;

    feInCirc:
      Result := 1.0 - Sqrt(1.0 - X * X);
    feOutCirc:
      Result := Sqrt(1.0 - Power(X - 1.0, 2.0));
    feInOutCirc:
      if X < 0.5 then
        Result := (1.0 - Sqrt(1.0 - Power(2.0 * X, 2.0))) * 0.5
      else
        Result := (Sqrt(1.0 - Power(-2.0 * X + 2.0, 2.0)) + 1.0) * 0.5;

    feInBack:
      Result := C3 * X * X * X - C1 * X * X;
    feOutBack:
      Result := 1.0 + C3 * Power(X - 1.0, 3.0) + C1 * Power(X - 1.0, 2.0);
    feInOutBack:
      if X < 0.5 then
        Result := (Power(2.0 * X, 2.0) * ((C2 + 1.0) * 2.0 * X - C2)) * 0.5
      else
        Result := (Power(2.0 * X - 2.0, 2.0) * ((C2 + 1.0) * (X * 2.0 - 2.0) + C2) + 2.0) * 0.5;

    feInElastic:
      Result := -Power(2.0, 10.0 * X - 10.0) * Sin((X * 10.0 - 10.75) * C4);
    feOutElastic:
      Result := Power(2.0, -10.0 * X) * Sin((X * 10.0 - 0.75) * C4) + 1.0;
    feInOutElastic:
      if X < 0.5 then
        Result := -(Power(2.0, 20.0 * X - 10.0) * Sin((20.0 * X - 11.125) * C5)) * 0.5
      else
        Result := (Power(2.0, -20.0 * X + 10.0) * Sin((20.0 * X - 11.125) * C5)) * 0.5 + 1.0;

    feInBounce:
      Result := 1.0 - EvalOutBounce(1.0 - X);
    feOutBounce:
      Result := EvalOutBounce(X);
    feInOutBounce:
      if X < 0.5 then
        Result := (1.0 - EvalOutBounce(1.0 - 2.0 * X)) * 0.5
      else
        Result := (1.0 + EvalOutBounce(2.0 * X - 1.0)) * 0.5;
  else
    Result := X;
  end;
end;

{ TFluiSpring }

class function TFluiSpring.Create(AResponse, ADampingFraction: Single): TFluiSpring;
begin
  Result.Response := Max(0.05, AResponse);
  Result.DampingFraction := Max(0.10, ADampingFraction);
end;

class function TFluiSpring.Snappy: TFluiSpring;
begin
  Result := TFluiSpring.Create(0.28, 0.85);
end;

class function TFluiSpring.Bouncy: TFluiSpring;
begin
  Result := TFluiSpring.Create(0.42, 0.50);
end;

class function TFluiSpring.Smooth: TFluiSpring;
begin
  Result := TFluiSpring.Create(0.45, 1.00);
end;

class function TFluiSpring.Gentle: TFluiSpring;
begin
  Result := TFluiSpring.Create(0.65, 1.08);
end;

class function TFluiSpring.Stiff: TFluiSpring;
begin
  Result := TFluiSpring.Create(0.22, 0.92);
end;

function TFluiSpring.Solve(AElapsedSec: Single): Single;
var
  LResp: Single;
  LDamp: Single;
  LOmegaN: Single;
  LOmegaD: Single;
  LEnv: Single;
  LRoot: Single;
  LR1, LR2: Single;
begin
  if AElapsedSec <= 0.0 then
  begin
    Result := 0.0;
    Exit;
  end;

  LResp := Max(0.05, Response);
  LDamp := Max(0.10, DampingFraction);
  LOmegaN := (2.0 * Pi) / LResp;

  if LDamp < 0.999 then
  begin
    // Subamortecido (com overshoot elástico)
    LOmegaD := LOmegaN * Sqrt(1.0 - LDamp * LDamp);
    LEnv := Exp(-LDamp * LOmegaN * AElapsedSec);
    Result := 1.0 - LEnv * (Cos(LOmegaD * AElapsedSec) +
      ((LDamp * LOmegaN) / LOmegaD) * Sin(LOmegaD * AElapsedSec));
  end
  else if LDamp <= 1.001 then
  begin
    // Criticamente amortecido (suave sem overshoot)
    LEnv := Exp(-LOmegaN * AElapsedSec);
    Result := 1.0 - LEnv * (1.0 + LOmegaN * AElapsedSec);
  end
  else
  begin
    // Superamortecido
    LRoot := Sqrt(LDamp * LDamp - 1.0);
    LR1 := -LOmegaN * (LDamp - LRoot);
    LR2 := -LOmegaN * (LDamp + LRoot);
    Result := 1.0 - ((LR2 * Exp(LR1 * AElapsedSec) - LR1 * Exp(LR2 * AElapsedSec)) / (LR2 - LR1));
  end;
end;

function TFluiSpring.EstimatedDurationMs: Integer;
var
  LResp: Single;
  LDamp: Single;
  LSec: Single;
begin
  LResp := Max(0.05, Response);
  LDamp := Max(0.15, DampingFraction);
  LSec := (LResp * 1.45) / Min(1.0, LDamp);
  Result := EnsureRange(Round(LSec * 1000.0), 180, 2600);
end;

function TFluiSpring.IsSettled(AElapsedSec: Single): Boolean;
var
  LResp: Single;
  LDamp: Single;
  LOmegaN: Single;
  LEnv: Single;
begin
  LResp := Max(0.05, Response);
  LDamp := Max(0.10, DampingFraction);
  LOmegaN := (2.0 * Pi) / LResp;
  LEnv := Exp(-Min(1.0, LDamp) * LOmegaN * AElapsedSec);
  Result := (LEnv < 0.0025) or (AElapsedSec >= 3.0);
end;

{ TFluiBorderBeamConfig }

constructor TFluiBorderBeamConfig.Create;
begin
  inherited Create;
  FColorStart := FLUI_BLUE_600;
  FColorEnd := FLUI_VIOLET;
  FBeamWidth := 2.6;
  FBeamLength := 0.28;
  FDurationMs := 2600;
  FGlowAlpha := 150;
end;

function TFluiBorderBeamConfig.IsBeamWidthStored: Boolean;
begin
  Result := Abs(FBeamWidth - 2.6) > 0.001;
end;

function TFluiBorderBeamConfig.IsBeamLengthStored: Boolean;
begin
  Result := Abs(FBeamLength - 0.28) > 0.001;
end;

procedure TFluiBorderBeamConfig.Changed;
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TFluiBorderBeamConfig.Assign(Source: TPersistent);
var
  LSrc: TFluiBorderBeamConfig;
begin
  if Source is TFluiBorderBeamConfig then
  begin
    LSrc := TFluiBorderBeamConfig(Source);
    FColorStart := LSrc.FColorStart;
    FColorEnd := LSrc.FColorEnd;
    FBeamWidth := LSrc.FBeamWidth;
    FBeamLength := LSrc.FBeamLength;
    FDurationMs := LSrc.FDurationMs;
    FGlowAlpha := LSrc.FGlowAlpha;
    Changed;
  end
  else
    inherited Assign(Source);
end;

procedure TFluiBorderBeamConfig.SetColorStart(const Value: TColor);
begin
  if FColorStart <> Value then begin FColorStart := Value; Changed; end;
end;

procedure TFluiBorderBeamConfig.SetColorEnd(const Value: TColor);
begin
  if FColorEnd <> Value then begin FColorEnd := Value; Changed; end;
end;

procedure TFluiBorderBeamConfig.SetBeamWidth(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := EnsureRange(Value, 1.0, 10.0);
  if Abs(FBeamWidth - LClamped) > 0.001 then begin FBeamWidth := LClamped; Changed; end;
end;

procedure TFluiBorderBeamConfig.SetBeamLength(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := EnsureRange(Value, 0.06, 0.90);
  if Abs(FBeamLength - LClamped) > 0.001 then begin FBeamLength := LClamped; Changed; end;
end;

procedure TFluiBorderBeamConfig.SetDurationMs(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := EnsureRange(Value, 400, 12000);
  if FDurationMs <> LClamped then begin FDurationMs := LClamped; Changed; end;
end;

procedure TFluiBorderBeamConfig.SetGlowAlpha(const Value: Byte);
begin
  if FGlowAlpha <> Value then begin FGlowAlpha := Value; Changed; end;
end;

end.
