unit UFormDemo;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  System.Math,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.Imaging.pngimage,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ,
  FluiMotion.Types,
  FluiMotion.GDI,
  FluiMotion.Engine,
  FluiMotion.Builder,
  FluiMotion.Helper,
  FluiMotion4D;

type
  TFluiMotionCard = class(TCustomControl)
  private
    FTitle: string;
    FSubtitle: string;
    FBadgeText: string;
    FCardFill: TColor;
    FCardBorder: TColor;
    FTextColor: TColor;
    FSubTextColor: TColor;
    FAccentColor: TColor;
    FBeamStart: TColor;
    FBeamEnd: TColor;
    FBeamWidth: Single;
    FBeamLength: Single;
    FBeamPhase: Single;
    FAlwaysBeam: Boolean;
    FDualBeam: Boolean;
    FEnableSpotlight: Boolean;
    FEnableShimmer: Boolean;
    FShimmerProgress: Single;
    FRippleProgress: Single;
    FRippleX: Single;
    FRippleY: Single;
    FMouseX: Single;
    FMouseY: Single;
    FHovered: Boolean;
    FCornerRadius: Single;
    FHoverEffect: TFluiHoverEffect;
    FClickEffect: TFluiClickEffect;
    FOnAction: TNotifyEvent;

    function CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
    procedure DrawTextGP(AGraphics: TGPGraphics; const AText: string;
      ASize: Single; AStyle: Integer; const ARect: TGPRectF;
      AHAlign, AVAlign: TStringAlignment; AColor: TColor;
      AWrap: Boolean = False);
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
  protected
    procedure Paint; override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure TriggerRippleAt(AX, AY: Single);
    procedure TriggerShimmer;
    procedure AdvanceBeam(ADeltaPhase: Single);

    property Title: string read FTitle write FTitle;
    property Subtitle: string read FSubtitle write FSubtitle;
    property BadgeText: string read FBadgeText write FBadgeText;
    property CardFill: TColor read FCardFill write FCardFill;
    property CardBorder: TColor read FCardBorder write FCardBorder;
    property TextColor: TColor read FTextColor write FTextColor;
    property SubTextColor: TColor read FSubTextColor write FSubTextColor;
    property AccentColor: TColor read FAccentColor write FAccentColor;
    property BeamStart: TColor read FBeamStart write FBeamStart;
    property BeamEnd: TColor read FBeamEnd write FBeamEnd;
    property BeamWidth: Single read FBeamWidth write FBeamWidth;
    property BeamLength: Single read FBeamLength write FBeamLength;
    property BeamPhase: Single read FBeamPhase write FBeamPhase;
    property AlwaysBeam: Boolean read FAlwaysBeam write FAlwaysBeam;
    property DualBeam: Boolean read FDualBeam write FDualBeam;
    property EnableSpotlight: Boolean read FEnableSpotlight write FEnableSpotlight;
    property EnableShimmer: Boolean read FEnableShimmer write FEnableShimmer;
    property CornerRadius: Single read FCornerRadius write FCornerRadius;
    property HoverEffect: TFluiHoverEffect read FHoverEffect write FHoverEffect;
    property ClickEffect: TFluiClickEffect read FClickEffect write FClickEffect;
    property OnAction: TNotifyEvent read FOnAction write FOnAction;
  end;

  TFluiCurveRacePanel = class(TCustomControl)
  private
    FValues: array[0..4] of Single;
    FColors: array[0..4] of TColor;
    FNames: array[0..4] of string;
    FRacing: Boolean;
    function CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
    procedure DrawTextGP(AGraphics: TGPGraphics; const AText: string;
      ASize: Single; AStyle: Integer; const ARect: TGPRectF;
      AHAlign, AVAlign: TStringAlignment; AColor: TColor);
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
  protected
    procedure Paint; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure StartRace;
    procedure SetPreviewSnapshot;
  end;

  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    pnlPreviewContainer: TPanel;
    pnlHeroCard: TPanel;
    lbHeroTitle: TLabel;
    lbHeroHint: TLabel;
    pnlPlaygroundCard: TPanel;
    lbPlaygroundTitle: TLabel;
    lbEventStatus: TLabel;
    pnlRaceCard: TPanel;
    lbRaceTitle: TLabel;
    ScrollBox1: TScrollBox;
    gbPresetBeam: TGroupBox;
    lbPreset: TLabel;
    lbBeamSpeed: TLabel;
    lbBeamWidth: TLabel;
    lbBeamLength: TLabel;
    lbBeamStart: TLabel;
    lbBeamEnd: TLabel;
    cbbPreset: TComboBox;
    chkReducedMotion: TCheckBox;
    tbarBeamSpeed: TTrackBar;
    tbarBeamWidth: TTrackBar;
    tbarBeamLength: TTrackBar;
    cbBeamStart: TColorBox;
    cbBeamEnd: TColorBox;
    btnBeamBurst: TButton;
    gbEffects: TGroupBox;
    lbHoverEff: TLabel;
    lbClickEff: TLabel;
    lbCurve: TLabel;
    cbbHoverEffect: TComboBox;
    cbbClickEffect: TComboBox;
    cbbCurve: TComboBox;
    gbActions: TGroupBox;
    btnShake: TButton;
    btnPulse: TButton;
    btnBounce: TButton;
    btnSlideIn: TButton;
    btnStartRace: TButton;
    btnStopAll: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbbPresetChange(Sender: TObject);
    procedure LiveConfigChange(Sender: TObject);
    procedure ColorConfigChange(Sender: TObject);
    procedure btnBeamBurstClick(Sender: TObject);
    procedure btnShakeClick(Sender: TObject);
    procedure btnPulseClick(Sender: TObject);
    procedure btnBounceClick(Sender: TObject);
    procedure btnSlideInClick(Sender: TObject);
    procedure btnStartRaceClick(Sender: TObject);
    procedure btnStopAllClick(Sender: TObject);
  private
    FLoadedFontPath: string;
    FUpdatingUI: Boolean;
    FInitialShown: Boolean;
    FMotion: TFluiMotion;
    FBeamTimer: TTimer;
    FHeroNeonCard: TFluiMotionCard;
    FHeroSpotCard: TFluiMotionCard;
    FHeroBtnRipple: TFluiMotionCard;
    FHeroBtnBurst: TFluiMotionCard;
    FPlayCards: array[0..3] of TFluiMotionCard;
    FTabButtons: array[0..2] of TButton;
    FTabStage: TPanel;
    FTabContentCard: TFluiMotionCard;
    FCurrentTab: Integer;
    FRacePanel: TFluiCurveRacePanel;
    FBeamDurationMs: Integer;
    procedure RegisterGoogleSansFont;
    procedure UnregisterGoogleSansFont;
    procedure LoadFluiLogo;
    procedure BuildHeroCards;
    procedure BuildPlaygroundCards;
    procedure BuildRacePanel;
    procedure SyncControlsFromMotion;
    procedure BeamTimerTick(Sender: TObject);
    procedure HandleHeroCardAction(Sender: TObject);
    procedure HandlePlayCardAction(Sender: TObject);
    procedure HandleTabButtonClick(Sender: TObject);
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  FLUI_FR_PRIVATE = $10;

{ TFluiMotionCard }

constructor TFluiMotionCard.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csOpaque, csClickEvents];
  DoubleBuffered := True;
  Cursor := crHandPoint;
  Color := FLUI_ZINC_950;
  FCardFill := FLUI_ZINC_900;
  FCardBorder := FLUI_ZINC_800;
  FTextColor := FLUI_ZINC_50;
  FSubTextColor := FLUI_ZINC_400;
  FAccentColor := FLUI_BLUE_500;
  FBeamStart := FLUI_CYAN;
  FBeamEnd := FLUI_VIOLET;
  FBeamWidth := 2.8;
  FBeamLength := 0.30;
  FBeamPhase := 0.18;
  FAlwaysBeam := False;
  FDualBeam := False;
  FEnableSpotlight := True;
  FEnableShimmer := False;
  FShimmerProgress := -1.0;
  FRippleProgress := -1.0;
  FRippleX := 0.0;
  FRippleY := 0.0;
  FMouseX := 0.0;
  FMouseY := 0.0;
  FHovered := False;
  FCornerRadius := 12.0;
  FHoverEffect := heSpotlight;
  FClickEffect := ceRipple;
end;

function TFluiMotionCard.CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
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

procedure TFluiMotionCard.DrawTextGP(AGraphics: TGPGraphics;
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

  LFam := CreateFontFamilySafe('Google Sans');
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

procedure TFluiMotionCard.AdvanceBeam(ADeltaPhase: Single);
begin
  if FAlwaysBeam or (FHovered and (FHoverEffect = heBorderBeam)) then
  begin
    FBeamPhase := Frac(FBeamPhase + ADeltaPhase);
    if FBeamPhase < 0.0 then
      FBeamPhase := FBeamPhase + 1.0;
    Invalidate;
  end;
end;

procedure TFluiMotionCard.TriggerRippleAt(AX, AY: Single);
begin
  FRippleX := AX;
  FRippleY := AY;
  Self.FluiMotion.Custom(480,
    procedure(P: Single)
    begin
      if P >= 1.0 then
        FRippleProgress := -1.0
      else
        FRippleProgress := P;
      Invalidate;
    end).WithEase(feLinear).Start;
end;

procedure TFluiMotionCard.TriggerShimmer;
begin
  Self.FluiMotion.Custom(760,
    procedure(P: Single)
    begin
      if P >= 1.0 then
        FShimmerProgress := -1.0
      else
        FShimmerProgress := P;
      Invalidate;
    end).WithEase(feInOutSine).Start;
end;

procedure TFluiMotionCard.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  FHovered := True;
  case FHoverEffect of
    heLift:    Self.FluiMotion.HoverLift(-4, 180).WithSpring(TFluiSpring.Snappy).Start;
    heShimmer: TriggerShimmer;
    hePulse:   Self.FluiPulse(4, 300);
  end;
  Invalidate;
end;

procedure TFluiMotionCard.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  FHovered := False;
  if FHoverEffect = heLift then
    Self.FluiMotion.HoverLift(0, 180).WithEase(feOutCubic).Start;
  Invalidate;
end;

procedure TFluiMotionCard.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiMotionCard.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited MouseMove(Shift, X, Y);
  FMouseX := X;
  FMouseY := Y;
  if FEnableSpotlight and FHovered then
    Invalidate;
end;

procedure TFluiMotionCard.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited MouseDown(Button, Shift, X, Y);
  if Button <> mbLeft then
    Exit;

  case FClickEffect of
    ceRipple:          TriggerRippleAt(X, Y);
    cePressBounce:     Self.FluiBounce(10, 420);
    cePulse:           Self.FluiPulse(5, 320);
    ceShake:           Self.FluiShake(8, 420);
    ceBorderBeamBurst:
      begin
        TriggerRippleAt(X, Y);
        TriggerShimmer;
      end;
  end;

  if Assigned(FOnAction) then
    FOnAction(Self);
end;

procedure TFluiMotionCard.Paint;
var
  LBuf: TBitmap;
  LG: TGPGraphics;
  LCardRect: TGPRectF;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LBadgeRect: TGPRectF;
  LBadgePath: TGPGraphicsPath;
  LMaxR: Single;
begin
  if (ClientWidth <= 0) or (ClientHeight <= 0) then
    Exit;

  LBuf := TBitmap.Create;
  try
    LBuf.PixelFormat := pf32bit;
    LBuf.SetSize(ClientWidth, ClientHeight);
    LBuf.Canvas.Brush.Style := bsSolid;
    LBuf.Canvas.Brush.Color := Color;
    LBuf.Canvas.FillRect(ClientRect);

    LG := TGPGraphics.Create(LBuf.Canvas.Handle);
    try
      LG.SetSmoothingMode(SmoothingModeAntiAlias);
      LG.SetPixelOffsetMode(PixelOffsetModeHighQuality);
      LG.SetTextRenderingHint(TextRenderingHintAntiAliasGridFit);

      LCardRect := MakeRect(4.0, 4.0, ClientWidth - 8.0, ClientHeight - 8.0);
      LPath := TFluiMotionGDI.CreateRoundedRectPath(LCardRect, FCornerRadius);
      try
        // Fundo do cartão
        LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FCardFill));
        try
          LG.FillPath(LBrush, LPath);
        finally
          LBrush.Free;
        end;

        // Cursor Spotlight
        if FEnableSpotlight and FHovered then
          TFluiMotionGDI.DrawCursorSpotlight(LG, LPath, FMouseX, FMouseY,
            Max(ClientWidth, ClientHeight) * 0.55, FAccentColor, 70);

        // Shimmer Sweep
        if FShimmerProgress >= 0.0 then
          TFluiMotionGDI.DrawShimmerSweep(LG, LPath, LCardRect, FShimmerProgress, clWhite, 105);

        // Click Ripple
        if FRippleProgress >= 0.0 then
        begin
          LMaxR := Sqrt(Sqr(ClientWidth) + Sqr(ClientHeight)) * 0.72;
          TFluiMotionGDI.DrawClickRipple(LG, LPath, FRippleX, FRippleY,
            FRippleProgress, LMaxR, FAccentColor, 100);
        end;

        // Borda base sutil
        LPen := TGPPen.Create(FluiColorToGDIP(FCardBorder), 1.0);
        try
          LG.DrawPath(LPen, LPath);
        finally
          LPen.Free;
        end;
      finally
        LPath.Free;
      end;

      // BorderBeam Luminoso (GDI+)
      if FAlwaysBeam or (FHovered and (FHoverEffect = heBorderBeam)) then
      begin
        TFluiMotionGDI.DrawBorderBeam(LG, LCardRect, FCornerRadius, FBeamPhase,
          FBeamStart, FBeamEnd, FBeamWidth, FBeamLength, 165);
        if FDualBeam then
          TFluiMotionGDI.DrawBorderBeam(LG, LCardRect, FCornerRadius, Frac(FBeamPhase + 0.5),
            FBeamEnd, FBeamStart, FBeamWidth * 0.85, FBeamLength * 0.85, 130);
      end;

      // Badge opcional no canto superior direito
      if FBadgeText <> '' then
      begin
        LBadgeRect := MakeRect(LCardRect.X + LCardRect.Width - 78.0, LCardRect.Y + 11.0, 66.0, 20.0);
        LBadgePath := TFluiMotionGDI.CreateRoundedRectPath(LBadgeRect, 10.0);
        try
          LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FAccentColor, 46));
          try LG.FillPath(LBrush, LBadgePath); finally LBrush.Free; end;
          LPen := TGPPen.Create(FluiColorToGDIP(FAccentColor, 150), 1.0);
          try LG.DrawPath(LPen, LBadgePath); finally LPen.Free; end;
        finally
          LBadgePath.Free;
        end;
        DrawTextGP(LG, FBadgeText, 7.3, FontStyleBold, LBadgeRect,
          StringAlignmentCenter, StringAlignmentCenter, FAccentColor);
      end;

      // Textos
      if FSubtitle <> '' then
      begin
        if ClientHeight <= 68 then
        begin
          DrawTextGP(LG, FTitle, 9.2, FontStyleBold,
            MakeRect(LCardRect.X + 14.0, LCardRect.Y + 6.0, LCardRect.Width - 28.0, 20.0),
            StringAlignmentNear, StringAlignmentCenter, FTextColor, False);
          DrawTextGP(LG, FSubtitle, 7.8, FontStyleRegular,
            MakeRect(LCardRect.X + 14.0, LCardRect.Y + 26.0, LCardRect.Width - 28.0, LCardRect.Height - 30.0),
            StringAlignmentNear, StringAlignmentNear, FSubTextColor, False);
        end
        else
        begin
          DrawTextGP(LG, FTitle, 10.0, FontStyleBold,
            MakeRect(LCardRect.X + 14.0, LCardRect.Y + 12.0, LCardRect.Width - 96.0, 22.0),
            StringAlignmentNear, StringAlignmentCenter, FTextColor, False);
          DrawTextGP(LG, FSubtitle, 8.2, FontStyleRegular,
            MakeRect(LCardRect.X + 14.0, LCardRect.Y + 42.0, LCardRect.Width - 28.0, LCardRect.Height - 50.0),
            StringAlignmentNear, StringAlignmentNear, FSubTextColor, True);
        end;
      end
      else
      begin
        DrawTextGP(LG, FTitle, 9.2, FontStyleBold, LCardRect,
          StringAlignmentCenter, StringAlignmentCenter, FTextColor);
      end;
    finally
      LG.Free;
    end;

    Canvas.Draw(0, 0, LBuf);
  finally
    LBuf.Free;
  end;
end;

{ TFluiCurveRacePanel }

constructor TFluiCurveRacePanel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csOpaque, csClickEvents];
  DoubleBuffered := True;
  Cursor := crHandPoint;
  Color := clWhite;

  FNames[0] := 'Spring.Snappy';  FColors[0] := FLUI_BLUE_600;
  FNames[1] := 'Spring.Bouncy';  FColors[1] := FLUI_VIOLET;
  FNames[2] := 'Spring.Smooth';  FColors[2] := FLUI_EMERALD;
  FNames[3] := 'Ease.OutCubic';  FColors[3] := FLUI_AMBER;
  FNames[4] := 'Ease.OutElastic';FColors[4] := FLUI_ROSE;

  SetPreviewSnapshot;
end;

procedure TFluiCurveRacePanel.SetPreviewSnapshot;
begin
  FValues[0] := 0.88;
  FValues[1] := 1.07; // Overshoot característico da mola Bouncy
  FValues[2] := 0.72;
  FValues[3] := 0.81;
  FValues[4] := 0.96;
  FRacing := False;
  Invalidate;
end;

procedure TFluiCurveRacePanel.StartRace;
begin
  TFluiMotionEngine.Instance.StopTarget(Self);
  FRacing := True;
  FValues[0] := 0.0; FValues[1] := 0.0; FValues[2] := 0.0;
  FValues[3] := 0.0; FValues[4] := 0.0;

  Self.FluiMotion
    .Custom(900, procedure(P: Single) begin FValues[0] := P; Invalidate; end).WithSpring(TFluiSpring.Snappy)
    .Custom(1100, procedure(P: Single) begin FValues[1] := P; Invalidate; end).WithSpring(TFluiSpring.Bouncy)
    .Custom(1000, procedure(P: Single) begin FValues[2] := P; Invalidate; end).WithSpring(TFluiSpring.Smooth)
    .Custom(950, procedure(P: Single) begin FValues[3] := P; Invalidate; end).WithEase(feOutCubic)
    .Custom(1150, procedure(P: Single) begin FValues[4] := P; Invalidate; end).WithEase(feOutElastic)
    .OnComplete(procedure begin FRacing := False; Invalidate; end)
    .Start;
end;

function TFluiCurveRacePanel.CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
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

procedure TFluiCurveRacePanel.DrawTextGP(AGraphics: TGPGraphics;
  const AText: string; ASize: Single; AStyle: Integer; const ARect: TGPRectF;
  AHAlign, AVAlign: TStringAlignment; AColor: TColor);
var
  LFam: TGPFontFamily;
  LFnt: TGPFont;
  LFmt: TGPStringFormat;
  LBrush: TGPSolidBrush;
begin
  LFam := CreateFontFamilySafe('Google Sans');
  try
    LFnt := TGPFont.Create(LFam, ASize, AStyle, UnitPoint);
    try
      LFmt := TGPStringFormat.Create;
      try
        LFmt.SetAlignment(AHAlign);
        LFmt.SetLineAlignment(AVAlign);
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

procedure TFluiCurveRacePanel.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiCurveRacePanel.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited MouseDown(Button, Shift, X, Y);
  if Button = mbLeft then
    StartRace;
end;

procedure TFluiCurveRacePanel.Paint;
var
  LBuf: TBitmap;
  LG: TGPGraphics;
  I: Integer;
  LRowH: Single;
  LY: Single;
  LTrackX: Single;
  LTrackW: Single;
  LGoalX: Single;
  LPosX: Single;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
begin
  if (ClientWidth <= 0) or (ClientHeight <= 0) then
    Exit;

  LBuf := TBitmap.Create;
  try
    LBuf.PixelFormat := pf32bit;
    LBuf.SetSize(ClientWidth, ClientHeight);
    LBuf.Canvas.Brush.Style := bsSolid;
    LBuf.Canvas.Brush.Color := Color;
    LBuf.Canvas.FillRect(ClientRect);

    LG := TGPGraphics.Create(LBuf.Canvas.Handle);
    try
      LG.SetSmoothingMode(SmoothingModeAntiAlias);
      LG.SetPixelOffsetMode(PixelOffsetModeHighQuality);
      LG.SetTextRenderingHint(TextRenderingHintAntiAliasGridFit);

      LTrackX := 116.0;
      LTrackW := Max(60.0, ClientWidth - LTrackX - 66.0);
      LGoalX := LTrackX + LTrackW * 0.86; // Linha de chegada (100%) com espaço para overshoot

      // Linha vertical tracejada de chegada (100%)
      LPen := TGPPen.Create(FluiColorToGDIP(FLUI_ZINC_300), 1.2);
      try
        LPen.SetDashStyle(DashStyleDash);
        LG.DrawLine(LPen, LGoalX, 6.0, LGoalX, ClientHeight - 24.0);
      finally
        LPen.Free;
      end;

      LRowH := (ClientHeight - 28.0) / 5.0;
      for I := 0 to 4 do
      begin
        LY := 8.0 + I * LRowH + LRowH * 0.5;

        DrawTextGP(LG, FNames[I], 8.2, FontStyleBold,
          MakeRect(2.0, LY - 10.0, 108.0, 20.0),
          StringAlignmentNear, StringAlignmentCenter, FLUI_ZINC_900);

        // Trilho
        LPath := TFluiMotionGDI.CreateRoundedRectPath(MakeRect(LTrackX, LY - 3.5, LTrackW, 7.0), 3.5);
        try
          LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FLUI_ZINC_100));
          try LG.FillPath(LBrush, LPath); finally LBrush.Free; end;
        finally
          LPath.Free;
        end;

        // Preenchimento até o ponto atual
        LPosX := LTrackX + (LGoalX - LTrackX) * EnsureRange(FValues[I], -0.1, 1.15);
        if LPosX > LTrackX + 2.0 then
        begin
          LPath := TFluiMotionGDI.CreateRoundedRectPath(
            MakeRect(LTrackX, LY - 3.5, Min(LTrackW, LPosX - LTrackX), 7.0), 3.5);
          try
            LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FColors[I], 165));
            try LG.FillPath(LBrush, LPath); finally LBrush.Free; end;
          finally
            LPath.Free;
          end;
        end;

        // Halo + Bolinha do corredor
        LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FColors[I], 52));
        try LG.FillEllipse(LBrush, LPosX - 10.0, LY - 10.0, 20.0, 20.0); finally LBrush.Free; end;
        LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FColors[I]));
        try LG.FillEllipse(LBrush, LPosX - 6.0, LY - 6.0, 12.0, 12.0); finally LBrush.Free; end;

        // Percentual
        DrawTextGP(LG, Format('%d%%', [Round(FValues[I] * 100.0)]), 8.0, FontStyleBold,
          MakeRect(ClientWidth - 52.0, LY - 10.0, 48.0, 20.0),
          StringAlignmentFar, StringAlignmentCenter, FColors[I]);
      end;

      DrawTextGP(LG, 'Linha tracejada = 100% (observe o overshoot natural das molas) • Clique para correr novamente',
        7.6, FontStyleRegular, MakeRect(2.0, ClientHeight - 20.0, ClientWidth - 4.0, 18.0),
        StringAlignmentNear, StringAlignmentCenter, FLUI_ZINC_500);
    finally
      LG.Free;
    end;

    Canvas.Draw(0, 0, LBuf);
  finally
    LBuf.Free;
  end;
end;

{ TFormDemo }

procedure TFormDemo.RegisterGoogleSansFont;
var
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  FLoadedFontPath := '';
  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[1] := LBaseDir + '..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[2] := LBaseDir + '..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[3] := LBaseDir + '..\..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      if AddFontResourceEx(PChar(LCandidates[I]), FLUI_FR_PRIVATE, nil) > 0 then
      begin
        FLoadedFontPath := LCandidates[I];
        Font.Name := 'Google Sans';
        lbTitleSettings.Font.Name := 'Google Sans';
      end;
      Break;
    end;
  end;
end;

procedure TFormDemo.UnregisterGoogleSansFont;
begin
  if FLoadedFontPath <> '' then
  begin
    RemoveFontResourceEx(PChar(FLoadedFontPath), FLUI_FR_PRIVATE, nil);
    FLoadedFontPath := '';
  end;
end;

procedure TFormDemo.LoadFluiLogo;
var
  LStream: TResourceStream;
  LPng: TPngImage;
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  if FindResource(HInstance, 'FLUI_LOGO', RT_RCDATA) <> 0 then
  begin
    LStream := TResourceStream.Create(HInstance, 'FLUI_LOGO', RT_RCDATA);
    try
      LPng := TPngImage.Create;
      try
        LPng.LoadFromStream(LStream);
        imgFlui.Picture.Assign(LPng);
        Exit;
      finally
        LPng.Free;
      end;
    finally
      LStream.Free;
    end;
  end;

  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'assets\FLUI-logo.png';
  LCandidates[1] := LBaseDir + '..\assets\FLUI-logo.png';
  LCandidates[2] := LBaseDir + '..\..\assets\FLUI-logo.png';
  LCandidates[3] := LBaseDir + '..\..\..\assets\FLUI-logo.png';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      imgFlui.Picture.LoadFromFile(LCandidates[I]);
      Exit;
    end;
  end;
end;

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  RegisterGoogleSansFont;
  LoadFluiLogo;

  FBeamDurationMs := 2400;
  FCurrentTab := 0;

  FMotion := TFluiMotion.Create(Self);
  FMotion.Preset := fmpFluent;
  FMotion.BorderBeamColorStart := FLUI_CYAN;
  FMotion.BorderBeamColorEnd := FLUI_VIOLET;

  FUpdatingUI := True;
  try
    BuildHeroCards;
    BuildPlaygroundCards;
    BuildRacePanel;
    SyncControlsFromMotion;
  finally
    FUpdatingUI := False;
  end;

  FBeamTimer := TTimer.Create(Self);
  FBeamTimer.Interval := 16;
  FBeamTimer.OnTimer := BeamTimerTick;
  FBeamTimer.Enabled := True;
end;

procedure TFormDemo.FormShow(Sender: TObject);
begin
  if not FInitialShown then
  begin
    FInitialShown := True;
    FMotion.ApplyMotionConfig(Self);
  end;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  if Assigned(FBeamTimer) then
    FBeamTimer.Enabled := False;
  TFluiMotionEngine.Instance.StopAll;
  UnregisterGoogleSansFont;
end;

procedure TFormDemo.BuildHeroCards;
begin
  // Cartão 1: Always-On Neon BorderBeam (Dual Beam)
  FHeroNeonCard := TFluiMotionCard.Create(Self);
  FHeroNeonCard.Parent := pnlHeroCard;
  FHeroNeonCard.SetBounds(16, 56, 260, 126);
  FHeroNeonCard.Color := FLUI_ZINC_950;
  FHeroNeonCard.CardFill := FLUI_ZINC_900;
  FHeroNeonCard.CardBorder := FLUI_ZINC_800;
  FHeroNeonCard.Title := 'Neon BorderBeam';
  FHeroNeonCard.Subtitle := 'Feixe luminoso contínuo em GDI+ puro com duplo halo e foco suave.';
  FHeroNeonCard.BadgeText := '60 FPS';
  FHeroNeonCard.AccentColor := FLUI_CYAN;
  FHeroNeonCard.BeamStart := FLUI_CYAN;
  FHeroNeonCard.BeamEnd := FLUI_VIOLET;
  FHeroNeonCard.BeamWidth := 2.8;
  FHeroNeonCard.BeamLength := 0.30;
  FHeroNeonCard.BeamPhase := 0.22;
  FHeroNeonCard.AlwaysBeam := True;
  FHeroNeonCard.DualBeam := True;
  FHeroNeonCard.EnableSpotlight := True;
  FHeroNeonCard.HoverEffect := heSpotlight;
  FHeroNeonCard.ClickEffect := ceRipple;
  FHeroNeonCard.OnAction := HandleHeroCardAction;

  // Cartão 2: Emerald BorderBeam + Cursor Spotlight
  FHeroSpotCard := TFluiMotionCard.Create(Self);
  FHeroSpotCard.Parent := pnlHeroCard;
  FHeroSpotCard.SetBounds(288, 56, 260, 126);
  FHeroSpotCard.Color := FLUI_ZINC_950;
  FHeroSpotCard.CardFill := FLUI_ZINC_900;
  FHeroSpotCard.CardBorder := FLUI_ZINC_800;
  FHeroSpotCard.Title := 'Spotlight + Beam';
  FHeroSpotCard.Subtitle := 'Holofote radial seguindo o cursor e feixe dinâmico Esmeralda -> Azul.';
  FHeroSpotCard.BadgeText := 'HOVER';
  FHeroSpotCard.AccentColor := FLUI_EMERALD;
  FHeroSpotCard.BeamStart := FLUI_EMERALD;
  FHeroSpotCard.BeamEnd := FLUI_BLUE_500;
  FHeroSpotCard.BeamWidth := 2.6;
  FHeroSpotCard.BeamLength := 0.32;
  FHeroSpotCard.BeamPhase := 0.68;
  FHeroSpotCard.AlwaysBeam := True;
  FHeroSpotCard.DualBeam := False;
  FHeroSpotCard.EnableSpotlight := True;
  FHeroSpotCard.HoverEffect := heBorderBeam;
  FHeroSpotCard.ClickEffect := ceBorderBeamBurst;
  FHeroSpotCard.OnAction := HandleHeroCardAction;

  // Botão 1: Click Ripple + Shimmer
  FHeroBtnRipple := TFluiMotionCard.Create(Self);
  FHeroBtnRipple.Parent := pnlHeroCard;
  FHeroBtnRipple.SetBounds(16, 190, 260, 48);
  FHeroBtnRipple.Color := FLUI_ZINC_950;
  FHeroBtnRipple.CardFill := FLUI_BLUE_600;
  FHeroBtnRipple.CardBorder := FLUI_BLUE_500;
  FHeroBtnRipple.TextColor := FLUI_WHITE;
  FHeroBtnRipple.AccentColor := FLUI_WHITE;
  FHeroBtnRipple.Title := 'Clique: Ripple + Shimmer';
  FHeroBtnRipple.CornerRadius := 10.0;
  FHeroBtnRipple.AlwaysBeam := False;
  FHeroBtnRipple.HoverEffect := heShimmer;
  FHeroBtnRipple.ClickEffect := ceBorderBeamBurst;
  FHeroBtnRipple.OnAction := HandleHeroCardAction;

  // Botão 2: Amber->Rose BorderBeam Button
  FHeroBtnBurst := TFluiMotionCard.Create(Self);
  FHeroBtnBurst.Parent := pnlHeroCard;
  FHeroBtnBurst.SetBounds(288, 190, 260, 48);
  FHeroBtnBurst.Color := FLUI_ZINC_950;
  FHeroBtnBurst.CardFill := FLUI_ZINC_900;
  FHeroBtnBurst.CardBorder := FLUI_ZINC_700;
  FHeroBtnBurst.TextColor := FLUI_ZINC_50;
  FHeroBtnBurst.AccentColor := FLUI_AMBER;
  FHeroBtnBurst.BeamStart := FLUI_AMBER;
  FHeroBtnBurst.BeamEnd := FLUI_ROSE;
  FHeroBtnBurst.BeamWidth := 2.4;
  FHeroBtnBurst.BeamLength := 0.34;
  FHeroBtnBurst.BeamPhase := 0.42;
  FHeroBtnBurst.AlwaysBeam := True;
  FHeroBtnBurst.Title := 'Botão com BorderBeam Burst';
  FHeroBtnBurst.CornerRadius := 10.0;
  FHeroBtnBurst.HoverEffect := heSpotlight;
  FHeroBtnBurst.ClickEffect := ceBorderBeamBurst;
  FHeroBtnBurst.OnAction := HandleHeroCardAction;
end;

procedure TFormDemo.BuildPlaygroundCards;
var
  I: Integer;
  LTitles: array[0..3] of string;
  LColors: array[0..3] of TColor;
  LTabCaptions: array[0..2] of string;
begin
  LTitles[0] := 'Shake (Erro)';     LColors[0] := FLUI_ROSE;
  LTitles[1] := 'Pulse (Ênfase)';   LColors[1] := FLUI_VIOLET;
  LTitles[2] := 'Bounce (Quique)';  LColors[2] := FLUI_EMERALD;
  LTitles[3] := 'Hover Lift';       LColors[3] := FLUI_BLUE_600;

  for I := 0 to 3 do
  begin
    FPlayCards[I] := TFluiMotionCard.Create(Self);
    FPlayCards[I].Parent := pnlPlaygroundCard;
    FPlayCards[I].SetBounds(18 + I * 134, 42, 126, 56);
    FPlayCards[I].Color := clWhite;
    FPlayCards[I].CardFill := FLUI_ZINC_50;
    FPlayCards[I].CardBorder := FLUI_ZINC_200;
    FPlayCards[I].TextColor := FLUI_ZINC_900;
    FPlayCards[I].AccentColor := LColors[I];
    FPlayCards[I].Title := LTitles[I];
    FPlayCards[I].CornerRadius := 10.0;
    FPlayCards[I].EnableSpotlight := True;
    FPlayCards[I].Tag := I;
    case I of
      0: begin FPlayCards[I].HoverEffect := heSpotlight; FPlayCards[I].ClickEffect := ceShake; end;
      1: begin FPlayCards[I].HoverEffect := heSpotlight; FPlayCards[I].ClickEffect := cePulse; end;
      2: begin FPlayCards[I].HoverEffect := heSpotlight; FPlayCards[I].ClickEffect := cePressBounce; end;
      3: begin FPlayCards[I].HoverEffect := heLift;      FPlayCards[I].ClickEffect := ceRipple; end;
    end;
    FPlayCards[I].OnAction := HandlePlayCardAction;
  end;

  // Switcher de Transição de Abas (AnimateTabTransition)
  LTabCaptions[0] := 'Aba 1 • Visão Geral';
  LTabCaptions[1] := 'Aba 2 • Física Spring';
  LTabCaptions[2] := 'Aba 3 • Zero Leaks';

  for I := 0 to 2 do
  begin
    FTabButtons[I] := TButton.Create(Self);
    FTabButtons[I].Parent := pnlPlaygroundCard;
    FTabButtons[I].SetBounds(18 + I * 178, 108, 170, 26);
    FTabButtons[I].Caption := LTabCaptions[I];
    FTabButtons[I].Tag := I;
    FTabButtons[I].OnClick := HandleTabButtonClick;
  end;

  FTabStage := TPanel.Create(Self);
  FTabStage.Parent := pnlPlaygroundCard;
  FTabStage.SetBounds(18, 138, 528, 60);
  FTabStage.BevelOuter := bvNone;
  FTabStage.Color := clWhite;
  FTabStage.ParentBackground := False;
  FTabStage.DoubleBuffered := True;

  FTabContentCard := TFluiMotionCard.Create(Self);
  FTabContentCard.Parent := FTabStage;
  FTabContentCard.SetBounds(0, 0, 528, 58);
  FTabContentCard.Color := clWhite;
  FTabContentCard.CardFill := FLUI_ZINC_50;
  FTabContentCard.CardBorder := FLUI_ZINC_200;
  FTabContentCard.TextColor := FLUI_ZINC_900;
  FTabContentCard.SubTextColor := FLUI_ZINC_500;
  FTabContentCard.AccentColor := FLUI_BLUE_600;
  FTabContentCard.Title := 'Aba 1 • API Fluente Control.FluiMotion';
  FTabContentCard.Subtitle := 'Alterne as abas acima para ver AnimateTabTransition com deslize suave 60fps.';
  FTabContentCard.CornerRadius := 10.0;
  FTabContentCard.EnableSpotlight := False;
  FTabContentCard.HoverEffect := heNone;
  FTabContentCard.ClickEffect := ceRipple;
end;

procedure TFormDemo.BuildRacePanel;
begin
  FRacePanel := TFluiCurveRacePanel.Create(Self);
  FRacePanel.Parent := pnlRaceCard;
  FRacePanel.SetBounds(18, 38, 528, 206);
  FRacePanel.Color := clWhite;
end;

procedure TFormDemo.SyncControlsFromMotion;
begin
  cbbPreset.ItemIndex := Ord(FMotion.Preset);
  chkReducedMotion.Checked := FMotion.ReducedMotion;
  tbarBeamSpeed.Position := FBeamDurationMs;
  tbarBeamWidth.Position := Round(FHeroNeonCard.BeamWidth);
  tbarBeamLength.Position := Round(FHeroNeonCard.BeamLength * 100.0);
  lbBeamSpeed.Caption := Format('Duração BorderBeam: %d ms', [FBeamDurationMs]);
  lbBeamWidth.Caption := Format('Largura do Feixe: %.1f px', [FHeroNeonCard.BeamWidth]);
  lbBeamLength.Caption := Format('Comprimento: %d%%', [Round(FHeroNeonCard.BeamLength * 100.0)]);
  cbBeamStart.Selected := FHeroNeonCard.BeamStart;
  cbBeamEnd.Selected := FHeroNeonCard.BeamEnd;
  cbbHoverEffect.ItemIndex := Ord(heSpotlight);
  cbbClickEffect.ItemIndex := Ord(ceRipple);
  cbbCurve.ItemIndex := 0;
end;

procedure TFormDemo.BeamTimerTick(Sender: TObject);
var
  LDelta: Single;
begin
  if FMotion.ReducedMotion or (not FMotion.Enabled) then
    Exit;

  LDelta := (16.0 / Max(400, FBeamDurationMs)) * FMotion.SpeedMultiplier;
  if Assigned(FHeroNeonCard) then
    FHeroNeonCard.AdvanceBeam(LDelta);
  if Assigned(FHeroSpotCard) then
    FHeroSpotCard.AdvanceBeam(LDelta * 0.85);
  if Assigned(FHeroBtnBurst) then
    FHeroBtnBurst.AdvanceBeam(LDelta * 1.15);
end;

procedure TFormDemo.cbbPresetChange(Sender: TObject);
begin
  if FUpdatingUI then
    Exit;
  if cbbPreset.ItemIndex >= 0 then
  begin
    FMotion.Preset := TFluiMotionPreset(cbbPreset.ItemIndex);
    FUpdatingUI := True;
    try
      chkReducedMotion.Checked := FMotion.ReducedMotion;
    finally
      FUpdatingUI := False;
    end;
    lbEventStatus.Caption := Format('Preset alterado: %s (Speed %.2fx)',
      [cbbPreset.Text, FMotion.SpeedMultiplier]);
  end;
end;

procedure TFormDemo.LiveConfigChange(Sender: TObject);
begin
  if FUpdatingUI then
    Exit;

  FMotion.ReducedMotion := chkReducedMotion.Checked;
  FBeamDurationMs := tbarBeamSpeed.Position;
  lbBeamSpeed.Caption := Format('Duração BorderBeam: %d ms', [FBeamDurationMs]);
  lbBeamWidth.Caption := Format('Largura do Feixe: %d.0 px', [tbarBeamWidth.Position]);
  lbBeamLength.Caption := Format('Comprimento: %d%%', [tbarBeamLength.Position]);

  FHeroNeonCard.BeamWidth := tbarBeamWidth.Position;
  FHeroNeonCard.BeamLength := tbarBeamLength.Position / 100.0;
  FHeroSpotCard.BeamWidth := tbarBeamWidth.Position;
  FHeroSpotCard.BeamLength := tbarBeamLength.Position / 100.0;
  FHeroBtnBurst.BeamWidth := Max(1.5, tbarBeamWidth.Position - 0.4);
  FHeroBtnBurst.BeamLength := tbarBeamLength.Position / 100.0;

  if cbbHoverEffect.ItemIndex >= 0 then
    FHeroNeonCard.HoverEffect := TFluiHoverEffect(cbbHoverEffect.ItemIndex);
  if cbbClickEffect.ItemIndex >= 0 then
    FHeroNeonCard.ClickEffect := TFluiClickEffect(cbbClickEffect.ItemIndex);

  FHeroNeonCard.Invalidate;
  FHeroSpotCard.Invalidate;
  FHeroBtnBurst.Invalidate;
end;

procedure TFormDemo.ColorConfigChange(Sender: TObject);
begin
  if FUpdatingUI then
    Exit;

  FMotion.BorderBeamColorStart := cbBeamStart.Selected;
  FMotion.BorderBeamColorEnd := cbBeamEnd.Selected;
  FHeroNeonCard.BeamStart := cbBeamStart.Selected;
  FHeroNeonCard.BeamEnd := cbBeamEnd.Selected;
  FHeroNeonCard.Invalidate;
end;

procedure TFormDemo.btnBeamBurstClick(Sender: TObject);
begin
  FHeroNeonCard.TriggerShimmer;
  FHeroSpotCard.TriggerShimmer;
  FHeroBtnRipple.TriggerShimmer;
  FHeroBtnRipple.TriggerRippleAt(FHeroBtnRipple.Width * 0.5, FHeroBtnRipple.Height * 0.5);
  lbEventStatus.Caption := 'Burst + Shimmer disparados em paralelo via TFluiMotionEngine!';
end;

procedure TFormDemo.btnShakeClick(Sender: TObject);
begin
  FMotion.TriggerShake(FPlayCards[0], 9);
  lbEventStatus.Caption := 'TriggerShake executado (sem drift de coordenadas)!';
end;

procedure TFormDemo.btnPulseClick(Sender: TObject);
begin
  FMotion.TriggerPulse(FPlayCards[1], 6);
  lbEventStatus.Caption := 'TriggerPulse executado via Control.FluiPulse!';
end;

procedure TFormDemo.btnBounceClick(Sender: TObject);
begin
  FMotion.TriggerBounce(FPlayCards[2], 14);
  lbEventStatus.Caption := 'TriggerBounce executado via Control.FluiBounce!';
end;

procedure TFormDemo.btnSlideInClick(Sender: TObject);
begin
  FMotion.TriggerSlideIn(FTabContentCard, tdFromLeft, 48);
  lbEventStatus.Caption := 'TriggerSlideIn executado no painel de conteúdo!';
end;

procedure TFormDemo.btnStartRaceClick(Sender: TObject);
begin
  FRacePanel.StartRace;
  lbEventStatus.Caption := 'Corrida iniciada: 3 molas analíticas vs 2 curvas Easing em 60fps!';
end;

procedure TFormDemo.btnStopAllClick(Sender: TObject);
begin
  FMotion.StopAll;
  lbEventStatus.Caption := 'StopAll: todas as animações da engine interrompidas.';
end;

procedure TFormDemo.HandleHeroCardAction(Sender: TObject);
begin
  if Sender is TFluiMotionCard then
    lbEventStatus.Caption := Format('Interação GDI+ em "%s" concluída!', [TFluiMotionCard(Sender).Title]);
end;

procedure TFormDemo.HandlePlayCardAction(Sender: TObject);
begin
  if Sender is TFluiMotionCard then
    lbEventStatus.Caption := Format('Micro-interação disparada: %s', [TFluiMotionCard(Sender).Title]);
end;

procedure TFormDemo.HandleTabButtonClick(Sender: TObject);
var
  LNextTab: Integer;
  LForward: Boolean;
begin
  if not (Sender is TButton) then
    Exit;

  LNextTab := TButton(Sender).Tag;
  LForward := LNextTab >= FCurrentTab;
  FCurrentTab := LNextTab;

  case FCurrentTab of
    0:
      begin
        FTabContentCard.Title := 'Aba 1 • API Fluente Control.FluiMotion';
        FTabContentCard.Subtitle := 'Encadeie .Translate().WithSpring().&Then.Pulse().Start sem vazamentos.';
        FTabContentCard.AccentColor := FLUI_BLUE_600;
      end;
    1:
      begin
        FTabContentCard.Title := 'Aba 2 • Física Analítica de Mola (TFluiSpring)';
        FTabContentCard.Subtitle := 'Equação fechada do oscilador harmônico: Snappy, Bouncy, Smooth, Gentle e Stiff.';
        FTabContentCard.AccentColor := FLUI_VIOLET;
      end;
    2:
      begin
        FTabContentCard.Title := 'Aba 3 • Observer FreeNotification + Zero Leaks';
        FTabContentCard.Subtitle := 'Um único TTimer 16ms compartilhado cancela tracks automaticamente ao destruir controles.';
        FTabContentCard.AccentColor := FLUI_EMERALD;
      end;
  end;

  FTabContentCard.Invalidate;
  FMotion.AnimateTabTransition(FTabContentCard, LForward, 54);
  lbEventStatus.Caption := Format('AnimateTabTransition -> Aba %d (%s)',
    [FCurrentTab + 1, BoolToStr(LForward, True)]);
end;

end.
