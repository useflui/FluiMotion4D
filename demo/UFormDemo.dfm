object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiMotion4D - Demonstra'#231#227'o de Componentes via Object Inspector'
  ClientHeight = 790
  ClientWidth = 1040
  Color = clWhite
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 15
  object imgFlui: TImage
    Left = 24
    Top = 18
    Width = 148
    Height = 62
    Center = True
    Proportional = True
  end
  object lbTitleSettings: TLabel
    Left = 184
    Top = 36
    Width = 216
    Height = 25
    Caption = 'Configura'#231#245'es | Props'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1775640
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object pnlPreviewContainer: TPanel
    Left = 424
    Top = 0
    Width = 616
    Height = 790
    Align = alRight
    BevelOuter = bvNone
    Color = 16316664
    DoubleBuffered = True
    ParentBackground = False
    ParentDoubleBuffered = False
    TabOrder = 1
    object pnlHeroCard: TPanel
      Left = 16
      Top = 14
      Width = 584
      Height = 254
      BevelOuter = bvNone
      Color = 723209
      DoubleBuffered = True
      ParentBackground = False
      ParentDoubleBuffered = False
      TabOrder = 0
      object lbHeroTitle: TLabel
        Left = 18
        Top = 14
        Width = 432
        Height = 20
        Caption = 'TFluiMotionCard & TFluiMotionButton (100% via Object Inspector)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ShowAccelChar = False
      end
      object lbHeroHint: TLabel
        Left = 18
        Top = 38
        Width = 516
        Height = 15
        Caption = 'Arraste da paleta FLUI e ative BorderBeam, Spotlight, Shimmer e Ripple nas props '#8212' zero c'#243'digo.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 11182497
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object cardHeroNeon: TFluiMotionCard
        Left = 18
        Top = 62
        Width = 266
        Height = 122
        Title = 'Neon BorderBeam'
        Subtitle = 'Feixe duplo cont'#237'nuo via BorderBeam.Enabled = True e DualBeam = True.'
        BadgeText = '60 FPS'
        CardColor = 1775640
        BorderColor = 2762535
        TitleColor = clWhite
        SubtitleColor = 11182497
        AccentColor = 13940230
        BorderBeam.Enabled = True
        BorderBeam.DualBeam = True
        BorderBeam.ColorStart = 13940230
        BorderBeam.ColorEnd = 15547004
        BorderBeam.Width = 2.799999952316284000
        BorderBeam.GlowAlpha = 175
        HoverEffect = heSpotlight
        ClickEffect = ceRipple
        SpotlightEnabled = True
        SpotlightColor = 13940230
        SpotlightAlpha = 74
        RippleAlpha = 110
        TabOrder = 0
        OnClick = MotionComponentClick
      end
      object cardHeroSpot: TFluiMotionCard
        Left = 300
        Top = 62
        Width = 266
        Height = 122
        Title = 'Spotlight + Beam'
        Subtitle = 'Holofote radial seguindo o cursor e BorderBeam ao passar o mouse.'
        BadgeText = 'HOVER'
        CardColor = 1775640
        BorderColor = 2762535
        TitleColor = clWhite
        SubtitleColor = 11182497
        AccentColor = 6919685
        BorderBeam.Enabled = True
        BorderBeam.Trigger = mtOnHover
        BorderBeam.ColorStart = 6919685
        BorderBeam.ColorEnd = 16155195
        BorderBeam.Width = 2.799999952316284000
        BorderBeam.Length = 0.340000003576278700
        BorderBeam.GlowAlpha = 175
        HoverEffect = heSpotlight
        ClickEffect = ceRipple
        SpotlightEnabled = True
        SpotlightColor = 6919685
        SpotlightAlpha = 86
        RippleAlpha = 110
        TabOrder = 1
        OnClick = MotionComponentClick
      end
      object btnHeroRipple: TFluiMotionButton
        Left = 18
        Top = 196
        Width = 266
        Height = 46
        Caption = 'Clique: Ripple + Shimmer'
        ButtonColor = 15426341
        TextColor = clWhite
        CornerRadius = 10.000000000000000000
        HoverEffect = heShimmer
        ClickEffect = ceRipple
        ShimmerOnHover = True
        ShimmerOnClick = True
        ShimmerAlpha = 140
        RippleEnabled = True
        RippleAlpha = 130
        TabOrder = 2
        OnClick = MotionComponentClick
      end
      object btnHeroBurst: TFluiMotionButton
        Left = 300
        Top = 196
        Width = 266
        Height = 46
        Caption = 'Bot'#227'o com BorderBeam Burst'
        ButtonColor = 1775640
        BorderColor = 4603711
        TextColor = clWhite
        CornerRadius = 10.000000000000000000
        BorderBeam.Enabled = True
        BorderBeam.Trigger = mtOnClick
        BorderBeam.ColorStart = 423897
        BorderBeam.ColorEnd = 4726241
        BorderBeam.Width = 2.799999952316284000
        BorderBeam.Length = 0.340000003576278700
        BorderBeam.GlowAlpha = 190
        HoverEffect = heSpotlight
        ClickEffect = ceBorderBeamBurst
        SpotlightEnabled = True
        SpotlightColor = 423897
        SpotlightAlpha = 76
        ShimmerOnHover = False
        ShimmerOnClick = True
        ShimmerAlpha = 120
        RippleEnabled = True
        RippleAlpha = 105
        TabOrder = 3
        OnClick = MotionComponentClick
      end
    end
    object pnlPlaygroundCard: TPanel
      Left = 16
      Top = 280
      Width = 584
      Height = 250
      BevelOuter = bvNone
      BorderStyle = bsSingle
      Color = clWhite
      DoubleBuffered = True
      ParentBackground = False
      ParentDoubleBuffered = False
      TabOrder = 1
      object lbPlaygroundTitle: TLabel
        Left = 18
        Top = 14
        Width = 442
        Height = 19
        Caption = 'Micro-Intera'#231#245'es via Props (TFluiMotionCard) + Transi'#231#227'o de Abas'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -14
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbEventStatus: TLabel
        Left = 18
        Top = 222
        Width = 548
        Height = 15
        AutoSize = False
        Caption = 'Pronto '#8226' clique nos cards ou bot'#245'es '#8212' todos configurados 100% no Object Inspector.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object cardPlayShake: TFluiMotionCard
        Left = 18
        Top = 44
        Width = 128
        Height = 52
        Title = 'Shake (Erro)'
        Subtitle = ''
        CardColor = 16448250
        BorderColor = 15197412
        TitleColor = 1775640
        SubtitleColor = 8024433
        AccentColor = 4726241
        CornerRadius = 10.000000000000000000
        HoverEffect = heNone
        ClickEffect = ceShake
        RippleColor = 4726241
        RippleAlpha = 75
        TabOrder = 0
        OnClick = MotionComponentClick
      end
      object cardPlayPulse: TFluiMotionCard
        Left = 158
        Top = 44
        Width = 128
        Height = 52
        Title = 'Pulse ('#202'nfase)'
        Subtitle = ''
        CardColor = 16448250
        BorderColor = 15197412
        TitleColor = 1775640
        SubtitleColor = 8024433
        AccentColor = 15426341
        CornerRadius = 10.000000000000000000
        HoverEffect = heNone
        ClickEffect = cePulse
        RippleColor = 15426341
        RippleAlpha = 75
        TabOrder = 1
        OnClick = MotionComponentClick
      end
      object cardPlayBounce: TFluiMotionCard
        Left = 298
        Top = 44
        Width = 128
        Height = 52
        Title = 'Bounce (Mola)'
        Subtitle = ''
        CardColor = 16448250
        BorderColor = 15197412
        TitleColor = 1775640
        SubtitleColor = 8024433
        AccentColor = 6919685
        CornerRadius = 10.000000000000000000
        HoverEffect = heNone
        ClickEffect = cePressBounce
        RippleColor = 6919685
        RippleAlpha = 75
        TabOrder = 2
        OnClick = MotionComponentClick
      end
      object cardPlayLift: TFluiMotionCard
        Left = 438
        Top = 44
        Width = 128
        Height = 52
        Title = 'Hover Lift'
        Subtitle = ''
        CardColor = 16448250
        BorderColor = 15197412
        TitleColor = 1775640
        SubtitleColor = 8024433
        AccentColor = 15547004
        CornerRadius = 10.000000000000000000
        HoverEffect = heLift
        ClickEffect = ceRipple
        SpotlightEnabled = True
        SpotlightColor = 15547004
        SpotlightAlpha = 45
        RippleColor = 15547004
        RippleAlpha = 75
        TabOrder = 3
        OnClick = MotionComponentClick
      end
      object btnTab1: TButton
        Left = 18
        Top = 108
        Width = 176
        Height = 26
        Caption = 'Aba 1 '#8226' Zero C'#243'digo'
        TabOrder = 4
        OnClick = HandleTabButtonClick
      end
      object btnTab2: TButton
        Left = 204
        Top = 108
        Width = 176
        Height = 26
        Tag = 1
        Caption = 'Aba 2 '#8226' F'#237'sica Spring'
        TabOrder = 5
        OnClick = HandleTabButtonClick
      end
      object btnTab3: TButton
        Left = 390
        Top = 108
        Width = 176
        Height = 26
        Tag = 2
        Caption = 'Aba 3 '#8226' Container Real'
        TabOrder = 6
        OnClick = HandleTabButtonClick
      end
      object pnlTabStage: TPanel
        Left = 18
        Top = 140
        Width = 548
        Height = 72
        BevelOuter = bvNone
        Color = clWhite
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 7
        object cardTabContent: TFluiMotionCard
          Left = 0
          Top = 0
          Width = 548
          Height = 70
          Title = 'Aba 1 '#8226' Propriedades no Object Inspector'
          Subtitle = 'Alterne as abas acima para ver FluiMotion1.AnimateTabTransition deslizar este TFluiMotionCard.'
          CardColor = 16448250
          BorderColor = 15197412
          TitleColor = 1775640
          SubtitleColor = 8024433
          AccentColor = 15426341
          CornerRadius = 10.000000000000000000
          HoverEffect = heNone
          ClickEffect = ceRipple
          RippleColor = 15426341
          RippleAlpha = 55
          TabOrder = 0
        end
      end
    end
    object pnlVclCard: TPanel
      Left = 16
      Top = 542
      Width = 584
      Height = 234
      BevelOuter = bvNone
      BorderStyle = bsSingle
      Color = clWhite
      DoubleBuffered = True
      ParentBackground = False
      ParentDoubleBuffered = False
      TabOrder = 2
      object lbVclTitle: TLabel
        Left = 18
        Top = 14
        Width = 496
        Height = 19
        Caption = 'TFluiMotionEffect '#8226' Anima'#231#227'o Zero-C'#243'digo em Controles Padr'#227'o da VCL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -14
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbVclHint: TLabel
        Left = 18
        Top = 36
        Width = 548
        Height = 15
        AutoSize = False
        Caption = 'Os controles abaixo s'#227'o TButton/TPanel nativos ligados via Target no Object Inspector:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object btnVclNative1: TButton
        Left = 18
        Top = 62
        Width = 174
        Height = 36
        Caption = 'TButton (Lift + Shake)'
        TabOrder = 0
        OnClick = NativeControlClick
      end
      object btnVclNative2: TButton
        Left = 204
        Top = 62
        Width = 174
        Height = 36
        Caption = 'TButton (Lift + Bounce)'
        TabOrder = 1
        OnClick = NativeControlClick
      end
      object pnlVclNative: TPanel
        Left = 390
        Top = 62
        Width = 176
        Height = 36
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Caption = 'TPanel (Lift + Pulse)'
        Color = 16119028
        Cursor = crHandPoint
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 2
        OnClick = NativeControlClick
      end
      object cardContainerDemo: TFluiMotionCard
        Left = 18
        Top = 112
        Width = 548
        Height = 104
        Title = ''
        Subtitle = ''
        ShowHeader = False
        CardColor = 16448250
        BorderColor = 15197412
        TitleColor = 1775640
        SubtitleColor = 8024433
        AccentColor = 15426341
        CornerRadius = 12.000000000000000000
        BorderBeam.Enabled = True
        BorderBeam.ColorStart = 15426341
        BorderBeam.ColorEnd = 15547004
        BorderBeam.Width = 2.400000095367432000
        BorderBeam.Length = 0.259999990463256800
        BorderBeam.DurationMs = 2800
        BorderBeam.GlowAlpha = 140
        HoverEffect = heNone
        ClickEffect = ceNone
        RippleEnabled = False
        TabOrder = 3
        object lbContainerTitle: TLabel
          Left = 18
          Top = 16
          Width = 310
          Height = 17
          Caption = 'TFluiMotionCard como Container Real (ShowHeader = False)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 1775640
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbContainerDesc: TLabel
          Left = 18
          Top = 38
          Width = 326
          Height = 44
          AutoSize = False
          Caption = 'Voc'#234' pode soltar qualquer componente VCL ou FLUI dentro de um TFluiMotionCard no Form Designer e ativar o BorderBeam.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 8024433
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Transparent = True
          WordWrap = True
        end
        object btnInsideCard: TFluiMotionButton
          Left = 360
          Top = 30
          Width = 170
          Height = 44
          Caption = 'Bot'#227'o no Card'
          ButtonColor = 1775640
          TextColor = clWhite
          CornerRadius = 10.000000000000000000
          BorderBeam.Enabled = True
          BorderBeam.Trigger = mtOnHover
          BorderBeam.ColorStart = 13940230
          BorderBeam.ColorEnd = 15547004
          HoverEffect = heShimmer
          ClickEffect = ceRipple
          ShimmerOnHover = True
          ShimmerOnClick = True
          RippleEnabled = True
          RippleAlpha = 125
          TabOrder = 0
          OnClick = MotionComponentClick
        end
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 88
    Width = 424
    Height = 702
    HorzScrollBar.Visible = False
    Align = alNone
    Anchors = [akLeft, akTop, akBottom]
    BorderStyle = bsNone
    Color = clWhite
    DoubleBuffered = True
    ParentColor = False
    ParentDoubleBuffered = False
    TabOrder = 0
    object gbPresetBeam: TGroupBox
      Left = 14
      Top = 8
      Width = 396
      Height = 292
      Caption = ' Preset Global e BorderBeam '
      TabOrder = 0
      object lbPreset: TLabel
        Left = 14
        Top = 24
        Width = 96
        Height = 15
        Caption = 'Preset de Motion:'
      end
      object lbBeamSpeed: TLabel
        Left = 14
        Top = 76
        Width = 178
        Height = 15
        Caption = 'Dura'#231#227'o BorderBeam: 2400 ms'
      end
      object lbBeamWidth: TLabel
        Left = 14
        Top = 132
        Width = 134
        Height = 15
        Caption = 'Largura do Feixe: 2,8 px'
      end
      object lbBeamLength: TLabel
        Left = 208
        Top = 132
        Width = 114
        Height = 15
        Caption = 'Comprimento: 30%'
      end
      object lbBeamStart: TLabel
        Left = 14
        Top = 188
        Width = 122
        Height = 15
        Caption = 'Cor Inicial (ColorStart):'
      end
      object lbBeamEnd: TLabel
        Left = 208
        Top = 188
        Width = 114
        Height = 15
        Caption = 'Cor Final (ColorEnd):'
      end
      object cbbPreset: TComboBox
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = cbbPresetChange
        Items.Strings = (
          'fmpSubtle (Sutil)'
          'fmpFluent (Fluente)'
          'fmpBouncy (El'#225'stico)'
          'fmpReduced (Reduzido)')
      end
      object chkReducedMotion: TCheckBox
        Left = 208
        Top = 45
        Width = 176
        Height = 17
        Caption = 'Movimento Reduzido'
        TabOrder = 1
        OnClick = LiveConfigChange
      end
      object tbarBeamSpeed: TTrackBar
        Left = 10
        Top = 94
        Width = 376
        Height = 30
        Frequency = 400
        Max = 5000
        Min = 800
        Position = 2400
        TabOrder = 2
        OnChange = LiveConfigChange
      end
      object tbarBeamWidth: TTrackBar
        Left = 10
        Top = 148
        Width = 184
        Height = 30
        Frequency = 1
        Max = 6
        Min = 1
        Position = 3
        TabOrder = 3
        OnChange = LiveConfigChange
      end
      object tbarBeamLength: TTrackBar
        Left = 204
        Top = 148
        Width = 182
        Height = 30
        Frequency = 10
        Max = 65
        Min = 10
        Position = 30
        TabOrder = 4
        OnChange = LiveConfigChange
      end
      object cbBeamStart: TColorBox
        Left = 14
        Top = 206
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 5
        OnChange = ColorConfigChange
      end
      object cbBeamEnd: TColorBox
        Left = 208
        Top = 206
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 6
        OnChange = ColorConfigChange
      end
      object btnBeamBurst: TButton
        Left = 14
        Top = 246
        Width = 368
        Height = 28
        Caption = 'Disparar BorderBeam Burst + Shimmer nos Componentes'
        TabOrder = 7
        OnClick = btnBeamBurstClick
      end
    end
    object gbEffects: TGroupBox
      Left = 14
      Top = 314
      Width = 396
      Height = 156
      Caption = ' Props de Hover, Clique e Mola (Object Inspector) '
      TabOrder = 1
      object lbHoverEff: TLabel
        Left = 14
        Top = 26
        Width = 72
        Height = 15
        Caption = 'HoverEffect:'
      end
      object lbClickEff: TLabel
        Left = 208
        Top = 26
        Width = 66
        Height = 15
        Caption = 'ClickEffect:'
      end
      object lbCurve: TLabel
        Left = 14
        Top = 86
        Width = 136
        Height = 15
        Caption = 'SpringPreset (F'#237'sica):'
      end
      object cbbHoverEffect: TComboBox
        Left = 14
        Top = 44
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = LiveConfigChange
        Items.Strings = (
          'heNone (Nenhum)'
          'heLift (Elevar)'
          'heShimmer (Brilho)'
          'heSpotlight (Holofote)'
          'heBorderBeam (Feixe)'
          'hePulse (Pulso)')
      end
      object cbbClickEffect: TComboBox
        Left = 208
        Top = 44
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 1
        OnChange = LiveConfigChange
        Items.Strings = (
          'ceNone (Nenhum)'
          'ceRipple (Onda)'
          'cePressBounce (Quique)'
          'cePulse (Pulso)'
          'ceShake (Tremer)'
          'ceBorderBeamBurst (Burst)')
      end
      object cbbSpringPreset: TComboBox
        Left = 14
        Top = 104
        Width = 368
        Height = 23
        Style = csDropDownList
        TabOrder = 2
        OnChange = LiveConfigChange
        Items.Strings = (
          'fspSnappy (R'#225'pido e Firme)'
          'fspBouncy (El'#225'stico com Overshoot)'
          'fspSmooth (Suave sem Rebote)'
          'fspGentle (Gentil e Fluido)'
          'fspStiff (R'#237'gido e Preciso)')
      end
    end
    object gbActions: TGroupBox
      Left = 14
      Top = 484
      Width = 396
      Height = 140
      Caption = ' A'#231#245'es R'#225'pidas (TFluiMotion) '
      TabOrder = 2
      object btnShake: TButton
        Left = 14
        Top = 28
        Width = 86
        Height = 28
        Caption = 'Shake'
        TabOrder = 0
        OnClick = btnShakeClick
      end
      object btnPulse: TButton
        Left = 108
        Top = 28
        Width = 86
        Height = 28
        Caption = 'Pulse'
        TabOrder = 1
        OnClick = btnPulseClick
      end
      object btnBounce: TButton
        Left = 202
        Top = 28
        Width = 86
        Height = 28
        Caption = 'Bounce'
        TabOrder = 2
        OnClick = btnBounceClick
      end
      object btnSlideIn: TButton
        Left = 296
        Top = 28
        Width = 86
        Height = 28
        Caption = 'SlideIn'
        TabOrder = 3
        OnClick = btnSlideInClick
      end
      object btnToggleDualBeam: TButton
        Left = 14
        Top = 66
        Width = 368
        Height = 28
        Caption = 'Alternar DualBeam / Spotlight nos Cards Hero'
        TabOrder = 4
        OnClick = btnToggleDualBeamClick
      end
      object btnStopAll: TButton
        Left = 14
        Top = 102
        Width = 368
        Height = 27
        Caption = 'Parar Todas as Anima'#231#245'es (StopAll)'
        TabOrder = 5
        OnClick = btnStopAllClick
      end
    end
  end
  object FluiMotion1: TFluiMotion
    BorderBeamColorStart = 13940230
    BorderBeamColorEnd = 15547004
    Left = 364
    Top = 24
  end
  object fxBtnShake: TFluiMotionEffect
    Target = btnVclNative1
    HoverEffect = heLift
    ClickEffect = ceShake
    Left = 460
    Top = 656
  end
  object fxBtnBounce: TFluiMotionEffect
    Target = btnVclNative2
    HoverEffect = heLift
    ClickEffect = cePressBounce
    Left = 508
    Top = 656
  end
  object fxPnlPulse: TFluiMotionEffect
    Target = pnlVclNative
    HoverEffect = heLift
    ClickEffect = cePulse
    Left = 556
    Top = 656
  end
end
