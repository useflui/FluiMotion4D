object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiMotion4D - Demonstra'#231#227'o de Anima'#231#245'es, Molas e BorderBeam'
  ClientHeight = 790
  ClientWidth = 1040
  Color = clWhite
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Google Sans'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 15
  object imgFlui: TImage
    Left = 20
    Top = 10
    Width = 174
    Height = 76
    Center = True
    Proportional = True
  end
  object lbTitleSettings: TLabel
    Left = 204
    Top = 30
    Width = 220
    Height = 30
    Caption = 'Configura'#231#245'es | Props'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1775640
    Font.Height = -21
    Font.Name = 'Google Sans'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object pnlPreviewContainer: TPanel
    Left = 440
    Top = 0
    Width = 600
    Height = 790
    Align = alRight
    BevelOuter = bvNone
    Color = 16316664
    DoubleBuffered = True
    ParentBackground = False
    ParentDoubleBuffered = False
    TabOrder = 0
    object pnlHeroCard: TPanel
      Left = 18
      Top = 14
      Width = 564
      Height = 250
      BevelOuter = bvNone
      Color = 723209
      DoubleBuffered = True
      ParentBackground = False
      ParentDoubleBuffered = False
      TabOrder = 0
      object lbHeroTitle: TLabel
        Left = 18
        Top = 12
        Width = 420
        Height = 20
        Caption = 'BorderBeam Luminoso, Spotlight e Shimmer (GDI+ 60fps)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 16448250
        Font.Height = -14
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbHeroHint: TLabel
        Left = 18
        Top = 34
        Width = 528
        Height = 15
        Caption = 'Passe o mouse nos cart'#245'es para Spotlight e clique nos bot'#245'es para Ripple, Shimmer e Burst.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 11182497
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
      object pnlHeroNeon: TPanel
        Tag = 0
        Left = 16
        Top = 56
        Width = 260
        Height = 126
        BevelOuter = bvNone
        Color = 723209
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 0
        object pbHeroNeon: TPaintBox
          Tag = 0
          Left = 0
          Top = 0
          Width = 260
          Height = 126
          Align = alClient
          Cursor = crHandPoint
          OnMouseDown = CardPaintBoxMouseDown
          OnMouseEnter = CardPaintBoxMouseEnter
          OnMouseLeave = CardPaintBoxMouseLeave
          OnMouseMove = CardPaintBoxMouseMove
          OnPaint = CardPaintBoxPaint
        end
      end
      object pnlHeroSpot: TPanel
        Tag = 1
        Left = 288
        Top = 56
        Width = 260
        Height = 126
        BevelOuter = bvNone
        Color = 723209
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 1
        object pbHeroSpot: TPaintBox
          Tag = 1
          Left = 0
          Top = 0
          Width = 260
          Height = 126
          Align = alClient
          Cursor = crHandPoint
          OnMouseDown = CardPaintBoxMouseDown
          OnMouseEnter = CardPaintBoxMouseEnter
          OnMouseLeave = CardPaintBoxMouseLeave
          OnMouseMove = CardPaintBoxMouseMove
          OnPaint = CardPaintBoxPaint
        end
      end
      object pnlHeroBtnRipple: TPanel
        Tag = 2
        Left = 16
        Top = 190
        Width = 260
        Height = 48
        BevelOuter = bvNone
        Color = 723209
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 2
        object pbHeroBtnRipple: TPaintBox
          Tag = 2
          Left = 0
          Top = 0
          Width = 260
          Height = 48
          Align = alClient
          Cursor = crHandPoint
          OnMouseDown = CardPaintBoxMouseDown
          OnMouseEnter = CardPaintBoxMouseEnter
          OnMouseLeave = CardPaintBoxMouseLeave
          OnMouseMove = CardPaintBoxMouseMove
          OnPaint = CardPaintBoxPaint
        end
      end
      object pnlHeroBtnBurst: TPanel
        Tag = 3
        Left = 288
        Top = 190
        Width = 260
        Height = 48
        BevelOuter = bvNone
        Color = 723209
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 3
        object pbHeroBtnBurst: TPaintBox
          Tag = 3
          Left = 0
          Top = 0
          Width = 260
          Height = 48
          Align = alClient
          Cursor = crHandPoint
          OnMouseDown = CardPaintBoxMouseDown
          OnMouseEnter = CardPaintBoxMouseEnter
          OnMouseLeave = CardPaintBoxMouseLeave
          OnMouseMove = CardPaintBoxMouseMove
          OnPaint = CardPaintBoxPaint
        end
      end
    end
    object pnlPlaygroundCard: TPanel
      Left = 18
      Top = 276
      Width = 564
      Height = 232
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      DoubleBuffered = True
      ParentBackground = False
      ParentDoubleBuffered = False
      TabOrder = 1
      object lbPlaygroundTitle: TLabel
        Left = 18
        Top = 12
        Width = 460
        Height = 20
        Caption = 'Playground de Micro-Intera'#231#245'es '#8226' Control.FluiMotion + Transi'#231#227'o de Abas'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbEventStatus: TLabel
        Left = 18
        Top = 204
        Width = 528
        Height = 18
        AutoSize = False
        Caption = 'Engine 60fps: pronto '#8226' clique nos cart'#245'es ou dispare a corrida de curvas abaixo.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object pnlPlayShake: TPanel
        Tag = 4
        Left = 18
        Top = 42
        Width = 126
        Height = 56
        BevelOuter = bvNone
        Color = clWhite
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 0
        object pbPlayShake: TPaintBox
          Tag = 4
          Left = 0
          Top = 0
          Width = 126
          Height = 56
          Align = alClient
          Cursor = crHandPoint
          OnMouseDown = CardPaintBoxMouseDown
          OnMouseEnter = CardPaintBoxMouseEnter
          OnMouseLeave = CardPaintBoxMouseLeave
          OnMouseMove = CardPaintBoxMouseMove
          OnPaint = CardPaintBoxPaint
        end
      end
      object pnlPlayPulse: TPanel
        Tag = 5
        Left = 152
        Top = 42
        Width = 126
        Height = 56
        BevelOuter = bvNone
        Color = clWhite
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 1
        object pbPlayPulse: TPaintBox
          Tag = 5
          Left = 0
          Top = 0
          Width = 126
          Height = 56
          Align = alClient
          Cursor = crHandPoint
          OnMouseDown = CardPaintBoxMouseDown
          OnMouseEnter = CardPaintBoxMouseEnter
          OnMouseLeave = CardPaintBoxMouseLeave
          OnMouseMove = CardPaintBoxMouseMove
          OnPaint = CardPaintBoxPaint
        end
      end
      object pnlPlayBounce: TPanel
        Tag = 6
        Left = 286
        Top = 42
        Width = 126
        Height = 56
        BevelOuter = bvNone
        Color = clWhite
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 2
        object pbPlayBounce: TPaintBox
          Tag = 6
          Left = 0
          Top = 0
          Width = 126
          Height = 56
          Align = alClient
          Cursor = crHandPoint
          OnMouseDown = CardPaintBoxMouseDown
          OnMouseEnter = CardPaintBoxMouseEnter
          OnMouseLeave = CardPaintBoxMouseLeave
          OnMouseMove = CardPaintBoxMouseMove
          OnPaint = CardPaintBoxPaint
        end
      end
      object pnlPlayLift: TPanel
        Tag = 7
        Left = 420
        Top = 42
        Width = 126
        Height = 56
        BevelOuter = bvNone
        Color = clWhite
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 3
        object pbPlayLift: TPaintBox
          Tag = 7
          Left = 0
          Top = 0
          Width = 126
          Height = 56
          Align = alClient
          Cursor = crHandPoint
          OnMouseDown = CardPaintBoxMouseDown
          OnMouseEnter = CardPaintBoxMouseEnter
          OnMouseLeave = CardPaintBoxMouseLeave
          OnMouseMove = CardPaintBoxMouseMove
          OnPaint = CardPaintBoxPaint
        end
      end
      object btnTab1: TButton
        Tag = 0
        Left = 18
        Top = 108
        Width = 170
        Height = 26
        Caption = 'Aba 1 '#8226' Vis'#227'o Geral'
        TabOrder = 4
        OnClick = HandleTabButtonClick
      end
      object btnTab2: TButton
        Tag = 1
        Left = 196
        Top = 108
        Width = 170
        Height = 26
        Caption = 'Aba 2 '#8226' F'#237'sica Spring'
        TabOrder = 5
        OnClick = HandleTabButtonClick
      end
      object btnTab3: TButton
        Tag = 2
        Left = 374
        Top = 108
        Width = 170
        Height = 26
        Caption = 'Aba 3 '#8226' Zero Leaks'
        TabOrder = 6
        OnClick = HandleTabButtonClick
      end
      object pnlTabStage: TPanel
        Left = 18
        Top = 138
        Width = 528
        Height = 60
        BevelOuter = bvNone
        Color = clWhite
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 7
        object pnlTabContent: TPanel
          Tag = 8
          Left = 0
          Top = 0
          Width = 528
          Height = 58
          BevelOuter = bvNone
          Color = clWhite
          DoubleBuffered = True
          ParentBackground = False
          ParentDoubleBuffered = False
          TabOrder = 0
          object pbTabContent: TPaintBox
            Tag = 8
            Left = 0
            Top = 0
            Width = 528
            Height = 58
            Align = alClient
            Cursor = crHandPoint
            OnMouseDown = CardPaintBoxMouseDown
            OnMouseEnter = CardPaintBoxMouseEnter
            OnMouseLeave = CardPaintBoxMouseLeave
            OnMouseMove = CardPaintBoxMouseMove
            OnPaint = CardPaintBoxPaint
          end
        end
      end
    end
    object pnlRaceCard: TPanel
      Left = 18
      Top = 520
      Width = 564
      Height = 256
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      DoubleBuffered = True
      ParentBackground = False
      ParentDoubleBuffered = False
      TabOrder = 2
      object lbRaceTitle: TLabel
        Left = 18
        Top = 12
        Width = 480
        Height = 20
        Caption = 'Corrida ao Vivo '#8226' F'#237'sica de Mola (Spring) vs Curvas Easing'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object pbCurveRace: TPaintBox
        Left = 18
        Top = 38
        Width = 528
        Height = 206
        Cursor = crHandPoint
        OnMouseDown = pbCurveRaceMouseDown
        OnPaint = pbCurveRacePaint
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 92
    Width = 438
    Height = 698
    Anchors = [akLeft, akTop, akBottom]
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    Color = clWhite
    ParentColor = False
    TabOrder = 1
    object gbPresetBeam: TGroupBox
      Left = 14
      Top = 6
      Width = 398
      Height = 286
      Caption = ' Preset Global e BorderBeam '
      TabOrder = 0
      object lbPreset: TLabel
        Left = 14
        Top = 24
        Width = 104
        Height = 15
        Caption = 'Preset de Motion:'
      end
      object lbBeamSpeed: TLabel
        Left = 14
        Top = 76
        Width = 176
        Height = 15
        Caption = 'Dura'#231#227'o BorderBeam: 2400 ms'
      end
      object lbBeamWidth: TLabel
        Left = 14
        Top = 130
        Width = 148
        Height = 15
        Caption = 'Largura do Feixe: 2.8 px'
      end
      object lbBeamLength: TLabel
        Left = 208
        Top = 130
        Width = 152
        Height = 15
        Caption = 'Comprimento: 30%'
      end
      object lbBeamStart: TLabel
        Left = 14
        Top = 188
        Width = 136
        Height = 15
        Caption = 'Cor Inicial (ColorStart):'
      end
      object lbBeamEnd: TLabel
        Left = 208
        Top = 188
        Width = 136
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
        Top = 244
        Width = 368
        Height = 28
        Caption = 'Disparar BorderBeam Burst + Shimmer nos Cart'#245'es'
        TabOrder = 7
        OnClick = btnBeamBurstClick
      end
    end
    object gbEffects: TGroupBox
      Left = 14
      Top = 300
      Width = 398
      Height = 144
      Caption = ' Efeitos de Hover, Clique e Curva '
      TabOrder = 1
      object lbHoverEff: TLabel
        Left = 14
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Efeito Hover:'
      end
      object lbClickEff: TLabel
        Left = 208
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Efeito Clique:'
      end
      object lbCurve: TLabel
        Left = 14
        Top = 78
        Width = 180
        Height = 15
        Caption = 'Curva / Mola (DefaultEase):'
      end
      object cbbHoverEffect: TComboBox
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = LiveConfigChange
        Items.Strings = (
          'heNone (Nenhum)'
          'heLift (Eleva'#231#227'o)'
          'heShimmer (Brilho)'
          'heSpotlight (Holofote)'
          'heBorderBeam (Feixe)'
          'hePulse (Pulso)')
      end
      object cbbClickEffect: TComboBox
        Left = 208
        Top = 42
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
          'ceShake (Tremor)'
          'ceBorderBeamBurst (Burst)')
      end
      object cbbCurve: TComboBox
        Left = 14
        Top = 96
        Width = 368
        Height = 23
        Style = csDropDownList
        TabOrder = 2
        OnChange = LiveConfigChange
        Items.Strings = (
          'Spring: Snappy (0.28s, 0.85)'
          'Spring: Bouncy (0.42s, 0.50)'
          'Spring: Smooth (0.45s, 1.00)'
          'Spring: Gentle (0.65s, 1.08)'
          'Ease: feOutCubic'
          'Ease: feOutBack'
          'Ease: feOutElastic'
          'Ease: feOutBounce')
      end
    end
    object gbActions: TGroupBox
      Left = 14
      Top = 452
      Width = 398
      Height = 142
      Caption = ' A'#231#245'es R'#225'pidas (Control.FluiMotion) '
      TabOrder = 2
      object btnShake: TButton
        Left = 14
        Top = 26
        Width = 86
        Height = 28
        Caption = 'Shake'
        TabOrder = 0
        OnClick = btnShakeClick
      end
      object btnPulse: TButton
        Left = 108
        Top = 26
        Width = 86
        Height = 28
        Caption = 'Pulse'
        TabOrder = 1
        OnClick = btnPulseClick
      end
      object btnBounce: TButton
        Left = 202
        Top = 26
        Width = 86
        Height = 28
        Caption = 'Bounce'
        TabOrder = 2
        OnClick = btnBounceClick
      end
      object btnSlideIn: TButton
        Left = 296
        Top = 26
        Width = 86
        Height = 28
        Caption = 'SlideIn'
        TabOrder = 3
        OnClick = btnSlideInClick
      end
      object btnStartRace: TButton
        Left = 14
        Top = 64
        Width = 368
        Height = 29
        Caption = 'Iniciar Corrida de Curvas (Spring vs Easing)'
        TabOrder = 4
        OnClick = btnStartRaceClick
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
    Left = 396
    Top = 24
  end
  object tmrBeam: TTimer
    Interval = 16
    OnTimer = tmrBeamTimer
    Left = 352
    Top = 24
  end
end
