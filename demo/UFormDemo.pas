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
  FluiMotion.Types,
  FluiMotion.Controls,
  FluiMotion4D;

type
  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    pnlPreviewContainer: TPanel;
    pnlHeroCard: TPanel;
    lbHeroTitle: TLabel;
    lbHeroHint: TLabel;
    cardHeroNeon: TFluiMotionCard;
    cardHeroSpot: TFluiMotionCard;
    btnHeroRipple: TFluiMotionButton;
    btnHeroBurst: TFluiMotionButton;
    pnlPlaygroundCard: TPanel;
    lbPlaygroundTitle: TLabel;
    lbEventStatus: TLabel;
    cardPlayShake: TFluiMotionCard;
    cardPlayPulse: TFluiMotionCard;
    cardPlayBounce: TFluiMotionCard;
    cardPlayLift: TFluiMotionCard;
    btnTab1: TButton;
    btnTab2: TButton;
    btnTab3: TButton;
    pnlTabStage: TPanel;
    cardTabContent: TFluiMotionCard;
    pnlVclCard: TPanel;
    lbVclTitle: TLabel;
    lbVclHint: TLabel;
    btnVclNative1: TButton;
    btnVclNative2: TButton;
    pnlVclNative: TPanel;
    cardContainerDemo: TFluiMotionCard;
    lbContainerTitle: TLabel;
    lbContainerDesc: TLabel;
    btnInsideCard: TFluiMotionButton;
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
    cbbSpringPreset: TComboBox;
    gbActions: TGroupBox;
    btnShake: TButton;
    btnPulse: TButton;
    btnBounce: TButton;
    btnSlideIn: TButton;
    btnToggleDualBeam: TButton;
    btnStopAll: TButton;
    FluiMotion1: TFluiMotion;
    fxBtnShake: TFluiMotionEffect;
    fxBtnBounce: TFluiMotionEffect;
    fxPnlPulse: TFluiMotionEffect;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cbbPresetChange(Sender: TObject);
    procedure LiveConfigChange(Sender: TObject);
    procedure ColorConfigChange(Sender: TObject);
    procedure btnBeamBurstClick(Sender: TObject);
    procedure btnShakeClick(Sender: TObject);
    procedure btnPulseClick(Sender: TObject);
    procedure btnBounceClick(Sender: TObject);
    procedure btnSlideInClick(Sender: TObject);
    procedure btnToggleDualBeamClick(Sender: TObject);
    procedure btnStopAllClick(Sender: TObject);
    procedure HandleTabButtonClick(Sender: TObject);
    procedure MotionComponentClick(Sender: TObject);
    procedure NativeControlClick(Sender: TObject);
  private
    FLoadedFontPath: string;
    FUpdatingUI: Boolean;
    FCurrentTab: Integer;
    procedure RegisterGoogleSansFont;
    procedure UnregisterGoogleSansFont;
    procedure LoadFluiLogo;
    procedure SyncControlsFromComponents;
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  FLUI_FR_PRIVATE = $10;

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
        lbHeroTitle.Font.Name := 'Google Sans';
        lbPlaygroundTitle.Font.Name := 'Google Sans';
        lbVclTitle.Font.Name := 'Google Sans';
        lbContainerTitle.Font.Name := 'Google Sans';
        cardHeroNeon.Font.Name := 'Google Sans';
        cardHeroSpot.Font.Name := 'Google Sans';
        btnHeroRipple.Font.Name := 'Google Sans';
        btnHeroBurst.Font.Name := 'Google Sans';
        cardPlayShake.Font.Name := 'Google Sans';
        cardPlayPulse.Font.Name := 'Google Sans';
        cardPlayBounce.Font.Name := 'Google Sans';
        cardPlayLift.Font.Name := 'Google Sans';
        cardTabContent.Font.Name := 'Google Sans';
        btnInsideCard.Font.Name := 'Google Sans';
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
  FCurrentTab := 0;
  SyncControlsFromComponents;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  FluiMotion1.StopAll;
  UnregisterGoogleSansFont;
end;

procedure TFormDemo.SyncControlsFromComponents;
begin
  FUpdatingUI := True;
  try
    cbbPreset.ItemIndex := Ord(FluiMotion1.Preset);
    chkReducedMotion.Checked := FluiMotion1.ReducedMotion;
    tbarBeamSpeed.Position := cardHeroNeon.BorderBeam.DurationMs;
    tbarBeamWidth.Position := EnsureRange(Round(cardHeroNeon.BorderBeam.Width), 1, 6);
    tbarBeamLength.Position := EnsureRange(Round(cardHeroNeon.BorderBeam.Length * 100.0), 10, 65);
    cbBeamStart.Selected := cardHeroNeon.BorderBeam.ColorStart;
    cbBeamEnd.Selected := cardHeroNeon.BorderBeam.ColorEnd;
    cbbHoverEffect.ItemIndex := Ord(cardHeroSpot.HoverEffect);
    cbbClickEffect.ItemIndex := Ord(btnHeroRipple.ClickEffect);
    cbbSpringPreset.ItemIndex := Ord(cardHeroNeon.SpringPreset);

    lbBeamSpeed.Caption := Format('Duração BorderBeam: %d ms', [tbarBeamSpeed.Position]);
    lbBeamWidth.Caption := Format('Largura do Feixe: %.1f px', [cardHeroNeon.BorderBeam.Width]);
    lbBeamLength.Caption := Format('Comprimento: %d%%', [tbarBeamLength.Position]);
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.cbbPresetChange(Sender: TObject);
begin
  if FUpdatingUI then
    Exit;
  if cbbPreset.ItemIndex >= 0 then
    FluiMotion1.Preset := TFluiMotionPreset(cbbPreset.ItemIndex);
  SyncControlsFromComponents;
  lbEventStatus.Caption := 'Preset global alterado: ' + cbbPreset.Text;
end;

procedure TFormDemo.LiveConfigChange(Sender: TObject);
var
  LBeamW: Single;
  LBeamLen: Single;
  LDurMs: Integer;
  LSpring: TFluiSpringPreset;
begin
  if FUpdatingUI then
    Exit;

  FluiMotion1.ReducedMotion := chkReducedMotion.Checked;
  LDurMs := tbarBeamSpeed.Position;
  LBeamW := Max(1.0, Single(tbarBeamWidth.Position) * 0.9);
  LBeamLen := tbarBeamLength.Position / 100.0;

  cardHeroNeon.BorderBeam.DurationMs := LDurMs;
  cardHeroNeon.BorderBeam.Width := LBeamW;
  cardHeroNeon.BorderBeam.Length := LBeamLen;

  cardHeroSpot.BorderBeam.DurationMs := LDurMs;
  cardHeroSpot.BorderBeam.Width := LBeamW;
  cardHeroSpot.BorderBeam.Length := LBeamLen;

  btnHeroBurst.BorderBeam.DurationMs := LDurMs;
  btnHeroBurst.BorderBeam.Width := LBeamW;
  btnHeroBurst.BorderBeam.Length := LBeamLen;

  cardContainerDemo.BorderBeam.DurationMs := LDurMs + 400;
  cardContainerDemo.BorderBeam.Width := LBeamW;
  cardContainerDemo.BorderBeam.Length := LBeamLen;

  if cbbHoverEffect.ItemIndex >= 0 then
  begin
    cardHeroSpot.HoverEffect := TFluiHoverEffect(cbbHoverEffect.ItemIndex);
    cardHeroNeon.HoverEffect := TFluiHoverEffect(cbbHoverEffect.ItemIndex);
  end;

  if cbbClickEffect.ItemIndex >= 0 then
  begin
    btnHeroRipple.ClickEffect := TFluiClickEffect(cbbClickEffect.ItemIndex);
    cardHeroNeon.ClickEffect := TFluiClickEffect(cbbClickEffect.ItemIndex);
  end;

  if cbbSpringPreset.ItemIndex >= 0 then
  begin
    LSpring := TFluiSpringPreset(cbbSpringPreset.ItemIndex);
    cardHeroNeon.SpringPreset := LSpring;
    cardHeroSpot.SpringPreset := LSpring;
    btnHeroRipple.SpringPreset := LSpring;
    btnHeroBurst.SpringPreset := LSpring;
    cardPlayShake.SpringPreset := LSpring;
    cardPlayPulse.SpringPreset := LSpring;
    cardPlayBounce.SpringPreset := LSpring;
    cardPlayLift.SpringPreset := LSpring;
    fxBtnShake.SpringPreset := LSpring;
    fxBtnBounce.SpringPreset := LSpring;
    fxPnlPulse.SpringPreset := LSpring;
  end;

  lbBeamSpeed.Caption := Format('Duração BorderBeam: %d ms', [LDurMs]);
  lbBeamWidth.Caption := Format('Largura do Feixe: %.1f px', [LBeamW]);
  lbBeamLength.Caption := Format('Comprimento: %d%%', [tbarBeamLength.Position]);
end;

procedure TFormDemo.ColorConfigChange(Sender: TObject);
begin
  if FUpdatingUI then
    Exit;

  FluiMotion1.BorderBeamColorStart := cbBeamStart.Selected;
  FluiMotion1.BorderBeamColorEnd := cbBeamEnd.Selected;

  cardHeroNeon.BorderBeam.ColorStart := cbBeamStart.Selected;
  cardHeroNeon.BorderBeam.ColorEnd := cbBeamEnd.Selected;
  cardHeroNeon.AccentColor := cbBeamStart.Selected;
  cardHeroNeon.SpotlightColor := cbBeamStart.Selected;

  cardContainerDemo.BorderBeam.ColorStart := cbBeamStart.Selected;
  cardContainerDemo.BorderBeam.ColorEnd := cbBeamEnd.Selected;

  lbEventStatus.Caption := 'Cores do BorderBeam atualizadas ao vivo via propriedades.';
end;

procedure TFormDemo.btnBeamBurstClick(Sender: TObject);
begin
  cardHeroNeon.TriggerShimmer;
  cardHeroSpot.TriggerBeamBurst;
  cardHeroSpot.TriggerShimmer;
  btnHeroRipple.TriggerRipple;
  btnHeroRipple.TriggerShimmer;
  btnHeroBurst.TriggerBeamBurst;
  lbEventStatus.Caption := 'Disparados TriggerShimmer + TriggerBeamBurst nos componentes reais.';
end;

procedure TFormDemo.btnShakeClick(Sender: TObject);
begin
  FluiMotion1.TriggerShake(cardPlayShake, 9);
  lbEventStatus.Caption := 'FluiMotion1.TriggerShake(cardPlayShake)';
end;

procedure TFormDemo.btnPulseClick(Sender: TObject);
begin
  FluiMotion1.TriggerPulse(cardPlayPulse, 7);
  lbEventStatus.Caption := 'FluiMotion1.TriggerPulse(cardPlayPulse)';
end;

procedure TFormDemo.btnBounceClick(Sender: TObject);
begin
  FluiMotion1.TriggerBounce(cardPlayBounce, 16);
  lbEventStatus.Caption := 'FluiMotion1.TriggerBounce(cardPlayBounce)';
end;

procedure TFormDemo.btnSlideInClick(Sender: TObject);
begin
  FluiMotion1.TriggerSlideIn(cardTabContent, tdFromRight, 42);
  lbEventStatus.Caption := 'FluiMotion1.TriggerSlideIn(cardTabContent, tdFromRight)';
end;

procedure TFormDemo.btnToggleDualBeamClick(Sender: TObject);
begin
  cardHeroNeon.BorderBeam.DualBeam := not cardHeroNeon.BorderBeam.DualBeam;
  cardHeroSpot.BorderBeam.DualBeam := cardHeroNeon.BorderBeam.DualBeam;
  if cardHeroNeon.BorderBeam.DualBeam then
    lbEventStatus.Caption := 'BorderBeam.DualBeam := True (feixe duplo ativo)'
  else
    lbEventStatus.Caption := 'BorderBeam.DualBeam := False (feixe único ativo)';
end;

procedure TFormDemo.btnStopAllClick(Sender: TObject);
begin
  FluiMotion1.StopAll;
  lbEventStatus.Caption := 'FluiMotion1.StopAll executado.';
end;

procedure TFormDemo.HandleTabButtonClick(Sender: TObject);
var
  LNextTab: Integer;
  LForward: Boolean;
begin
  if not (Sender is TComponent) then
    Exit;

  LNextTab := TComponent(Sender).Tag;
  LForward := LNextTab >= FCurrentTab;
  FCurrentTab := LNextTab;

  case FCurrentTab of
    0:
      begin
        cardTabContent.Title := 'Aba 1 • Propriedades no Object Inspector';
        cardTabContent.Subtitle := 'Alterne as abas acima para ver FluiMotion1.AnimateTabTransition deslizar este TFluiMotionCard.';
        cardTabContent.AccentColor := FLUI_BLUE_600;
      end;
    1:
      begin
        cardTabContent.Title := 'Aba 2 • Física Analítica de Molas (Spring)';
        cardTabContent.Subtitle := 'Escolha fspSnappy, fspBouncy ou fspSmooth direto no Object Inspector sem escrever equações.';
        cardTabContent.AccentColor := FLUI_VIOLET;
      end;
  else
    begin
      cardTabContent.Title := 'Aba 3 • Container Real + TFluiMotionEffect';
      cardTabContent.Subtitle := 'TFluiMotionCard aceita controles filhos e TFluiMotionEffect anima qualquer TButton/TPanel da VCL.';
      cardTabContent.AccentColor := FLUI_EMERALD;
    end;
  end;

  FluiMotion1.AnimateTabTransition(cardTabContent, LForward, 46);
  lbEventStatus.Caption := Format('Aba %d ativada via FluiMotion1.AnimateTabTransition', [FCurrentTab + 1]);
end;

procedure TFormDemo.MotionComponentClick(Sender: TObject);
begin
  if Sender is TComponent then
    lbEventStatus.Caption := 'Clique em ' + TComponent(Sender).Name + ' (' + Sender.ClassName + ') — animação 100% pelas props!';
end;

procedure TFormDemo.NativeControlClick(Sender: TObject);
begin
  if Sender is TComponent then
    lbEventStatus.Caption := 'Clique no controle nativo ' + TComponent(Sender).Name + ' animado por TFluiMotionEffect.Target!';
end;

end.
