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
  TMotionCardState = record
    Title: string;
    Subtitle: string;
    BadgeText: string;
    OuterColor: TColor;
    CardFill: TColor;
    CardBorder: TColor;
    TextColor: TColor;
    SubTextColor: TColor;
    AccentColor: TColor;
    BeamStart: TColor;
    BeamEnd: TColor;
    BeamWidth: Single;
    BeamLength: Single;
    BeamPhase: Single;
    AlwaysBeam: Boolean;
    DualBeam: Boolean;
    EnableSpotlight: Boolean;
    ShimmerProgress: Single;
    RippleProgress: Single;
    RippleX: Single;
    RippleY: Single;
    MouseX: Single;
    MouseY: Single;
    Hovered: Boolean;
    CornerRadius: Single;
    HoverEffect: TFluiHoverEffect;
    ClickEffect: TFluiClickEffect;
  end;

  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    pnlPreviewContainer: TPanel;
    pnlHeroCard: TPanel;
    lbHeroTitle: TLabel;
    lbHeroHint: TLabel;
    pnlHeroNeon: TPanel;
    pbHeroNeon: TPaintBox;
    pnlHeroSpot: TPanel;
    pbHeroSpot: TPaintBox;
    pnlHeroBtnRipple: TPanel;
    pbHeroBtnRipple: TPaintBox;
    pnlHeroBtnBurst: TPanel;
    pbHeroBtnBurst: TPaintBox;
    pnlPlaygroundCard: TPanel;
    lbPlaygroundTitle: TLabel;
    lbEventStatus: TLabel;
    pnlPlayShake: TPanel;
    pbPlayShake: TPaintBox;
    pnlPlayPulse: TPanel;
    pbPlayPulse: TPaintBox;
    pnlPlayBounce: TPanel;
    pbPlayBounce: TPaintBox;
    pnlPlayLift: TPanel;
    pbPlayLift: TPaintBox;
    btnTab1: TButton;
    btnTab2: TButton;
    btnTab3: TButton;
    pnlTabStage: TPanel;
    pnlTabContent: TPanel;
    pbTabContent: TPaintBox;
    pnlRaceCard: TPanel;
    lbRaceTitle: TLabel;
    pbCurveRace: TPaintBox;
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
    FluiMotion1: TFluiMotion;
    tmrBeam: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tmrBeamTimer(Sender: TObject);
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
    procedure HandleTabButtonClick(Sender: TObject);
    procedure CardPaintBoxPaint(Sender: TObject);
    procedure CardPaintBoxMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure CardPaintBoxMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CardPaintBoxMouseEnter(Sender: TObject);
    procedure CardPaintBoxMouseLeave(Sender: TObject);
    procedure pbCurveRacePaint(Sender: TObject);
    procedure pbCurveRaceMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    FLoadedFontPath: string;
    FUpdatingUI: Boolean;
    FInitialShown: Boolean;
    FCurrentTab: Integer;
    FBeamDurationMs: Integer;
    FCards: array[0..8] of TMotionCardState;
    FRaceValues: array[0..4] of Single;
    FRaceColors: array[0..4] of TColor;
    FRaceNames: array[0..4] of string;
    procedure RegisterGoogleSansFont;
    procedure UnregisterGoogleSansFont;
    procedure LoadFluiLogo;
    procedure InitCardStates;
    procedure InitRaceState;
    procedure SyncControlsFromMotion;
    function GetCardPanel(AIndex: Integer): TPanel;
    function GetCardPaintBox(AIndex: Integer): TPaintBox;
    procedure InvalidateCard(AIndex: Integer);
    procedure TriggerCardRipple(AIndex: Integer; AX, AY: Single);
    procedure TriggerCardShimmer(AIndex: Integer);
    procedure StartCurveRace;
    function CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
    procedure DrawTextGP(AGraphics: TGPGraphics; const AText: string;
      ASize: Single; AStyle: Integer; const ARect: TGPRectF;
      AHAlign, AVAlign: TStringAlignment; AColor: TColor;
      AWrap: Boolean = False);
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  FLUI_FR_PRIVATE = $10;

  CARD_HERO_NEON   = 0;
  CARD_HERO_SPOT   = 1;
  CARD_HERO_RIPPLE = 2;
  CARD_HERO_BURST  = 3;
  CARD_PLAY_SHAKE  = 4;
  CARD_PLAY_PULSE  = 5;
  CARD_PLAY_BOUNCE = 6;
  CARD_PLAY_LIFT   = 7;
  CARD_TAB_CONTENT = 8;

{ TFormDemo }

function TFormDemo.CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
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

procedure TFormDemo.DrawTextGP(AGraphics: TGPGraphics; const AText: string;
  ASize: Single; AStyle: Integer; const ARect: TGPRectF;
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

function TFormDemo.GetCardPanel(AIndex: Integer): TPanel;
begin
  case AIndex of
    CARD_HERO_NEON:   Result := pnlHeroNeon;
    CARD_HERO_SPOT:   Result := pnlHeroSpot;
    CARD_HERO_RIPPLE: Result := pnlHeroBtnRipple;
    CARD_HERO_BURST:  Result := pnlHeroBtnBurst;
    CARD_PLAY_SHAKE:  Result := pnlPlayShake;
    CARD_PLAY_PULSE:  Result := pnlPlayPulse;
    CARD_PLAY_BOUNCE: Result := pnlPlayBounce;
    CARD_PLAY_LIFT:   Result := pnlPlayLift;
    CARD_TAB_CONTENT: Result := pnlTabContent;
  else
    Result := nil;
  end;
end;

function TFormDemo.GetCardPaintBox(AIndex: Integer): TPaintBox;
begin
  case AIndex of
    CARD_HERO_NEON:   Result := pbHeroNeon;
    CARD_HERO_SPOT:   Result := pbHeroSpot;
    CARD_HERO_RIPPLE: Result := pbHeroBtnRipple;
    CARD_HERO_BURST:  Result := pbHeroBtnBurst;
    CARD_PLAY_SHAKE:  Result := pbPlayShake;
    CARD_PLAY_PULSE:  Result := pbPlayPulse;
    CARD_PLAY_BOUNCE: Result := pbPlayBounce;
    CARD_PLAY_LIFT:   Result := pbPlayLift;
    CARD_TAB_CONTENT: Result := pbTabContent;
  else
    Result := nil;
  end;
end;

procedure TFormDemo.InvalidateCard(AIndex: Integer);
var
  LPB: TPaintBox;
begin
  LPB := GetCardPaintBox(AIndex);
  if Assigned(LPB) then
    LPB.Invalidate;
end;

procedure TFormDemo.InitCardStates;
var
  I: Integer;
begin
  for I := Low(FCards) to High(FCards) do
  begin
    FCards[I].Title := '';
    FCards[I].Subtitle := '';
    FCards[I].BadgeText := '';
    FCards[I].OuterColor := clWhite;
    FCards[I].CardFill := FLUI_ZINC_50;
    FCards[I].CardBorder := FLUI_ZINC_200;
    FCards[I].TextColor := FLUI_ZINC_900;
    FCards[I].SubTextColor := FLUI_ZINC_500;
    FCards[I].AccentColor := FLUI_BLUE_600;
    FCards[I].BeamStart := FLUI_CYAN;
    FCards[I].BeamEnd := FLUI_VIOLET;
    FCards[I].BeamWidth := 2.8;
    FCards[I].BeamLength := 0.30;
    FCards[I].BeamPhase := 0.18;
    FCards[I].AlwaysBeam := False;
    FCards[I].DualBeam := False;
    FCards[I].EnableSpotlight := True;
    FCards[I].ShimmerProgress := -1.0;
    FCards[I].RippleProgress := -1.0;
    FCards[I].RippleX := 0.0;
    FCards[I].RippleY := 0.0;
    FCards[I].MouseX := 0.0;
    FCards[I].MouseY := 0.0;
    FCards[I].Hovered := False;
    FCards[I].CornerRadius := 10.0;
    FCards[I].HoverEffect := heSpotlight;
    FCards[I].ClickEffect := ceRipple;
  end;

  // Cartão 0: Neon BorderBeam (Dual Beam)
  with FCards[CARD_HERO_NEON] do
  begin
    OuterColor := FLUI_ZINC_950;
    CardFill := FLUI_ZINC_900;
    CardBorder := FLUI_ZINC_800;
    TextColor := FLUI_ZINC_50;
    SubTextColor := FLUI_ZINC_400;
    Title := 'Neon BorderBeam';
    Subtitle := 'Feixe luminoso contínuo em GDI+ puro com duplo halo e foco suave.';
    BadgeText := '60 FPS';
    AccentColor := FLUI_CYAN;
    BeamStart := FLUI_CYAN;
    BeamEnd := FLUI_VIOLET;
    BeamWidth := 2.8;
    BeamLength := 0.30;
    BeamPhase := 0.22;
    AlwaysBeam := True;
    DualBeam := True;
    CornerRadius := 12.0;
    HoverEffect := heSpotlight;
    ClickEffect := ceRipple;
  end;

  // Cartão 1: Spotlight + Beam
  with FCards[CARD_HERO_SPOT] do
  begin
    OuterColor := FLUI_ZINC_950;
    CardFill := FLUI_ZINC_900;
    CardBorder := FLUI_ZINC_800;
    TextColor := FLUI_ZINC_50;
    SubTextColor := FLUI_ZINC_400;
    Title := 'Spotlight + Beam';
    Subtitle := 'Holofote radial seguindo o cursor e feixe dinâmico Esmeralda -> Azul.';
    BadgeText := 'HOVER';
    AccentColor := FLUI_EMERALD;
    BeamStart := FLUI_EMERALD;
    BeamEnd := FLUI_BLUE_500;
    BeamWidth := 2.6;
    BeamLength := 0.32;
    BeamPhase := 0.68;
    AlwaysBeam := True;
    CornerRadius := 12.0;
    HoverEffect := heBorderBeam;
    ClickEffect := ceBorderBeamBurst;
  end;

  // Cartão 2: Botão Ripple + Shimmer
  with FCards[CARD_HERO_RIPPLE] do
  begin
    OuterColor := FLUI_ZINC_950;
    CardFill := FLUI_BLUE_600;
    CardBorder := FLUI_BLUE_500;
    TextColor := FLUI_WHITE;
    AccentColor := FLUI_WHITE;
    Title := 'Clique: Ripple + Shimmer';
    HoverEffect := heShimmer;
    ClickEffect := ceBorderBeamBurst;
  end;

  // Cartão 3: Botão BorderBeam Burst
  with FCards[CARD_HERO_BURST] do
  begin
    OuterColor := FLUI_ZINC_950;
    CardFill := FLUI_ZINC_900;
    CardBorder := FLUI_ZINC_700;
    TextColor := FLUI_ZINC_50;
    AccentColor := FLUI_AMBER;
    BeamStart := FLUI_AMBER;
    BeamEnd := FLUI_ROSE;
    BeamWidth := 2.4;
    BeamLength := 0.34;
    BeamPhase := 0.42;
    AlwaysBeam := True;
    Title := 'Botão com BorderBeam Burst';
    HoverEffect := heSpotlight;
    ClickEffect := ceBorderBeamBurst;
  end;

  // Playground 4..7
  FCards[CARD_PLAY_SHAKE].Title := 'Shake (Erro)';
  FCards[CARD_PLAY_SHAKE].AccentColor := FLUI_ROSE;
  FCards[CARD_PLAY_SHAKE].ClickEffect := ceShake;

  FCards[CARD_PLAY_PULSE].Title := 'Pulse (Ênfase)';
  FCards[CARD_PLAY_PULSE].AccentColor := FLUI_VIOLET;
  FCards[CARD_PLAY_PULSE].ClickEffect := cePulse;

  FCards[CARD_PLAY_BOUNCE].Title := 'Bounce (Quique)';
  FCards[CARD_PLAY_BOUNCE].AccentColor := FLUI_EMERALD;
  FCards[CARD_PLAY_BOUNCE].ClickEffect := cePressBounce;

  FCards[CARD_PLAY_LIFT].Title := 'Hover Lift';
  FCards[CARD_PLAY_LIFT].AccentColor := FLUI_BLUE_600;
  FCards[CARD_PLAY_LIFT].HoverEffect := heLift;
  FCards[CARD_PLAY_LIFT].ClickEffect := ceRipple;

  // Conteúdo da Aba (8)
  with FCards[CARD_TAB_CONTENT] do
  begin
    Title := 'Aba 1 • API Fluente Control.FluiMotion';
    Subtitle := 'Alterne as abas acima para ver AnimateTabTransition com deslize suave 60fps.';
    AccentColor := FLUI_BLUE_600;
    EnableSpotlight := False;
    HoverEffect := heNone;
    ClickEffect := ceRipple;
  end;
end;

procedure TFormDemo.InitRaceState;
begin
  FRaceNames[0] := 'Spring.Snappy';   FRaceColors[0] := FLUI_BLUE_600;
  FRaceNames[1] := 'Spring.Bouncy';   FRaceColors[1] := FLUI_VIOLET;
  FRaceNames[2] := 'Spring.Smooth';   FRaceColors[2] := FLUI_EMERALD;
  FRaceNames[3] := 'Ease.OutCubic';   FRaceColors[3] := FLUI_AMBER;
  FRaceNames[4] := 'Ease.OutElastic'; FRaceColors[4] := FLUI_ROSE;

  FRaceValues[0] := 0.88;
  FRaceValues[1] := 1.07; // Overshoot característico da mola Bouncy
  FRaceValues[2] := 0.72;
  FRaceValues[3] := 0.81;
  FRaceValues[4] := 0.96;
end;

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  RegisterGoogleSansFont;
  LoadFluiLogo;

  FBeamDurationMs := 2400;
  FCurrentTab := 0;

  InitCardStates;
  InitRaceState;

  FUpdatingUI := True;
  try
    SyncControlsFromMotion;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.FormShow(Sender: TObject);
begin
  if not FInitialShown then
  begin
    FInitialShown := True;
    FluiMotion1.ApplyMotionConfig(Self);
  end;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  tmrBeam.Enabled := False;
  TFluiMotionEngine.Instance.StopAll;
  UnregisterGoogleSansFont;
end;

procedure TFormDemo.SyncControlsFromMotion;
begin
  cbbPreset.ItemIndex := Ord(FluiMotion1.Preset);
  chkReducedMotion.Checked := FluiMotion1.ReducedMotion;
  tbarBeamSpeed.Position := FBeamDurationMs;
  tbarBeamWidth.Position := Round(FCards[CARD_HERO_NEON].BeamWidth);
  tbarBeamLength.Position := Round(FCards[CARD_HERO_NEON].BeamLength * 100.0);
  lbBeamSpeed.Caption := Format('Duração BorderBeam: %d ms', [FBeamDurationMs]);
  lbBeamWidth.Caption := Format('Largura do Feixe: %.1f px', [FCards[CARD_HERO_NEON].BeamWidth]);
  lbBeamLength.Caption := Format('Comprimento: %d%%', [Round(FCards[CARD_HERO_NEON].BeamLength * 100.0)]);
  cbBeamStart.Selected := FCards[CARD_HERO_NEON].BeamStart;
  cbBeamEnd.Selected := FCards[CARD_HERO_NEON].BeamEnd;
  cbbHoverEffect.ItemIndex := Ord(heSpotlight);
  cbbClickEffect.ItemIndex := Ord(ceRipple);
  cbbCurve.ItemIndex := 0;
end;

procedure TFormDemo.TriggerCardRipple(AIndex: Integer; AX, AY: Single);
var
  LPanel: TPanel;
begin
  LPanel := GetCardPanel(AIndex);
  if LPanel = nil then
    Exit;

  FCards[AIndex].RippleX := AX;
  FCards[AIndex].RippleY := AY;
  LPanel.FluiMotion.Custom(480,
    procedure(P: Single)
    begin
      if P >= 1.0 then
        FCards[AIndex].RippleProgress := -1.0
      else
        FCards[AIndex].RippleProgress := P;
      InvalidateCard(AIndex);
    end).WithEase(feLinear).Start;
end;

procedure TFormDemo.TriggerCardShimmer(AIndex: Integer);
var
  LPanel: TPanel;
begin
  LPanel := GetCardPanel(AIndex);
  if LPanel = nil then
    Exit;

  LPanel.FluiMotion.Custom(760,
    procedure(P: Single)
    begin
      if P >= 1.0 then
        FCards[AIndex].ShimmerProgress := -1.0
      else
        FCards[AIndex].ShimmerProgress := P;
      InvalidateCard(AIndex);
    end).WithEase(feInOutSine).Start;
end;

procedure TFormDemo.StartCurveRace;
begin
  TFluiMotionEngine.Instance.StopTarget(pnlRaceCard);
  FRaceValues[0] := 0.0;
  FRaceValues[1] := 0.0;
  FRaceValues[2] := 0.0;
  FRaceValues[3] := 0.0;
  FRaceValues[4] := 0.0;

  pnlRaceCard.FluiMotion
    .Custom(900,  procedure(P: Single) begin FRaceValues[0] := P; pbCurveRace.Invalidate; end).WithSpring(TFluiSpring.Snappy)
    .Custom(1100, procedure(P: Single) begin FRaceValues[1] := P; pbCurveRace.Invalidate; end).WithSpring(TFluiSpring.Bouncy)
    .Custom(1000, procedure(P: Single) begin FRaceValues[2] := P; pbCurveRace.Invalidate; end).WithSpring(TFluiSpring.Smooth)
    .Custom(950,  procedure(P: Single) begin FRaceValues[3] := P; pbCurveRace.Invalidate; end).WithEase(feOutCubic)
    .Custom(1150, procedure(P: Single) begin FRaceValues[4] := P; pbCurveRace.Invalidate; end).WithEase(feOutElastic)
    .Start;
end;

procedure TFormDemo.tmrBeamTimer(Sender: TObject);
var
  LDelta: Single;
  I: Integer;
  LFactor: Single;
begin
  if FluiMotion1.ReducedMotion or (not FluiMotion1.Enabled) then
    Exit;

  LDelta := (16.0 / Max(400, FBeamDurationMs)) * FluiMotion1.SpeedMultiplier;
  for I := CARD_HERO_NEON to CARD_HERO_BURST do
  begin
    if FCards[I].AlwaysBeam or (FCards[I].Hovered and (FCards[I].HoverEffect = heBorderBeam)) then
    begin
      case I of
        CARD_HERO_SPOT:  LFactor := 0.85;
        CARD_HERO_BURST: LFactor := 1.15;
      else
        LFactor := 1.0;
      end;
      FCards[I].BeamPhase := Frac(FCards[I].BeamPhase + LDelta * LFactor);
      if FCards[I].BeamPhase < 0.0 then
        FCards[I].BeamPhase := FCards[I].BeamPhase + 1.0;
      InvalidateCard(I);
    end;
  end;
end;

procedure TFormDemo.CardPaintBoxPaint(Sender: TObject);
var
  LPB: TPaintBox;
  LIdx: Integer;
  LBuf: TBitmap;
  LG: TGPGraphics;
  LCardRect, LBadgeRect: TGPRectF;
  LPath, LBadgePath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LMaxR: Single;
begin
  if not (Sender is TPaintBox) then
    Exit;
  LPB := TPaintBox(Sender);
  LIdx := LPB.Tag;
  if (LIdx < Low(FCards)) or (LIdx > High(FCards)) then
    Exit;
  if (LPB.Width <= 0) or (LPB.Height <= 0) then
    Exit;

  LBuf := TBitmap.Create;
  try
    LBuf.PixelFormat := pf32bit;
    LBuf.SetSize(LPB.Width, LPB.Height);
    LBuf.Canvas.Brush.Style := bsSolid;
    LBuf.Canvas.Brush.Color := FCards[LIdx].OuterColor;
    LBuf.Canvas.FillRect(Rect(0, 0, LPB.Width, LPB.Height));

    LG := TGPGraphics.Create(LBuf.Canvas.Handle);
    try
      LG.SetSmoothingMode(SmoothingModeAntiAlias);
      LG.SetPixelOffsetMode(PixelOffsetModeHighQuality);
      LG.SetTextRenderingHint(TextRenderingHintAntiAliasGridFit);

      LCardRect := MakeRect(4.0, 4.0, LPB.Width - 8.0, LPB.Height - 8.0);
      LPath := TFluiMotionGDI.CreateRoundedRectPath(LCardRect, FCards[LIdx].CornerRadius);
      try
        LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FCards[LIdx].CardFill));
        try
          LG.FillPath(LBrush, LPath);
        finally
          LBrush.Free;
        end;

        if FCards[LIdx].EnableSpotlight and FCards[LIdx].Hovered then
          TFluiMotionGDI.DrawCursorSpotlight(LG, LPath, FCards[LIdx].MouseX,
            FCards[LIdx].MouseY, Max(LPB.Width, LPB.Height) * 0.55,
            FCards[LIdx].AccentColor, 70);

        if FCards[LIdx].ShimmerProgress >= 0.0 then
          TFluiMotionGDI.DrawShimmerSweep(LG, LPath, LCardRect,
            FCards[LIdx].ShimmerProgress, clWhite, 105);

        if FCards[LIdx].RippleProgress >= 0.0 then
        begin
          LMaxR := Sqrt(Sqr(LPB.Width) + Sqr(LPB.Height)) * 0.72;
          TFluiMotionGDI.DrawClickRipple(LG, LPath, FCards[LIdx].RippleX,
            FCards[LIdx].RippleY, FCards[LIdx].RippleProgress, LMaxR,
            FCards[LIdx].AccentColor, 100);
        end;

        LPen := TGPPen.Create(FluiColorToGDIP(FCards[LIdx].CardBorder), 1.0);
        try
          LG.DrawPath(LPen, LPath);
        finally
          LPen.Free;
        end;
      finally
        LPath.Free;
      end;

      if FCards[LIdx].AlwaysBeam or
         (FCards[LIdx].Hovered and (FCards[LIdx].HoverEffect = heBorderBeam)) then
      begin
        TFluiMotionGDI.DrawBorderBeam(LG, LCardRect, FCards[LIdx].CornerRadius,
          FCards[LIdx].BeamPhase, FCards[LIdx].BeamStart, FCards[LIdx].BeamEnd,
          FCards[LIdx].BeamWidth, FCards[LIdx].BeamLength, 165);
        if FCards[LIdx].DualBeam then
          TFluiMotionGDI.DrawBorderBeam(LG, LCardRect, FCards[LIdx].CornerRadius,
            Frac(FCards[LIdx].BeamPhase + 0.5), FCards[LIdx].BeamEnd,
            FCards[LIdx].BeamStart, FCards[LIdx].BeamWidth * 0.85,
            FCards[LIdx].BeamLength * 0.85, 130);
      end;

      if FCards[LIdx].BadgeText <> '' then
      begin
        LBadgeRect := MakeRect(LCardRect.X + LCardRect.Width - 78.0,
          LCardRect.Y + 11.0, 66.0, 20.0);
        LBadgePath := TFluiMotionGDI.CreateRoundedRectPath(LBadgeRect, 10.0);
        try
          LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FCards[LIdx].AccentColor, 46));
          try LG.FillPath(LBrush, LBadgePath); finally LBrush.Free; end;
          LPen := TGPPen.Create(FluiColorToGDIP(FCards[LIdx].AccentColor, 150), 1.0);
          try LG.DrawPath(LPen, LBadgePath); finally LPen.Free; end;
        finally
          LBadgePath.Free;
        end;
        DrawTextGP(LG, FCards[LIdx].BadgeText, 7.3, FontStyleBold, LBadgeRect,
          StringAlignmentCenter, StringAlignmentCenter, FCards[LIdx].AccentColor);
      end;

      if FCards[LIdx].Subtitle <> '' then
      begin
        if LPB.Height <= 68 then
        begin
          DrawTextGP(LG, FCards[LIdx].Title, 9.2, FontStyleBold,
            MakeRect(LCardRect.X + 14.0, LCardRect.Y + 6.0, LCardRect.Width - 28.0, 20.0),
            StringAlignmentNear, StringAlignmentCenter, FCards[LIdx].TextColor, False);
          DrawTextGP(LG, FCards[LIdx].Subtitle, 7.8, FontStyleRegular,
            MakeRect(LCardRect.X + 14.0, LCardRect.Y + 26.0, LCardRect.Width - 28.0, LCardRect.Height - 30.0),
            StringAlignmentNear, StringAlignmentNear, FCards[LIdx].SubTextColor, False);
        end
        else
        begin
          DrawTextGP(LG, FCards[LIdx].Title, 10.0, FontStyleBold,
            MakeRect(LCardRect.X + 14.0, LCardRect.Y + 12.0, LCardRect.Width - 96.0, 22.0),
            StringAlignmentNear, StringAlignmentCenter, FCards[LIdx].TextColor, False);
          DrawTextGP(LG, FCards[LIdx].Subtitle, 8.2, FontStyleRegular,
            MakeRect(LCardRect.X + 14.0, LCardRect.Y + 42.0, LCardRect.Width - 28.0, LCardRect.Height - 50.0),
            StringAlignmentNear, StringAlignmentNear, FCards[LIdx].SubTextColor, True);
        end;
      end
      else
      begin
        DrawTextGP(LG, FCards[LIdx].Title, 9.2, FontStyleBold, LCardRect,
          StringAlignmentCenter, StringAlignmentCenter, FCards[LIdx].TextColor);
      end;
    finally
      LG.Free;
    end;

    LPB.Canvas.Draw(0, 0, LBuf);
  finally
    LBuf.Free;
  end;
end;

procedure TFormDemo.CardPaintBoxMouseEnter(Sender: TObject);
var
  LIdx: Integer;
  LPanel: TPanel;
begin
  if not (Sender is TPaintBox) then
    Exit;
  LIdx := TPaintBox(Sender).Tag;
  if (LIdx < Low(FCards)) or (LIdx > High(FCards)) then
    Exit;

  FCards[LIdx].Hovered := True;
  LPanel := GetCardPanel(LIdx);
  if Assigned(LPanel) then
  begin
    case FCards[LIdx].HoverEffect of
      heLift:    LPanel.FluiMotion.HoverLift(-4, 180).WithSpring(TFluiSpring.Snappy).Start;
      heShimmer: TriggerCardShimmer(LIdx);
      hePulse:   LPanel.FluiPulse(4, 300);
    end;
  end;
  InvalidateCard(LIdx);
end;

procedure TFormDemo.CardPaintBoxMouseLeave(Sender: TObject);
var
  LIdx: Integer;
  LPanel: TPanel;
begin
  if not (Sender is TPaintBox) then
    Exit;
  LIdx := TPaintBox(Sender).Tag;
  if (LIdx < Low(FCards)) or (LIdx > High(FCards)) then
    Exit;

  FCards[LIdx].Hovered := False;
  LPanel := GetCardPanel(LIdx);
  if Assigned(LPanel) and (FCards[LIdx].HoverEffect = heLift) then
    LPanel.FluiMotion.HoverLift(0, 180).WithEase(feOutCubic).Start;
  InvalidateCard(LIdx);
end;

procedure TFormDemo.CardPaintBoxMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  LIdx: Integer;
begin
  if not (Sender is TPaintBox) then
    Exit;
  LIdx := TPaintBox(Sender).Tag;
  if (LIdx < Low(FCards)) or (LIdx > High(FCards)) then
    Exit;

  FCards[LIdx].MouseX := X;
  FCards[LIdx].MouseY := Y;
  if FCards[LIdx].EnableSpotlight and FCards[LIdx].Hovered then
    InvalidateCard(LIdx);
end;

procedure TFormDemo.CardPaintBoxMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  LIdx: Integer;
  LPanel: TPanel;
begin
  if (Button <> mbLeft) or (not (Sender is TPaintBox)) then
    Exit;
  LIdx := TPaintBox(Sender).Tag;
  if (LIdx < Low(FCards)) or (LIdx > High(FCards)) then
    Exit;

  LPanel := GetCardPanel(LIdx);
  if Assigned(LPanel) then
  begin
    case FCards[LIdx].ClickEffect of
      ceRipple:          TriggerCardRipple(LIdx, X, Y);
      cePressBounce:     LPanel.FluiBounce(10, 420);
      cePulse:           LPanel.FluiPulse(5, 320);
      ceShake:           LPanel.FluiShake(8, 420);
      ceBorderBeamBurst:
        begin
          TriggerCardRipple(LIdx, X, Y);
          TriggerCardShimmer(LIdx);
        end;
    end;
  end;

  if LIdx <= CARD_HERO_BURST then
    lbEventStatus.Caption := Format('Interação GDI+ em "%s" concluída!', [FCards[LIdx].Title])
  else if LIdx <= CARD_PLAY_LIFT then
    lbEventStatus.Caption := Format('Micro-interação disparada: %s', [FCards[LIdx].Title]);
end;

procedure TFormDemo.pbCurveRacePaint(Sender: TObject);
var
  LBuf: TBitmap;
  LG: TGPGraphics;
  I: Integer;
  LRowH, LY, LTrackX, LTrackW, LGoalX, LPosX: Single;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
begin
  if (pbCurveRace.Width <= 0) or (pbCurveRace.Height <= 0) then
    Exit;

  LBuf := TBitmap.Create;
  try
    LBuf.PixelFormat := pf32bit;
    LBuf.SetSize(pbCurveRace.Width, pbCurveRace.Height);
    LBuf.Canvas.Brush.Style := bsSolid;
    LBuf.Canvas.Brush.Color := clWhite;
    LBuf.Canvas.FillRect(Rect(0, 0, pbCurveRace.Width, pbCurveRace.Height));

    LG := TGPGraphics.Create(LBuf.Canvas.Handle);
    try
      LG.SetSmoothingMode(SmoothingModeAntiAlias);
      LG.SetPixelOffsetMode(PixelOffsetModeHighQuality);
      LG.SetTextRenderingHint(TextRenderingHintAntiAliasGridFit);

      LTrackX := 116.0;
      LTrackW := Max(60.0, pbCurveRace.Width - LTrackX - 66.0);
      LGoalX := LTrackX + LTrackW * 0.86;

      LPen := TGPPen.Create(FluiColorToGDIP(FLUI_ZINC_300), 1.2);
      try
        LPen.SetDashStyle(DashStyleDash);
        LG.DrawLine(LPen, LGoalX, 6.0, LGoalX, pbCurveRace.Height - 24.0);
      finally
        LPen.Free;
      end;

      LRowH := (pbCurveRace.Height - 28.0) / 5.0;
      for I := 0 to 4 do
      begin
        LY := 8.0 + I * LRowH + LRowH * 0.5;

        DrawTextGP(LG, FRaceNames[I], 8.2, FontStyleBold,
          MakeRect(2.0, LY - 10.0, 108.0, 20.0),
          StringAlignmentNear, StringAlignmentCenter, FLUI_ZINC_900);

        LPath := TFluiMotionGDI.CreateRoundedRectPath(
          MakeRect(LTrackX, LY - 3.5, LTrackW, 7.0), 3.5);
        try
          LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FLUI_ZINC_100));
          try LG.FillPath(LBrush, LPath); finally LBrush.Free; end;
        finally
          LPath.Free;
        end;

        LPosX := LTrackX + (LGoalX - LTrackX) * EnsureRange(FRaceValues[I], -0.1, 1.15);
        if LPosX > LTrackX + 2.0 then
        begin
          LPath := TFluiMotionGDI.CreateRoundedRectPath(
            MakeRect(LTrackX, LY - 3.5, Min(LTrackW, LPosX - LTrackX), 7.0), 3.5);
          try
            LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FRaceColors[I], 165));
            try LG.FillPath(LBrush, LPath); finally LBrush.Free; end;
          finally
            LPath.Free;
          end;
        end;

        LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FRaceColors[I], 52));
        try LG.FillEllipse(LBrush, LPosX - 10.0, LY - 10.0, 20.0, 20.0); finally LBrush.Free; end;
        LBrush := TGPSolidBrush.Create(FluiColorToGDIP(FRaceColors[I]));
        try LG.FillEllipse(LBrush, LPosX - 6.0, LY - 6.0, 12.0, 12.0); finally LBrush.Free; end;

        DrawTextGP(LG, Format('%d%%', [Round(FRaceValues[I] * 100.0)]), 8.0, FontStyleBold,
          MakeRect(pbCurveRace.Width - 52.0, LY - 10.0, 48.0, 20.0),
          StringAlignmentFar, StringAlignmentCenter, FRaceColors[I]);
      end;

      DrawTextGP(LG,
        'Linha tracejada = 100% (observe o overshoot natural das molas) • Clique para correr novamente',
        7.6, FontStyleRegular, MakeRect(2.0, pbCurveRace.Height - 20.0, pbCurveRace.Width - 4.0, 18.0),
        StringAlignmentNear, StringAlignmentCenter, FLUI_ZINC_500);
    finally
      LG.Free;
    end;

    pbCurveRace.Canvas.Draw(0, 0, LBuf);
  finally
    LBuf.Free;
  end;
end;

procedure TFormDemo.pbCurveRaceMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbLeft then
    StartCurveRace;
end;

procedure TFormDemo.cbbPresetChange(Sender: TObject);
begin
  if FUpdatingUI then
    Exit;
  if cbbPreset.ItemIndex >= 0 then
  begin
    FluiMotion1.Preset := TFluiMotionPreset(cbbPreset.ItemIndex);
    FUpdatingUI := True;
    try
      chkReducedMotion.Checked := FluiMotion1.ReducedMotion;
    finally
      FUpdatingUI := False;
    end;
    lbEventStatus.Caption := Format('Preset alterado: %s (Speed %.2fx)',
      [cbbPreset.Text, FluiMotion1.SpeedMultiplier]);
  end;
end;

procedure TFormDemo.LiveConfigChange(Sender: TObject);
begin
  if FUpdatingUI then
    Exit;

  FluiMotion1.ReducedMotion := chkReducedMotion.Checked;
  FBeamDurationMs := tbarBeamSpeed.Position;
  lbBeamSpeed.Caption := Format('Duração BorderBeam: %d ms', [FBeamDurationMs]);
  lbBeamWidth.Caption := Format('Largura do Feixe: %d.0 px', [tbarBeamWidth.Position]);
  lbBeamLength.Caption := Format('Comprimento: %d%%', [tbarBeamLength.Position]);

  FCards[CARD_HERO_NEON].BeamWidth := tbarBeamWidth.Position;
  FCards[CARD_HERO_NEON].BeamLength := tbarBeamLength.Position / 100.0;
  FCards[CARD_HERO_SPOT].BeamWidth := tbarBeamWidth.Position;
  FCards[CARD_HERO_SPOT].BeamLength := tbarBeamLength.Position / 100.0;
  FCards[CARD_HERO_BURST].BeamWidth := Max(1.5, tbarBeamWidth.Position - 0.4);
  FCards[CARD_HERO_BURST].BeamLength := tbarBeamLength.Position / 100.0;

  if cbbHoverEffect.ItemIndex >= 0 then
    FCards[CARD_HERO_NEON].HoverEffect := TFluiHoverEffect(cbbHoverEffect.ItemIndex);
  if cbbClickEffect.ItemIndex >= 0 then
    FCards[CARD_HERO_NEON].ClickEffect := TFluiClickEffect(cbbClickEffect.ItemIndex);

  InvalidateCard(CARD_HERO_NEON);
  InvalidateCard(CARD_HERO_SPOT);
  InvalidateCard(CARD_HERO_BURST);
end;

procedure TFormDemo.ColorConfigChange(Sender: TObject);
begin
  if FUpdatingUI then
    Exit;

  FluiMotion1.BorderBeamColorStart := cbBeamStart.Selected;
  FluiMotion1.BorderBeamColorEnd := cbBeamEnd.Selected;
  FCards[CARD_HERO_NEON].BeamStart := cbBeamStart.Selected;
  FCards[CARD_HERO_NEON].BeamEnd := cbBeamEnd.Selected;
  InvalidateCard(CARD_HERO_NEON);
end;

procedure TFormDemo.btnBeamBurstClick(Sender: TObject);
begin
  TriggerCardShimmer(CARD_HERO_NEON);
  TriggerCardShimmer(CARD_HERO_SPOT);
  TriggerCardShimmer(CARD_HERO_RIPPLE);
  TriggerCardRipple(CARD_HERO_RIPPLE, pnlHeroBtnRipple.Width * 0.5,
    pnlHeroBtnRipple.Height * 0.5);
  lbEventStatus.Caption := 'Burst + Shimmer disparados em paralelo via TFluiMotionEngine!';
end;

procedure TFormDemo.btnShakeClick(Sender: TObject);
begin
  FluiMotion1.TriggerShake(pnlPlayShake, 9);
  lbEventStatus.Caption := 'TriggerShake executado (sem drift de coordenadas)!';
end;

procedure TFormDemo.btnPulseClick(Sender: TObject);
begin
  FluiMotion1.TriggerPulse(pnlPlayPulse, 6);
  lbEventStatus.Caption := 'TriggerPulse executado via Control.FluiPulse!';
end;

procedure TFormDemo.btnBounceClick(Sender: TObject);
begin
  FluiMotion1.TriggerBounce(pnlPlayBounce, 14);
  lbEventStatus.Caption := 'TriggerBounce executado via Control.FluiBounce!';
end;

procedure TFormDemo.btnSlideInClick(Sender: TObject);
begin
  FluiMotion1.TriggerSlideIn(pnlTabContent, tdFromLeft, 48);
  lbEventStatus.Caption := 'TriggerSlideIn executado no painel de conteúdo!';
end;

procedure TFormDemo.btnStartRaceClick(Sender: TObject);
begin
  StartCurveRace;
  lbEventStatus.Caption := 'Corrida iniciada: 3 molas analíticas vs 2 curvas Easing em 60fps!';
end;

procedure TFormDemo.btnStopAllClick(Sender: TObject);
begin
  FluiMotion1.StopAll;
  lbEventStatus.Caption := 'StopAll: todas as animações da engine interrompidas.';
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
        FCards[CARD_TAB_CONTENT].Title := 'Aba 1 • API Fluente Control.FluiMotion';
        FCards[CARD_TAB_CONTENT].Subtitle := 'Encadeie .Translate().WithSpring().&Then.Pulse().Start sem vazamentos.';
        FCards[CARD_TAB_CONTENT].AccentColor := FLUI_BLUE_600;
      end;
    1:
      begin
        FCards[CARD_TAB_CONTENT].Title := 'Aba 2 • Física Analítica de Mola (TFluiSpring)';
        FCards[CARD_TAB_CONTENT].Subtitle := 'Equação fechada do oscilador harmônico: Snappy, Bouncy, Smooth, Gentle e Stiff.';
        FCards[CARD_TAB_CONTENT].AccentColor := FLUI_VIOLET;
      end;
    2:
      begin
        FCards[CARD_TAB_CONTENT].Title := 'Aba 3 • Observer FreeNotification + Zero Leaks';
        FCards[CARD_TAB_CONTENT].Subtitle := 'Um único TTimer 16ms compartilhado cancela tracks automaticamente ao destruir controles.';
        FCards[CARD_TAB_CONTENT].AccentColor := FLUI_EMERALD;
      end;
  end;

  InvalidateCard(CARD_TAB_CONTENT);
  FluiMotion1.AnimateTabTransition(pnlTabContent, LForward, 54);
  lbEventStatus.Caption := Format('AnimateTabTransition -> Aba %d (%s)',
    [FCurrentTab + 1, BoolToStr(LForward, True)]);
end;

end.
