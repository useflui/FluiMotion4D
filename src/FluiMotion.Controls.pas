unit FluiMotion.Controls;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  System.TypInfo,
  System.Math,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.ExtCtrls,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ,
  FluiMotion.Types,
  FluiMotion.GDI,
  FluiMotion.Engine,
  FluiMotion.Builder,
  FluiMotion.Helper;

type
  TFluiSpringPreset = (
    fspSnappy,
    fspBouncy,
    fspSmooth,
    fspGentle,
    fspStiff
  );

  TFluiMotionBorderBeam = class(TPersistent)
  private
    FOwner: TPersistent;
    FEnabled: Boolean;
    FTrigger: TFluiMotionTrigger;
    FDualBeam: Boolean;
    FColorStart: TColor;
    FColorEnd: TColor;
    FWidth: Single;
    FLength: Single;
    FDurationMs: Integer;
    FGlowAlpha: Byte;
    FOnChange: TNotifyEvent;

    function IsWidthStored: Boolean;
    function IsLengthStored: Boolean;
    procedure Changed;

    procedure SetEnabled(const Value: Boolean);
    procedure SetTrigger(const Value: TFluiMotionTrigger);
    procedure SetDualBeam(const Value: Boolean);
    procedure SetColorStart(const Value: TColor);
    procedure SetColorEnd(const Value: TColor);
    procedure SetWidth(const Value: Single);
    procedure SetLength(const Value: Single);
    procedure SetDurationMs(const Value: Integer);
    procedure SetGlowAlpha(const Value: Byte);
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(AOwner: TPersistent);
    procedure Assign(Source: TPersistent); override;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  published
    property Enabled: Boolean read FEnabled write SetEnabled default False;
    property Trigger: TFluiMotionTrigger read FTrigger write SetTrigger default mtAlways;
    property DualBeam: Boolean read FDualBeam write SetDualBeam default False;
    property ColorStart: TColor read FColorStart write SetColorStart default FLUI_CYAN;
    property ColorEnd: TColor read FColorEnd write SetColorEnd default FLUI_VIOLET;
    property Width: Single read FWidth write SetWidth stored IsWidthStored;
    property Length: Single read FLength write SetLength stored IsLengthStored;
    property DurationMs: Integer read FDurationMs write SetDurationMs default 2400;
    property GlowAlpha: Byte read FGlowAlpha write SetGlowAlpha default 165;
  end;

  TFluiCustomMotionControl = class(TCustomControl)
  private
    FMotionEnabled: Boolean;
    FBorderBeam: TFluiMotionBorderBeam;
    FHoverEffect: TFluiHoverEffect;
    FClickEffect: TFluiClickEffect;
    FSpotlightEnabled: Boolean;
    FSpotlightColor: TColor;
    FSpotlightAlpha: Byte;
    FShimmerOnHover: Boolean;
    FShimmerOnClick: Boolean;
    FShimmerColor: TColor;
    FShimmerAlpha: Byte;
    FRippleEnabled: Boolean;
    FRippleColor: TColor;
    FRippleAlpha: Byte;
    FSpringPreset: TFluiSpringPreset;
    FLiftPixels: Integer;
    FShakeAmplitude: Integer;
    FPulseDeltaPx: Integer;
    FBounceHeightPx: Integer;
    FCornerRadius: Single;
    FBorderWidth: Single;

    FAnimTimer: TTimer;
    FLastTick: Cardinal;
    FHovered: Boolean;
    FPressed: Boolean;
    FHasMousePos: Boolean;
    FMouseX: Single;
    FMouseY: Single;
    FBeamPhase: Single;
    FBeamBurstActive: Boolean;
    FBeamBurstProgress: Single;
    FShimmerActive: Boolean;
    FShimmerProgress: Single;
    FRippleActive: Boolean;
    FRippleProgress: Single;
    FRippleX: Single;
    FRippleY: Single;

    function IsCornerRadiusStored: Boolean;
    function IsBorderWidthStored: Boolean;
    procedure BorderBeamChanged(Sender: TObject);
    procedure EnsureAnimTimer;
    procedure AnimTimerTick(Sender: TObject);

    procedure SetMotionEnabled(const Value: Boolean);
    procedure SetBorderBeam(const Value: TFluiMotionBorderBeam);
    procedure SetHoverEffect(const Value: TFluiHoverEffect);
    procedure SetClickEffect(const Value: TFluiClickEffect);
    procedure SetSpotlightEnabled(const Value: Boolean);
    procedure SetSpotlightColor(const Value: TColor);
    procedure SetSpotlightAlpha(const Value: Byte);
    procedure SetShimmerOnHover(const Value: Boolean);
    procedure SetShimmerOnClick(const Value: Boolean);
    procedure SetShimmerColor(const Value: TColor);
    procedure SetShimmerAlpha(const Value: Byte);
    procedure SetRippleEnabled(const Value: Boolean);
    procedure SetRippleColor(const Value: TColor);
    procedure SetRippleAlpha(const Value: Byte);
    procedure SetSpringPreset(const Value: TFluiSpringPreset);
    procedure SetLiftPixels(const Value: Integer);
    procedure SetShakeAmplitude(const Value: Integer);
    procedure SetPulseDeltaPx(const Value: Integer);
    procedure SetBounceHeightPx(const Value: Integer);
    procedure SetCornerRadius(const Value: Single);
    procedure SetBorderWidth(const Value: Single);
  protected
    procedure UpdateAnimTimer; virtual;
    function ShouldAnimateBeam: Boolean;
    function ShouldShowSpotlight: Boolean;
    function GetParentSurfaceColor: TColor;
    function GetSpring: TFluiSpring;
    function CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
    procedure DrawTextGP(AGraphics: TGPGraphics; const AText: string;
      ASize: Single; AStyle: Integer; const ARect: TGPRectF;
      AHAlign, AVAlign: TStringAlignment; AColor: TColor;
      AWrap: Boolean = False);
    procedure RenderMotionOverlays(AGraphics: TGPGraphics;
      const ABodyRect: TGPRectF; ARadius: Single; AClipPath: TGPGraphicsPath);
    procedure RenderBorderBeamOverlay(AGraphics: TGPGraphics;
      const ABodyRect: TGPRectF; ARadius: Single);

    procedure DoHoverEnterMotion; virtual;
    procedure DoHoverLeaveMotion; virtual;
    procedure DoClickMotion(AX, AY: Single); virtual;

    procedure Loaded; override;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMFluiMotionConfig(var Message: TMessage); message WM_FLUI_MOTION_CONFIG;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;

    property Hovered: Boolean read FHovered;
    property Pressed: Boolean read FPressed;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure TriggerRipple(AX: Single = -1; AY: Single = -1);
    procedure TriggerShimmer;
    procedure TriggerBeamBurst;

    property MotionEnabled: Boolean read FMotionEnabled write SetMotionEnabled default True;
    property BorderBeam: TFluiMotionBorderBeam read FBorderBeam write SetBorderBeam;
    property HoverEffect: TFluiHoverEffect read FHoverEffect write SetHoverEffect default heNone;
    property ClickEffect: TFluiClickEffect read FClickEffect write SetClickEffect default ceRipple;
    property SpotlightEnabled: Boolean read FSpotlightEnabled write SetSpotlightEnabled default False;
    property SpotlightColor: TColor read FSpotlightColor write SetSpotlightColor default FLUI_CYAN;
    property SpotlightAlpha: Byte read FSpotlightAlpha write SetSpotlightAlpha default 72;
    property ShimmerOnHover: Boolean read FShimmerOnHover write SetShimmerOnHover default False;
    property ShimmerOnClick: Boolean read FShimmerOnClick write SetShimmerOnClick default False;
    property ShimmerColor: TColor read FShimmerColor write SetShimmerColor default clWhite;
    property ShimmerAlpha: Byte read FShimmerAlpha write SetShimmerAlpha default 130;
    property RippleEnabled: Boolean read FRippleEnabled write SetRippleEnabled default True;
    property RippleColor: TColor read FRippleColor write SetRippleColor default clWhite;
    property RippleAlpha: Byte read FRippleAlpha write SetRippleAlpha default 110;
    property SpringPreset: TFluiSpringPreset read FSpringPreset write SetSpringPreset default fspSnappy;
    property LiftPixels: Integer read FLiftPixels write SetLiftPixels default 4;
    property ShakeAmplitude: Integer read FShakeAmplitude write SetShakeAmplitude default 8;
    property PulseDeltaPx: Integer read FPulseDeltaPx write SetPulseDeltaPx default 6;
    property BounceHeightPx: Integer read FBounceHeightPx write SetBounceHeightPx default 14;
    property CornerRadius: Single read FCornerRadius write SetCornerRadius stored IsCornerRadiusStored;
    property BorderWidth: Single read FBorderWidth write SetBorderWidth stored IsBorderWidthStored;
  end;

  TFluiMotionCard = class(TFluiCustomMotionControl)
  private
    FTitle: string;
    FSubtitle: string;
    FBadgeText: string;
    FShowHeader: Boolean;
    FCardColor: TColor;
    FBorderColor: TColor;
    FTitleColor: TColor;
    FSubtitleColor: TColor;
    FAccentColor: TColor;

    procedure SetTitle(const Value: string);
    procedure SetSubtitle(const Value: string);
    procedure SetBadgeText(const Value: string);
    procedure SetShowHeader(const Value: Boolean);
    procedure SetCardColor(const Value: TColor);
    procedure SetBorderColor(const Value: TColor);
    procedure SetTitleColor(const Value: TColor);
    procedure SetSubtitleColor(const Value: TColor);
    procedure SetAccentColor(const Value: TColor);
  protected
    procedure Paint; override;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Title: string read FTitle write SetTitle;
    property Subtitle: string read FSubtitle write SetSubtitle;
    property BadgeText: string read FBadgeText write SetBadgeText;
    property ShowHeader: Boolean read FShowHeader write SetShowHeader default True;
    property CardColor: TColor read FCardColor write SetCardColor default FLUI_ZINC_900;
    property BorderColor: TColor read FBorderColor write SetBorderColor default FLUI_ZINC_800;
    property BorderWidth;
    property TitleColor: TColor read FTitleColor write SetTitleColor default FLUI_WHITE;
    property SubtitleColor: TColor read FSubtitleColor write SetSubtitleColor default FLUI_ZINC_400;
    property AccentColor: TColor read FAccentColor write SetAccentColor default FLUI_CYAN;
    property CornerRadius;

    property MotionEnabled;
    property BorderBeam;
    property HoverEffect default heSpotlight;
    property ClickEffect default ceRipple;
    property SpotlightEnabled;
    property SpotlightColor;
    property SpotlightAlpha;
    property ShimmerOnHover;
    property ShimmerOnClick;
    property ShimmerColor;
    property ShimmerAlpha;
    property RippleEnabled;
    property RippleColor;
    property RippleAlpha;
    property SpringPreset;
    property LiftPixels;
    property ShakeAmplitude;
    property PulseDeltaPx;
    property BounceHeightPx;

    property Align;
    property Anchors;
    property Constraints;
    property Cursor default crHandPoint;
    property Enabled;
    property Font;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Tag;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnEnter;
    property OnExit;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnResize;
  end;

  TFluiMotionButton = class(TFluiCustomMotionControl)
  private
    FButtonColor: TColor;
    FHoverColor: TColor;
    FPressedColor: TColor;
    FTextColor: TColor;
    FBorderColor: TColor;
    FModalResult: TModalResult;
    FDefault: Boolean;
    FCancel: Boolean;
    FKeyPressed: Boolean;

    procedure SetButtonColor(const Value: TColor);
    procedure SetHoverColor(const Value: TColor);
    procedure SetPressedColor(const Value: TColor);
    procedure SetTextColor(const Value: TColor);
    procedure SetBorderColor(const Value: TColor);
    procedure SetDefault(const Value: Boolean);
    procedure SetCancel(const Value: Boolean);
    function ResolveFillColor: TColor;
  protected
    procedure Paint; override;
    procedure Click; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyUp(var Key: Word; Shift: TShiftState); override;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure CMDialogKey(var Message: TCMDialogKey); message CM_DIALOGKEY;
    procedure WMSetFocus(var Message: TWMSetFocus); message WM_SETFOCUS;
    procedure WMKillFocus(var Message: TWMKillFocus); message WM_KILLFOCUS;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Caption;
    property ButtonColor: TColor read FButtonColor write SetButtonColor default FLUI_BLUE_600;
    property HoverColor: TColor read FHoverColor write SetHoverColor default clNone;
    property PressedColor: TColor read FPressedColor write SetPressedColor default clNone;
    property TextColor: TColor read FTextColor write SetTextColor default clWhite;
    property BorderColor: TColor read FBorderColor write SetBorderColor default clNone;
    property BorderWidth;
    property CornerRadius;
    property ModalResult: TModalResult read FModalResult write FModalResult default mrNone;
    property Default: Boolean read FDefault write SetDefault default False;
    property Cancel: Boolean read FCancel write SetCancel default False;

    property MotionEnabled;
    property BorderBeam;
    property HoverEffect default heShimmer;
    property ClickEffect default ceRipple;
    property SpotlightEnabled;
    property SpotlightColor default clWhite;
    property SpotlightAlpha default 68;
    property ShimmerOnHover default True;
    property ShimmerOnClick default True;
    property ShimmerColor;
    property ShimmerAlpha default 135;
    property RippleEnabled default True;
    property RippleColor;
    property RippleAlpha default 125;
    property SpringPreset;
    property LiftPixels;
    property ShakeAmplitude;
    property PulseDeltaPx;
    property BounceHeightPx;

    property Align;
    property Anchors;
    property Constraints;
    property Cursor default crHandPoint;
    property Enabled;
    property Font;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop default True;
    property Tag;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
  end;

  TFluiMotionEffect = class(TComponent)
  private
    FTarget: TControl;
    FOrigWindowProc: TWndMethod;
    FHooked: Boolean;
    FEnabled: Boolean;
    FHoverEffect: TFluiHoverEffect;
    FClickEffect: TFluiClickEffect;
    FSpringPreset: TFluiSpringPreset;
    FLiftPixels: Integer;
    FShakeAmplitude: Integer;
    FPulseDeltaPx: Integer;
    FBounceHeightPx: Integer;

    procedure HookTarget;
    procedure UnhookTarget;
    procedure TargetWindowProc(var Message: TMessage);
    function GetSpring: TFluiSpring;

    procedure SetTarget(const Value: TControl);
    procedure SetEnabled(const Value: Boolean);
    procedure SetHoverEffect(const Value: TFluiHoverEffect);
    procedure SetClickEffect(const Value: TFluiClickEffect);
    procedure SetSpringPreset(const Value: TFluiSpringPreset);
    procedure SetLiftPixels(const Value: Integer);
    procedure SetShakeAmplitude(const Value: Integer);
    procedure SetPulseDeltaPx(const Value: Integer);
    procedure SetBounceHeightPx(const Value: Integer);
  protected
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent;
      Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure TriggerHoverIn;
    procedure TriggerHoverOut;
    procedure TriggerClick;
    procedure TriggerShake;
    procedure TriggerPulse;
    procedure TriggerBounce;
    procedure TriggerSlideIn(ADir: TFluiTransitionDirection = tdFromLeft;
      ADistance: Integer = 36);
  published
    property Target: TControl read FTarget write SetTarget;
    property Enabled: Boolean read FEnabled write SetEnabled default True;
    property HoverEffect: TFluiHoverEffect read FHoverEffect write SetHoverEffect default heLift;
    property ClickEffect: TFluiClickEffect read FClickEffect write SetClickEffect default cePressBounce;
    property SpringPreset: TFluiSpringPreset read FSpringPreset write SetSpringPreset default fspSnappy;
    property LiftPixels: Integer read FLiftPixels write SetLiftPixels default 4;
    property ShakeAmplitude: Integer read FShakeAmplitude write SetShakeAmplitude default 8;
    property PulseDeltaPx: Integer read FPulseDeltaPx write SetPulseDeltaPx default 6;
    property BounceHeightPx: Integer read FBounceHeightPx write SetBounceHeightPx default 12;
  end;

function FluiSpringFromPreset(APreset: TFluiSpringPreset): TFluiSpring;

implementation

function FluiSpringFromPreset(APreset: TFluiSpringPreset): TFluiSpring;
begin
  case APreset of
    fspSnappy: Result := TFluiSpring.Snappy;
    fspBouncy: Result := TFluiSpring.Bouncy;
    fspSmooth: Result := TFluiSpring.Smooth;
    fspGentle: Result := TFluiSpring.Gentle;
    fspStiff:  Result := TFluiSpring.Stiff;
  else
    Result := TFluiSpring.Snappy;
  end;
end;

function AdjustBrightnessColor(AColor: TColor; ADelta: Integer): TColor;
var
  LRGB: COLORREF;
  R, G, B: Byte;
begin
  LRGB := ColorToRGB(AColor);
  R := FluiClampByte(GetRValue(LRGB) + ADelta);
  G := FluiClampByte(GetGValue(LRGB) + ADelta);
  B := FluiClampByte(GetBValue(LRGB) + ADelta);
  Result := RGB(R, G, B);
end;

function IsDarkSurfaceColor(AColor: TColor): Boolean;
var
  LRGB: COLORREF;
  LLuma: Single;
begin
  LRGB := ColorToRGB(AColor);
  LLuma := (0.299 * GetRValue(LRGB)) + (0.587 * GetGValue(LRGB)) + (0.114 * GetBValue(LRGB));
  Result := LLuma < 145.0;
end;

{ TFluiMotionBorderBeam }

constructor TFluiMotionBorderBeam.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
  FEnabled := False;
  FTrigger := mtAlways;
  FDualBeam := False;
  FColorStart := FLUI_CYAN;
  FColorEnd := FLUI_VIOLET;
  FWidth := 2.6;
  FLength := 0.30;
  FDurationMs := 2400;
  FGlowAlpha := 165;
end;

function TFluiMotionBorderBeam.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

procedure TFluiMotionBorderBeam.Assign(Source: TPersistent);
var
  LSrc: TFluiMotionBorderBeam;
begin
  if Source is TFluiMotionBorderBeam then
  begin
    LSrc := TFluiMotionBorderBeam(Source);
    FEnabled := LSrc.FEnabled;
    FTrigger := LSrc.FTrigger;
    FDualBeam := LSrc.FDualBeam;
    FColorStart := LSrc.FColorStart;
    FColorEnd := LSrc.FColorEnd;
    FWidth := LSrc.FWidth;
    FLength := LSrc.FLength;
    FDurationMs := LSrc.FDurationMs;
    FGlowAlpha := LSrc.FGlowAlpha;
    Changed;
  end
  else
    inherited Assign(Source);
end;

procedure TFluiMotionBorderBeam.Changed;
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

function TFluiMotionBorderBeam.IsWidthStored: Boolean;
begin
  Result := Abs(FWidth - 2.6) > 0.01;
end;

function TFluiMotionBorderBeam.IsLengthStored: Boolean;
begin
  Result := Abs(FLength - 0.30) > 0.005;
end;

procedure TFluiMotionBorderBeam.SetEnabled(const Value: Boolean);
begin
  if FEnabled <> Value then
  begin
    FEnabled := Value;
    Changed;
  end;
end;

procedure TFluiMotionBorderBeam.SetTrigger(const Value: TFluiMotionTrigger);
begin
  if FTrigger <> Value then
  begin
    FTrigger := Value;
    Changed;
  end;
end;

procedure TFluiMotionBorderBeam.SetDualBeam(const Value: Boolean);
begin
  if FDualBeam <> Value then
  begin
    FDualBeam := Value;
    Changed;
  end;
end;

procedure TFluiMotionBorderBeam.SetColorStart(const Value: TColor);
begin
  if FColorStart <> Value then
  begin
    FColorStart := Value;
    Changed;
  end;
end;

procedure TFluiMotionBorderBeam.SetColorEnd(const Value: TColor);
begin
  if FColorEnd <> Value then
  begin
    FColorEnd := Value;
    Changed;
  end;
end;

procedure TFluiMotionBorderBeam.SetWidth(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := EnsureRange(Value, 0.8, 8.0);
  if Abs(FWidth - LClamped) > 0.01 then
  begin
    FWidth := LClamped;
    Changed;
  end;
end;

procedure TFluiMotionBorderBeam.SetLength(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := EnsureRange(Value, 0.06, 0.90);
  if Abs(FLength - LClamped) > 0.005 then
  begin
    FLength := LClamped;
    Changed;
  end;
end;

procedure TFluiMotionBorderBeam.SetDurationMs(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := EnsureRange(Value, 400, 12000);
  if FDurationMs <> LClamped then
  begin
    FDurationMs := LClamped;
    Changed;
  end;
end;

procedure TFluiMotionBorderBeam.SetGlowAlpha(const Value: Byte);
begin
  if FGlowAlpha <> Value then
  begin
    FGlowAlpha := Value;
    Changed;
  end;
end;

{ TFluiCustomMotionControl }

constructor TFluiCustomMotionControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csDoubleClicks] - [csOpaque];
  DoubleBuffered := True;

  FMotionEnabled := True;
  FBorderBeam := TFluiMotionBorderBeam.Create(Self);
  FBorderBeam.OnChange := BorderBeamChanged;

  FHoverEffect := heNone;
  FClickEffect := ceRipple;
  FSpotlightEnabled := False;
  FSpotlightColor := FLUI_CYAN;
  FSpotlightAlpha := 72;
  FShimmerOnHover := False;
  FShimmerOnClick := False;
  FShimmerColor := clWhite;
  FShimmerAlpha := 130;
  FRippleEnabled := True;
  FRippleColor := clWhite;
  FRippleAlpha := 110;
  FSpringPreset := fspSnappy;
  FLiftPixels := 4;
  FShakeAmplitude := 8;
  FPulseDeltaPx := 6;
  FBounceHeightPx := 14;
  FCornerRadius := 12.0;
  FBorderWidth := 1.0;

  FBeamPhase := 0.22;
  FBeamBurstProgress := -1.0;
  FShimmerProgress := -1.0;
  FRippleProgress := -1.0;
  FLastTick := GetTickCount;
  Cursor := crHandPoint;
end;

destructor TFluiCustomMotionControl.Destroy;
begin
  TFluiMotionEngine.Instance.StopTarget(Self);
  FreeAndNil(FAnimTimer);
  FreeAndNil(FBorderBeam);
  inherited Destroy;
end;

procedure TFluiCustomMotionControl.Loaded;
begin
  inherited Loaded;
  UpdateAnimTimer;
end;

function TFluiCustomMotionControl.IsCornerRadiusStored: Boolean;
begin
  Result := Abs(FCornerRadius - 12.0) > 0.01;
end;

function TFluiCustomMotionControl.IsBorderWidthStored: Boolean;
begin
  Result := Abs(FBorderWidth - 1.0) > 0.01;
end;

procedure TFluiCustomMotionControl.BorderBeamChanged(Sender: TObject);
begin
  UpdateAnimTimer;
  Invalidate;
end;

function TFluiCustomMotionControl.GetSpring: TFluiSpring;
begin
  Result := FluiSpringFromPreset(FSpringPreset);
end;

function TFluiCustomMotionControl.GetParentSurfaceColor: TColor;
var
  LParent: TWinControl;
  LProp: PPropInfo;
begin
  Result := clBtnFace;
  LParent := Parent;
  if LParent = nil then
    Exit;

  LProp := GetPropInfo(LParent, 'CardColor');
  if (LProp <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    Result := TColor(GetOrdProp(LParent, LProp));
    Exit;
  end;

  LProp := GetPropInfo(LParent, 'BackgroundColor');
  if (LProp <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    Result := TColor(GetOrdProp(LParent, LProp));
    Exit;
  end;

  LProp := GetPropInfo(LParent, 'Color');
  if (LProp <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    Result := TColor(GetOrdProp(LParent, LProp));
    Exit;
  end;

  Result := LParent.Brush.Color;
end;

function TFluiCustomMotionControl.CreateFontFamilySafe(
  const AFontName: string): TGPFontFamily;
begin
  Result := TGPFontFamily.Create(AFontName);
  if Result.GetLastStatus <> Ok then
  begin
    Result.Free;
    Result := TGPFontFamily.Create('Segoe UI');
    if Result.GetLastStatus <> Ok then
    begin
      Result.Free;
      Result := TGPFontFamily.GenericSansSerif.Clone;
    end;
  end;
end;

procedure TFluiCustomMotionControl.DrawTextGP(AGraphics: TGPGraphics;
  const AText: string; ASize: Single; AStyle: Integer; const ARect: TGPRectF;
  AHAlign, AVAlign: TStringAlignment; AColor: TColor; AWrap: Boolean);
var
  LFam: TGPFontFamily;
  LFnt: TGPFont;
  LFmt: TGPStringFormat;
  LBrush: TGPSolidBrush;
begin
  if (AText = '') or (ARect.Width <= 1.0) or (ARect.Height <= 1.0) then
    Exit;

  LFam := CreateFontFamilySafe(Font.Name);
  try
    LFnt := TGPFont.Create(LFam, ASize, AStyle, UnitPoint);
    try
      LFmt := TGPStringFormat.Create;
      try
        LFmt.SetAlignment(AHAlign);
        LFmt.SetLineAlignment(AVAlign);
        LFmt.SetTrimming(StringTrimmingEllipsisCharacter);
        if not AWrap then
          LFmt.SetFormatFlags(StringFormatFlagsNoWrap);
        LBrush := TGPSolidBrush.Create(FluiColorToGDIP(AColor));
        try
          AGraphics.DrawString(AText, -1, LFnt, ARect, LFmt, LBrush);
        finally
          LBrush.Free;
        end;
      finally
        LFmt.Free;
      end;
    finally
      LFnt.Free;
    end;
  finally
    LFam.Free;
  end;
end;

function TFluiCustomMotionControl.ShouldAnimateBeam: Boolean;
begin
  Result := False;
  if (not FMotionEnabled) or (not Enabled) then
    Exit;
  if TFluiMotionEngine.Instance.ReducedMotion then
    Exit;

  if FBeamBurstActive then
  begin
    Result := True;
    Exit;
  end;

  if (FHoverEffect = heBorderBeam) and FHovered then
  begin
    Result := True;
    Exit;
  end;

  if not FBorderBeam.Enabled then
    Exit;

  case FBorderBeam.Trigger of
    mtAlways:  Result := True;
    mtOnHover: Result := FHovered;
    mtOnFocus: Result := Focused;
    mtOnClick: Result := FBeamBurstActive;
  end;
end;

function TFluiCustomMotionControl.ShouldShowSpotlight: Boolean;
begin
  Result := FMotionEnabled and Enabled and FHovered and FHasMousePos and
    (FSpotlightEnabled or (FHoverEffect = heSpotlight));
end;

procedure TFluiCustomMotionControl.EnsureAnimTimer;
begin
  if csDesigning in ComponentState then
    Exit;

  if FAnimTimer = nil then
  begin
    FAnimTimer := TTimer.Create(nil);
    FAnimTimer.Interval := 16;
    FAnimTimer.OnTimer := AnimTimerTick;
  end;
end;

procedure TFluiCustomMotionControl.UpdateAnimTimer;
var
  LNeedsTimer: Boolean;
begin
  if csDesigning in ComponentState then
  begin
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := False;
    Exit;
  end;

  LNeedsTimer := FMotionEnabled and
    (ShouldAnimateBeam or FShimmerActive or FRippleActive or FBeamBurstActive);

  if LNeedsTimer then
  begin
    EnsureAnimTimer;
    if Assigned(FAnimTimer) and (not FAnimTimer.Enabled) then
    begin
      FLastTick := GetTickCount;
      FAnimTimer.Enabled := True;
    end;
  end
  else if Assigned(FAnimTimer) then
  begin
    FAnimTimer.Enabled := False;
  end;
end;

procedure TFluiCustomMotionControl.AnimTimerTick(Sender: TObject);
var
  LNow: Cardinal;
  LDt: Single;
  LSpeed: Single;
  LNeedRepaint: Boolean;
begin
  if csDesigning in ComponentState then
  begin
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := False;
    Exit;
  end;

  LNow := GetTickCount;
  LDt := EnsureRange(Single(LNow - FLastTick), 4.0, 50.0);
  FLastTick := LNow;
  LSpeed := TFluiMotionEngine.Instance.SpeedMultiplier;
  LNeedRepaint := False;

  if FBeamBurstActive then
  begin
    FBeamBurstProgress := FBeamBurstProgress + (LDt * LSpeed) / Max(450.0, FBorderBeam.DurationMs * 0.65);
    FBeamPhase := Frac(FBeamPhase + (LDt * LSpeed) / Max(450.0, FBorderBeam.DurationMs * 0.65));
    if FBeamBurstProgress >= 1.0 then
    begin
      FBeamBurstActive := False;
      FBeamBurstProgress := -1.0;
    end;
    LNeedRepaint := True;
  end
  else if ShouldAnimateBeam then
  begin
    FBeamPhase := Frac(FBeamPhase + (LDt * LSpeed) / Max(400.0, Single(FBorderBeam.DurationMs)));
    LNeedRepaint := True;
  end;

  if FShimmerActive then
  begin
    FShimmerProgress := FShimmerProgress + (LDt * LSpeed) / 560.0;
    if FShimmerProgress >= 1.0 then
    begin
      FShimmerActive := False;
      FShimmerProgress := -1.0;
    end;
    LNeedRepaint := True;
  end;

  if FRippleActive then
  begin
    FRippleProgress := FRippleProgress + (LDt * LSpeed) / 480.0;
    if FRippleProgress >= 1.0 then
    begin
      FRippleActive := False;
      FRippleProgress := -1.0;
    end;
    LNeedRepaint := True;
  end;

  UpdateAnimTimer;
  if LNeedRepaint and Visible and HandleAllocated then
    Invalidate;
end;

procedure TFluiCustomMotionControl.TriggerRipple(AX, AY: Single);
begin
  if (not FMotionEnabled) or (csDesigning in ComponentState) then
    Exit;

  if AX < 0 then
    FRippleX := Width * 0.5
  else
    FRippleX := AX;

  if AY < 0 then
    FRippleY := Height * 0.5
  else
    FRippleY := AY;

  FRippleActive := True;
  FRippleProgress := 0.01;
  UpdateAnimTimer;
  Invalidate;
end;

procedure TFluiCustomMotionControl.TriggerShimmer;
begin
  if (not FMotionEnabled) or (csDesigning in ComponentState) then
    Exit;

  FShimmerActive := True;
  FShimmerProgress := 0.0;
  UpdateAnimTimer;
  Invalidate;
end;

procedure TFluiCustomMotionControl.TriggerBeamBurst;
begin
  if (not FMotionEnabled) or (csDesigning in ComponentState) then
    Exit;

  FBeamBurstActive := True;
  FBeamBurstProgress := 0.0;
  UpdateAnimTimer;
  Invalidate;
end;

procedure TFluiCustomMotionControl.RenderMotionOverlays(AGraphics: TGPGraphics;
  const ABodyRect: TGPRectF; ARadius: Single; AClipPath: TGPGraphicsPath);
var
  LMaxR: Single;
begin
  if not FMotionEnabled then
    Exit;

  // 1. Cursor Spotlight (Fluent Reveal)
  if ShouldShowSpotlight then
  begin
    TFluiMotionGDI.DrawCursorSpotlight(
      AGraphics,
      AClipPath,
      FMouseX,
      FMouseY,
      Max(90.0, Max(ABodyRect.Width, ABodyRect.Height) * 0.55),
      FSpotlightColor,
      FSpotlightAlpha
    );
  end;

  // 2. Shimmer Sweep diagonal
  if FShimmerActive and (FShimmerProgress >= 0.0) and (FShimmerProgress <= 1.0) then
  begin
    TFluiMotionGDI.DrawShimmerSweep(
      AGraphics,
      AClipPath,
      ABodyRect,
      FShimmerProgress,
      FShimmerColor,
      FShimmerAlpha
    );
  end;

  // 3. Click Ripple
  if FRippleActive and (FRippleProgress > 0.0) and (FRippleProgress < 1.0) then
  begin
    LMaxR := Sqrt(Sqr(ABodyRect.Width) + Sqr(ABodyRect.Height)) * 0.85;
    TFluiMotionGDI.DrawClickRipple(
      AGraphics,
      AClipPath,
      FRippleX,
      FRippleY,
      FRippleProgress,
      LMaxR,
      FRippleColor,
      FRippleAlpha
    );
  end;
end;

procedure TFluiCustomMotionControl.RenderBorderBeamOverlay(AGraphics: TGPGraphics;
  const ABodyRect: TGPRectF; ARadius: Single);
var
  LShowDesignPreview: Boolean;
  LShowRuntimeBeam: Boolean;
  LAlpha: Byte;
  LFade: Single;
begin
  if not FMotionEnabled then
    Exit;

  LShowDesignPreview := (csDesigning in ComponentState) and FBorderBeam.Enabled;
  LShowRuntimeBeam := (not (csDesigning in ComponentState)) and ShouldAnimateBeam;

  if (not LShowDesignPreview) and (not LShowRuntimeBeam) then
    Exit;

  if FBeamBurstActive and (not FBorderBeam.Enabled or (FBorderBeam.Trigger = mtOnClick)) then
  begin
    // Burst suaviza na entrada e desaparece suavemente ao terminar a volta
    if FBeamBurstProgress < 0.15 then
      LFade := FBeamBurstProgress / 0.15
    else if FBeamBurstProgress > 0.72 then
      LFade := (1.0 - FBeamBurstProgress) / 0.28
    else
      LFade := 1.0;
    LAlpha := FluiClampByte(Round(FBorderBeam.GlowAlpha * EnsureRange(LFade, 0.0, 1.0)));
  end
  else
    LAlpha := FBorderBeam.GlowAlpha;

  if LAlpha < 4 then
    Exit;

  TFluiMotionGDI.DrawBorderBeam(
    AGraphics,
    ABodyRect,
    ARadius,
    FBeamPhase,
    FBorderBeam.ColorStart,
    FBorderBeam.ColorEnd,
    FBorderBeam.Width,
    FBorderBeam.Length,
    LAlpha
  );

  if FBorderBeam.DualBeam then
  begin
    TFluiMotionGDI.DrawBorderBeam(
      AGraphics,
      ABodyRect,
      ARadius,
      Frac(FBeamPhase + 0.5),
      FBorderBeam.ColorEnd,
      FBorderBeam.ColorStart,
      Max(1.2, FBorderBeam.Width * 0.88),
      Max(0.10, FBorderBeam.Length * 0.82),
      FluiClampByte(Round(LAlpha * 0.82))
    );
  end;
end;

procedure TFluiCustomMotionControl.DoHoverEnterMotion;
begin
  if (not FMotionEnabled) or (not Enabled) or (csDesigning in ComponentState) then
    Exit;

  if FShimmerOnHover or (FHoverEffect = heShimmer) then
    TriggerShimmer;

  case FHoverEffect of
    heLift:
      Self.FluiMotion.HoverLift(-FLiftPixels, 180).WithSpring(GetSpring).Start;
    hePulse:
      Self.FluiPulse(FPulseDeltaPx, 280);
    heBorderBeam:
      UpdateAnimTimer;
  end;
end;

procedure TFluiCustomMotionControl.DoHoverLeaveMotion;
begin
  if (not FMotionEnabled) or (csDesigning in ComponentState) then
    Exit;

  if FHoverEffect = heLift then
    Self.FluiMotion.HoverLift(0, 190).WithSpring(TFluiSpring.Smooth).Start;
end;

procedure TFluiCustomMotionControl.DoClickMotion(AX, AY: Single);
begin
  if (not FMotionEnabled) or (not Enabled) or (csDesigning in ComponentState) then
    Exit;

  if FRippleEnabled and (FClickEffect <> ceNone) then
    TriggerRipple(AX, AY)
  else if FClickEffect = ceRipple then
    TriggerRipple(AX, AY);

  if FShimmerOnClick then
    TriggerShimmer;

  if FBorderBeam.Enabled and (FBorderBeam.Trigger = mtOnClick) then
    TriggerBeamBurst;

  case FClickEffect of
    cePressBounce:
      Self.FluiBounce(FBounceHeightPx, 460);
    cePulse:
      Self.FluiPulse(FPulseDeltaPx, 320);
    ceShake:
      Self.FluiShake(FShakeAmplitude, 420);
    ceBorderBeamBurst:
      TriggerBeamBurst;
  end;
end;

procedure TFluiCustomMotionControl.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiCustomMotionControl.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  FHovered := True;
  DoHoverEnterMotion;
  UpdateAnimTimer;
  Invalidate;
end;

procedure TFluiCustomMotionControl.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  FHovered := False;
  FPressed := False;
  FHasMousePos := False;
  DoHoverLeaveMotion;
  UpdateAnimTimer;
  Invalidate;
end;

procedure TFluiCustomMotionControl.WMFluiMotionConfig(var Message: TMessage);
begin
  FMotionEnabled := Message.WParam <> 0;
  if (Message.LParam <> 0) and (FBorderBeam <> nil) then
    FBorderBeam.Enabled := True;
  UpdateAnimTimer;
  Invalidate;
  Message.Result := 1;
end;

procedure TFluiCustomMotionControl.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited MouseMove(Shift, X, Y);
  FMouseX := X;
  FMouseY := Y;
  FHasMousePos := True;
  if ShouldShowSpotlight then
    Invalidate;
end;

procedure TFluiCustomMotionControl.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited MouseDown(Button, Shift, X, Y);
  if (Button = mbLeft) and Enabled then
  begin
    FPressed := True;
    FMouseX := X;
    FMouseY := Y;
    FHasMousePos := True;
    DoClickMotion(X, Y);
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.MouseUp(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited MouseUp(Button, Shift, X, Y);
  if FPressed then
  begin
    FPressed := False;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetMotionEnabled(const Value: Boolean);
begin
  if FMotionEnabled <> Value then
  begin
    FMotionEnabled := Value;
    if not FMotionEnabled then
    begin
      FShimmerActive := False;
      FRippleActive := False;
      FBeamBurstActive := False;
    end;
    UpdateAnimTimer;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetBorderBeam(const Value: TFluiMotionBorderBeam);
begin
  FBorderBeam.Assign(Value);
end;

procedure TFluiCustomMotionControl.SetHoverEffect(const Value: TFluiHoverEffect);
begin
  if FHoverEffect <> Value then
  begin
    FHoverEffect := Value;
    UpdateAnimTimer;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetClickEffect(const Value: TFluiClickEffect);
begin
  if FClickEffect <> Value then
  begin
    FClickEffect := Value;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetSpotlightEnabled(const Value: Boolean);
begin
  if FSpotlightEnabled <> Value then
  begin
    FSpotlightEnabled := Value;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetSpotlightColor(const Value: TColor);
begin
  if FSpotlightColor <> Value then
  begin
    FSpotlightColor := Value;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetSpotlightAlpha(const Value: Byte);
begin
  if FSpotlightAlpha <> Value then
  begin
    FSpotlightAlpha := Value;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetShimmerOnHover(const Value: Boolean);
begin
  FShimmerOnHover := Value;
end;

procedure TFluiCustomMotionControl.SetShimmerOnClick(const Value: Boolean);
begin
  FShimmerOnClick := Value;
end;

procedure TFluiCustomMotionControl.SetShimmerColor(const Value: TColor);
begin
  if FShimmerColor <> Value then
  begin
    FShimmerColor := Value;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetShimmerAlpha(const Value: Byte);
begin
  if FShimmerAlpha <> Value then
  begin
    FShimmerAlpha := Value;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetRippleEnabled(const Value: Boolean);
begin
  FRippleEnabled := Value;
end;

procedure TFluiCustomMotionControl.SetRippleColor(const Value: TColor);
begin
  if FRippleColor <> Value then
  begin
    FRippleColor := Value;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetRippleAlpha(const Value: Byte);
begin
  if FRippleAlpha <> Value then
  begin
    FRippleAlpha := Value;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetSpringPreset(const Value: TFluiSpringPreset);
begin
  FSpringPreset := Value;
end;

procedure TFluiCustomMotionControl.SetLiftPixels(const Value: Integer);
begin
  FLiftPixels := EnsureRange(Value, 1, 24);
end;

procedure TFluiCustomMotionControl.SetShakeAmplitude(const Value: Integer);
begin
  FShakeAmplitude := EnsureRange(Value, 2, 32);
end;

procedure TFluiCustomMotionControl.SetPulseDeltaPx(const Value: Integer);
begin
  FPulseDeltaPx := EnsureRange(Value, 2, 24);
end;

procedure TFluiCustomMotionControl.SetBounceHeightPx(const Value: Integer);
begin
  FBounceHeightPx := EnsureRange(Value, 4, 40);
end;

procedure TFluiCustomMotionControl.SetCornerRadius(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := EnsureRange(Value, 0.0, 48.0);
  if Abs(FCornerRadius - LClamped) > 0.01 then
  begin
    FCornerRadius := LClamped;
    Invalidate;
  end;
end;

procedure TFluiCustomMotionControl.SetBorderWidth(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := EnsureRange(Value, 0.0, 6.0);
  if Abs(FBorderWidth - LClamped) > 0.01 then
  begin
    FBorderWidth := LClamped;
    Invalidate;
  end;
end;

{ TFluiMotionCard }

constructor TFluiMotionCard.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csAcceptsControls];
  Width := 260;
  Height := 120;

  FTitle := 'FluiMotionCard';
  FSubtitle := 'Configure BorderBeam, Spotlight e efeitos no Object Inspector.';
  FBadgeText := '';
  FShowHeader := True;
  FCardColor := FLUI_ZINC_900;
  Color := FCardColor;
  FBorderColor := FLUI_ZINC_800;
  FTitleColor := FLUI_WHITE;
  FSubtitleColor := FLUI_ZINC_400;
  FAccentColor := FLUI_CYAN;
  HoverEffect := heSpotlight;
  ClickEffect := ceRipple;
  Font.Name := 'Segoe UI';
  Font.Size := 10;
end;

procedure TFluiMotionCard.SetTitle(const Value: string);
begin
  if FTitle <> Value then
  begin
    FTitle := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionCard.SetSubtitle(const Value: string);
begin
  if FSubtitle <> Value then
  begin
    FSubtitle := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionCard.SetBadgeText(const Value: string);
begin
  if FBadgeText <> Value then
  begin
    FBadgeText := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionCard.SetShowHeader(const Value: Boolean);
begin
  if FShowHeader <> Value then
  begin
    FShowHeader := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionCard.SetCardColor(const Value: TColor);
begin
  if FCardColor <> Value then
  begin
    FCardColor := Value;
    Color := FCardColor;
    Invalidate;
  end;
end;

procedure TFluiMotionCard.SetBorderColor(const Value: TColor);
begin
  if FBorderColor <> Value then
  begin
    FBorderColor := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionCard.SetTitleColor(const Value: TColor);
begin
  if FTitleColor <> Value then
  begin
    FTitleColor := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionCard.SetSubtitleColor(const Value: TColor);
begin
  if FSubtitleColor <> Value then
  begin
    FSubtitleColor := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionCard.SetAccentColor(const Value: TColor);
begin
  if FAccentColor <> Value then
  begin
    FAccentColor := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionCard.Paint;
var
  LBuf: TBitmap;
  LG: TGPGraphics;
  LOuterBrush: TGPSolidBrush;
  LFillBrush: TGPSolidBrush;
  LBorderPen: TGPPen;
  LBodyRect: TGPRectF;
  LPath: TGPGraphicsPath;
  LBadgePath: TGPGraphicsPath;
  LBadgeBrush: TGPSolidBrush;
  LBadgePen: TGPPen;
  LBadgeRect: TGPRectF;
  LTitleRect: TGPRectF;
  LSubRect: TGPRectF;
  LBorderCol: TColor;
  LSurfaceCol: TColor;
  LBadgeW: Single;
  LInset: Single;
begin
  if (Width <= 2) or (Height <= 2) then
    Exit;

  LBuf := TBitmap.Create;
  try
    LBuf.PixelFormat := pf32bit;
    LBuf.SetSize(Width, Height);

    LG := TGPGraphics.Create(LBuf.Canvas.Handle);
    try
      LG.SetSmoothingMode(SmoothingModeAntiAlias);
      LG.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);
      LG.SetPixelOffsetMode(PixelOffsetModeHighQuality);

      // 1. Preenchimento exato da cor do Parent fora dos cantos arredondados
      LSurfaceCol := GetParentSurfaceColor;
      LOuterBrush := TGPSolidBrush.Create(FluiColorToGDIP(LSurfaceCol));
      try
        LG.FillRectangle(LOuterBrush, 0.0, 0.0, Single(Width), Single(Height));
      finally
        LOuterBrush.Free;
      end;

      LInset := 4.0;
      LBodyRect := MakeRect(LInset, LInset, Max(2.0, Width - LInset * 2.0), Max(2.0, Height - LInset * 2.0));
      LPath := TFluiMotionGDI.CreateRoundedRectPath(LBodyRect, CornerRadius);
      try
        // 2. Fundo do card
        LFillBrush := TGPSolidBrush.Create(FluiColorToGDIP(FCardColor));
        try
          LG.FillPath(LFillBrush, LPath);
        finally
          LFillBrush.Free;
        end;

        // 3. Overlays internos (Spotlight, Shimmer, Ripple)
        RenderMotionOverlays(LG, LBodyRect, CornerRadius, LPath);

        // 4. Borda base
        if (FBorderColor <> clNone) and (BorderWidth > 0.05) then
        begin
          if Hovered and Enabled then
            LBorderCol := FluiLerpColor(FBorderColor, FAccentColor, 0.45)
          else
            LBorderCol := FBorderColor;

          LBorderPen := TGPPen.Create(FluiColorToGDIP(LBorderCol), BorderWidth);
          try
            LG.DrawPath(LBorderPen, LPath);
          finally
            LBorderPen.Free;
          end;
        end;

        // 5. BorderBeam luminoso sobre o perímetro
        RenderBorderBeamOverlay(LG, LBodyRect, CornerRadius);

        // 6. Conteúdo de cabeçalho (Title / Subtitle / Badge)
        if FShowHeader then
        begin
          if FBadgeText <> '' then
          begin
            LBadgeW := Max(56.0, System.Length(FBadgeText) * 7.2 + 18.0);
            LBadgeRect := MakeRect(LBodyRect.X + LBodyRect.Width - LBadgeW - 14.0, LBodyRect.Y + 11.0, LBadgeW, 22.0);
            LBadgePath := TFluiMotionGDI.CreateRoundedRectPath(LBadgeRect, 11.0);
            try
              LBadgeBrush := TGPSolidBrush.Create(FluiColorToGDIP(FAccentColor, 34));
              LBadgePen := TGPPen.Create(FluiColorToGDIP(FAccentColor, 130), 1.0);
              try
                LG.FillPath(LBadgeBrush, LBadgePath);
                LG.DrawPath(LBadgePen, LBadgePath);
              finally
                LBadgePen.Free;
                LBadgeBrush.Free;
              end;
            finally
              LBadgePath.Free;
            end;
            DrawTextGP(LG, FBadgeText, 7.8, FontStyleBold, LBadgeRect,
              StringAlignmentCenter, StringAlignmentCenter, FAccentColor, False);
          end;

          if FSubtitle = '' then
          begin
            LTitleRect := MakeRect(LBodyRect.X + 6.0, LBodyRect.Y + 4.0,
              LBodyRect.Width - 12.0, LBodyRect.Height - 8.0);
            DrawTextGP(LG, FTitle, 9.4, FontStyleBold, LTitleRect,
              StringAlignmentCenter, StringAlignmentCenter, FTitleColor, False);
          end
          else
          begin
            if FBadgeText <> '' then
              LTitleRect := MakeRect(LBodyRect.X + 16.0, LBodyRect.Y + 12.0,
                LBodyRect.Width - 104.0, 22.0)
            else
              LTitleRect := MakeRect(LBodyRect.X + 16.0, LBodyRect.Y + 11.0,
                LBodyRect.Width - 32.0, 22.0);
            DrawTextGP(LG, FTitle, 10.0, FontStyleBold, LTitleRect,
              StringAlignmentNear, StringAlignmentCenter, FTitleColor, False);

            LSubRect := MakeRect(LBodyRect.X + 16.0, LBodyRect.Y + 35.0,
              LBodyRect.Width - 32.0, Max(18.0, LBodyRect.Height - 43.0));
            DrawTextGP(LG, FSubtitle, 8.6, FontStyleRegular, LSubRect,
              StringAlignmentNear, StringAlignmentNear, FSubtitleColor, True);
          end;
        end;
      finally
        LPath.Free;
      end;
    finally
      LG.Free;
    end;

    Canvas.Draw(0, 0, LBuf);
  finally
    LBuf.Free;
  end;
end;

{ TFluiMotionButton }

constructor TFluiMotionButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 180;
  Height := 42;
  TabStop := True;
  Caption := 'FluiMotionButton';

  FButtonColor := FLUI_BLUE_600;
  FHoverColor := clNone;
  FPressedColor := clNone;
  FTextColor := clWhite;
  FBorderColor := clNone;
  FModalResult := mrNone;
  FDefault := False;
  FCancel := False;

  CornerRadius := 10.0;
  HoverEffect := heShimmer;
  ClickEffect := ceRipple;
  SpotlightColor := clWhite;
  SpotlightAlpha := 68;
  ShimmerOnHover := True;
  ShimmerOnClick := True;
  ShimmerAlpha := 135;
  RippleEnabled := True;
  RippleColor := clWhite;
  RippleAlpha := 125;
  Font.Name := 'Segoe UI';
  Font.Size := 10;
  Font.Style := [fsBold];
end;

function TFluiMotionButton.ResolveFillColor: TColor;
begin
  if not Enabled then
  begin
    Result := FluiLerpColor(FButtonColor, FLUI_ZINC_400, 0.55);
    Exit;
  end;

  if Pressed or FKeyPressed then
  begin
    if FPressedColor <> clNone then
      Result := FPressedColor
    else if IsDarkSurfaceColor(FButtonColor) then
      Result := AdjustBrightnessColor(FButtonColor, -18)
    else
      Result := AdjustBrightnessColor(FButtonColor, -24);
  end
  else if Hovered then
  begin
    if FHoverColor <> clNone then
      Result := FHoverColor
    else if IsDarkSurfaceColor(FButtonColor) then
      Result := AdjustBrightnessColor(FButtonColor, 16)
    else
      Result := AdjustBrightnessColor(FButtonColor, -10);
  end
  else
    Result := FButtonColor;
end;

procedure TFluiMotionButton.Paint;
var
  LBuf: TBitmap;
  LG: TGPGraphics;
  LOuterBrush: TGPSolidBrush;
  LFillBrush: TGPSolidBrush;
  LBorderPen: TGPPen;
  LFocusPen: TGPPen;
  LBodyRect: TGPRectF;
  LFocusRect: TGPRectF;
  LTextRect: TGPRectF;
  LPath: TGPGraphicsPath;
  LFocusPath: TGPGraphicsPath;
  LSurfaceCol: TColor;
  LFillCol: TColor;
  LTextCol: TColor;
  LInset: Single;
  LFontStyle: Integer;
begin
  if (Width <= 2) or (Height <= 2) then
    Exit;

  LBuf := TBitmap.Create;
  try
    LBuf.PixelFormat := pf32bit;
    LBuf.SetSize(Width, Height);

    LG := TGPGraphics.Create(LBuf.Canvas.Handle);
    try
      LG.SetSmoothingMode(SmoothingModeAntiAlias);
      LG.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);
      LG.SetPixelOffsetMode(PixelOffsetModeHighQuality);

      // 1. Limpeza exata dos cantos com a cor do Parent
      LSurfaceCol := GetParentSurfaceColor;
      LOuterBrush := TGPSolidBrush.Create(FluiColorToGDIP(LSurfaceCol));
      try
        LG.FillRectangle(LOuterBrush, 0.0, 0.0, Single(Width), Single(Height));
      finally
        LOuterBrush.Free;
      end;

      LInset := 4.0;
      LBodyRect := MakeRect(LInset, LInset, Max(2.0, Width - LInset * 2.0), Max(2.0, Height - LInset * 2.0));
      LPath := TFluiMotionGDI.CreateRoundedRectPath(LBodyRect, CornerRadius);
      try
        // 2. Fundo do botão
        LFillCol := ResolveFillColor;
        LFillBrush := TGPSolidBrush.Create(FluiColorToGDIP(LFillCol));
        try
          LG.FillPath(LFillBrush, LPath);
        finally
          LFillBrush.Free;
        end;

        // 3. Overlays internos (Spotlight, Shimmer, Ripple)
        RenderMotionOverlays(LG, LBodyRect, CornerRadius, LPath);

        // 4. Borda opcional
        if (FBorderColor <> clNone) and (BorderWidth > 0.05) then
        begin
          LBorderPen := TGPPen.Create(FluiColorToGDIP(FBorderColor), BorderWidth);
          try
            LG.DrawPath(LBorderPen, LPath);
          finally
            LBorderPen.Free;
          end;
        end;

        // 5. Anel de foco
        if Focused and (not (csDesigning in ComponentState)) then
        begin
          LFocusRect := MakeRect(LBodyRect.X - 2.0, LBodyRect.Y - 2.0,
            LBodyRect.Width + 4.0, LBodyRect.Height + 4.0);
          LFocusPath := TFluiMotionGDI.CreateRoundedRectPath(LFocusRect, CornerRadius + 2.0);
          try
            LFocusPen := TGPPen.Create(FluiColorToGDIP(FLUI_BLUE_500, 175), 1.6);
            try
              LG.DrawPath(LFocusPen, LFocusPath);
            finally
              LFocusPen.Free;
            end;
          finally
            LFocusPath.Free;
          end;
        end;

        // 6. BorderBeam luminoso
        RenderBorderBeamOverlay(LG, LBodyRect, CornerRadius);

        // 7. Caption centralizado em GDI+
        LFontStyle := FontStyleRegular;
        if fsBold in Font.Style then
          LFontStyle := LFontStyle or FontStyleBold;
        if fsItalic in Font.Style then
          LFontStyle := LFontStyle or FontStyleItalic;

        if Enabled then
          LTextCol := FTextColor
        else
          LTextCol := FLUI_ZINC_300;

        LTextRect := MakeRect(LBodyRect.X + 10.0, LBodyRect.Y + 2.0,
          Max(4.0, LBodyRect.Width - 20.0), Max(4.0, LBodyRect.Height - 4.0));
        DrawTextGP(LG, Caption, Max(8.0, Abs(Font.Size)), LFontStyle, LTextRect,
          StringAlignmentCenter, StringAlignmentCenter, LTextCol, False);
      finally
        LPath.Free;
      end;
    finally
      LG.Free;
    end;

    Canvas.Draw(0, 0, LBuf);
  finally
    LBuf.Free;
  end;
end;

procedure TFluiMotionButton.Click;
var
  LForm: TCustomForm;
begin
  LForm := GetParentForm(Self);
  if (LForm <> nil) and (FModalResult <> mrNone) then
    LForm.ModalResult := FModalResult;
  inherited Click;
end;

procedure TFluiMotionButton.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if Enabled and ((Key = VK_SPACE) or (Key = VK_RETURN)) then
  begin
    if not FKeyPressed then
    begin
      FKeyPressed := True;
      DoClickMotion(Width * 0.5, Height * 0.5);
      Invalidate;
    end;
    if Key = VK_RETURN then
    begin
      FKeyPressed := False;
      Click;
      Invalidate;
    end;
  end;
end;

procedure TFluiMotionButton.KeyUp(var Key: Word; Shift: TShiftState);
begin
  inherited KeyUp(Key, Shift);
  if FKeyPressed and (Key = VK_SPACE) then
  begin
    FKeyPressed := False;
    Invalidate;
    if Enabled then
      Click;
  end;
end;

procedure TFluiMotionButton.CMTextChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

procedure TFluiMotionButton.CMDialogKey(var Message: TCMDialogKey);
begin
  if Enabled and Visible and (not (csDesigning in ComponentState)) then
  begin
    if ((Message.CharCode = VK_RETURN) and FDefault) or
       ((Message.CharCode = VK_ESCAPE) and FCancel) then
    begin
      DoClickMotion(Width * 0.5, Height * 0.5);
      Click;
      Message.Result := 1;
      Exit;
    end;
  end;
  inherited;
end;

procedure TFluiMotionButton.WMSetFocus(var Message: TWMSetFocus);
begin
  inherited;
  UpdateAnimTimer;
  Invalidate;
end;

procedure TFluiMotionButton.WMKillFocus(var Message: TWMKillFocus);
begin
  inherited;
  FKeyPressed := False;
  UpdateAnimTimer;
  Invalidate;
end;

procedure TFluiMotionButton.SetButtonColor(const Value: TColor);
begin
  if FButtonColor <> Value then
  begin
    FButtonColor := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionButton.SetHoverColor(const Value: TColor);
begin
  if FHoverColor <> Value then
  begin
    FHoverColor := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionButton.SetPressedColor(const Value: TColor);
begin
  if FPressedColor <> Value then
  begin
    FPressedColor := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionButton.SetTextColor(const Value: TColor);
begin
  if FTextColor <> Value then
  begin
    FTextColor := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionButton.SetBorderColor(const Value: TColor);
begin
  if FBorderColor <> Value then
  begin
    FBorderColor := Value;
    Invalidate;
  end;
end;

procedure TFluiMotionButton.SetDefault(const Value: Boolean);
begin
  FDefault := Value;
end;

procedure TFluiMotionButton.SetCancel(const Value: Boolean);
begin
  FCancel := Value;
end;

{ TFluiMotionEffect }

constructor TFluiMotionEffect.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTarget := nil;
  FHooked := False;
  FEnabled := True;
  FHoverEffect := heLift;
  FClickEffect := cePressBounce;
  FSpringPreset := fspSnappy;
  FLiftPixels := 4;
  FShakeAmplitude := 8;
  FPulseDeltaPx := 6;
  FBounceHeightPx := 12;
end;

destructor TFluiMotionEffect.Destroy;
begin
  UnhookTarget;
  inherited Destroy;
end;

procedure TFluiMotionEffect.Loaded;
begin
  inherited Loaded;
  if not (csDesigning in ComponentState) then
    HookTarget;
end;

procedure TFluiMotionEffect.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (AComponent = FTarget) then
  begin
    FHooked := False;
    FOrigWindowProc := nil;
    FTarget := nil;
  end;
end;

procedure TFluiMotionEffect.HookTarget;
begin
  if (FTarget = nil) or FHooked or (csDesigning in ComponentState) then
    Exit;

  FOrigWindowProc := FTarget.WindowProc;
  FTarget.WindowProc := TargetWindowProc;
  FHooked := True;
end;

procedure TFluiMotionEffect.UnhookTarget;
begin
  if FHooked and (FTarget <> nil) then
  begin
    FTarget.WindowProc := FOrigWindowProc;
    FOrigWindowProc := nil;
    FHooked := False;
  end;
end;

procedure TFluiMotionEffect.TargetWindowProc(var Message: TMessage);
begin
  if Assigned(FOrigWindowProc) then
    FOrigWindowProc(Message);

  if (not FEnabled) or (FTarget = nil) or (not FTarget.Enabled) then
    Exit;

  case Message.Msg of
    CM_MOUSEENTER:
      TriggerHoverIn;
    CM_MOUSELEAVE:
      TriggerHoverOut;
    WM_LBUTTONDOWN:
      TriggerClick;
    WM_FLUI_MOTION_CONFIG:
      FEnabled := Message.WParam <> 0;
  end;
end;

function TFluiMotionEffect.GetSpring: TFluiSpring;
begin
  Result := FluiSpringFromPreset(FSpringPreset);
end;

procedure TFluiMotionEffect.TriggerHoverIn;
begin
  if (not FEnabled) or (FTarget = nil) or (csDesigning in ComponentState) then
    Exit;

  case FHoverEffect of
    heLift:
      FTarget.FluiMotion.HoverLift(-FLiftPixels, 180).WithSpring(GetSpring).Start;
    hePulse:
      FTarget.FluiPulse(FPulseDeltaPx, 280);
  end;
end;

procedure TFluiMotionEffect.TriggerHoverOut;
begin
  if (not FEnabled) or (FTarget = nil) or (csDesigning in ComponentState) then
    Exit;

  if FHoverEffect = heLift then
    FTarget.FluiMotion.HoverLift(0, 190).WithSpring(TFluiSpring.Smooth).Start;
end;

procedure TFluiMotionEffect.TriggerClick;
begin
  if (not FEnabled) or (FTarget = nil) or (csDesigning in ComponentState) then
    Exit;

  case FClickEffect of
    cePressBounce:
      FTarget.FluiBounce(FBounceHeightPx, 460);
    cePulse:
      FTarget.FluiPulse(FPulseDeltaPx, 320);
    ceShake:
      FTarget.FluiShake(FShakeAmplitude, 420);
  end;
end;

procedure TFluiMotionEffect.TriggerShake;
begin
  if FTarget <> nil then
    FTarget.FluiShake(FShakeAmplitude, 420);
end;

procedure TFluiMotionEffect.TriggerPulse;
begin
  if FTarget <> nil then
    FTarget.FluiPulse(FPulseDeltaPx, 320);
end;

procedure TFluiMotionEffect.TriggerBounce;
begin
  if FTarget <> nil then
    FTarget.FluiBounce(FBounceHeightPx, 460);
end;

procedure TFluiMotionEffect.TriggerSlideIn(ADir: TFluiTransitionDirection;
  ADistance: Integer);
begin
  if FTarget <> nil then
    FTarget.FluiMotion.SlideIn(ADir, ADistance, 340).WithSpring(GetSpring).Start;
end;

procedure TFluiMotionEffect.SetTarget(const Value: TControl);
begin
  if FTarget <> Value then
  begin
    UnhookTarget;
    if FTarget <> nil then
      FTarget.RemoveFreeNotification(Self);
    FTarget := Value;
    if FTarget <> nil then
    begin
      FTarget.FreeNotification(Self);
      if not (csLoading in ComponentState) then
        HookTarget;
    end;
  end;
end;

procedure TFluiMotionEffect.SetEnabled(const Value: Boolean);
begin
  FEnabled := Value;
end;

procedure TFluiMotionEffect.SetHoverEffect(const Value: TFluiHoverEffect);
begin
  FHoverEffect := Value;
end;

procedure TFluiMotionEffect.SetClickEffect(const Value: TFluiClickEffect);
begin
  FClickEffect := Value;
end;

procedure TFluiMotionEffect.SetSpringPreset(const Value: TFluiSpringPreset);
begin
  FSpringPreset := Value;
end;

procedure TFluiMotionEffect.SetLiftPixels(const Value: Integer);
begin
  FLiftPixels := EnsureRange(Value, 1, 24);
end;

procedure TFluiMotionEffect.SetShakeAmplitude(const Value: Integer);
begin
  FShakeAmplitude := EnsureRange(Value, 2, 32);
end;

procedure TFluiMotionEffect.SetPulseDeltaPx(const Value: Integer);
begin
  FPulseDeltaPx := EnsureRange(Value, 2, 24);
end;

procedure TFluiMotionEffect.SetBounceHeightPx(const Value: Integer);
begin
  FBounceHeightPx := EnsureRange(Value, 4, 40);
end;

end.
