<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI Motion 4D Logo" width="280">
</p>

<h1 align="center">FluiMotion4D</h1>

<p align="center">
  <strong>Biblioteca declarativa de animações, física analítica de molas (Spring), micro-interações GDI+ e BorderBeam luminoso para Delphi VCL — inspirada no TulipFluentMotion, 100% Pure VCL + GDI+ com zero dependências FMX ou Skia.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%2060fps-blue.svg" alt="GDI+ 60fps">
  <img src="https://img.shields.io/badge/Palette-FLUI-2563EB.svg" alt="Palette FLUI">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 📸 Demonstração

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração Interativa FluiMotion4D com BorderBeam e Física de Mola" width="850">
</p>

---

## 🌟 Destaques e Arquitetura Multi-Unit

O **FluiMotion4D** combina uma engine central de 60fps com **4 componentes registrados na paleta `FLUI` (100% configuráveis pelo Object Inspector, sem precisar escrever código)** e uma API fluente opcional em **7 units organizadas** dentro de `src/`:

- 🧩 **`src\FluiMotion.Controls.pas` (Componentes Visuais & Extender — Zero Código):**
  - **`TFluiMotionCard`:** Card/container real (`csAcceptsControls`) com prévia em Design-Time e propriedades diretas no Object Inspector para `BorderBeam` (`Enabled`, `Trigger`, `DualBeam`, `ColorStart`, `ColorEnd`, `Width`, `Length`, `DurationMs`, `GlowAlpha`), `HoverEffect`, `ClickEffect`, `SpotlightEnabled`, `ShimmerOnHover`/`ShimmerOnClick`, `RippleEnabled`, `SpringPreset` e cabeçalho opcional (`ShowHeader`, `Title`, `Subtitle`, `BadgeText`).
  - **`TFluiMotionButton`:** Botão GDI+ moderno com `Ripple + Shimmer`, `Spotlight`, `BorderBeam` contínuo/hover/burst, `HoverEffect`, `ClickEffect` e acessibilidade de teclado configuráveis exclusivamente nas props.
  - **`TFluiMotionEffect`:** Componente não-visual que se acopla a **qualquer controle VCL nativo** (`TButton`, `TPanel`, `TEdit`, etc.) via propriedade `Target` no Object Inspector, adicionando `HoverEffect` (`heLift`, `hePulse`) e `ClickEffect` (`ceShake`, `cePressBounce`, `cePulse`) sem uma única linha de código.

- 📐 **`src\FluiMotion.Types.pas`:**
  - **31 Curvas de Easing (`TFluiEase` + `TFluiEaseEvaluator`):** `feLinear`, `Quad`, `Cubic`, `Quart`, `Quint`, `Sine`, `Expo`, `Circ`, `Back`, `Elastic` e `Bounce` (In, Out e InOut).
  - **Física Analítica de Mola (`TFluiSpring`):** Solução fechada do oscilador harmônico amortecido (`Solve(AElapsedSec)` com regimes subamortecido, criticamente amortecido e superamortecido) e 5 presets prontos: `Snappy`, `Bouncy`, `Smooth`, `Gentle` e `Stiff`.
  - **Configurações e Constantes:** `WM_FLUI_MOTION_CONFIG = WM_USER + 751`, `TFluiBorderBeamConfig`, `TFluiMotionTrigger`, `TFluiHoverEffect`, `TFluiClickEffect`, `TFluiTransitionDirection` e `TFluiMotionPreset`.
- ✨ **`src\FluiMotion.GDI.pas`:** Renderizadores GDI+ puros com gerenciamento determinístico (zero vazamentos):
  - `TFluiMotionGDI.DrawBorderBeam`: Parametrização exata por comprimento de arco nos 8 segmentos do retângulo arredondado, desenhando feixe luminoso gradiente em 3 camadas (halo externo difuso, aura vibrante e núcleo brilhante com ponta iluminada).
  - `TFluiMotionGDI.DrawClickRipple`: Onda expansiva recortada no caminho do controle com decaimento suave.
  - `TFluiMotionGDI.DrawShimmerSweep`: Varredura luminosa angular com gradiente triangular.
  - `TFluiMotionGDI.DrawCursorSpotlight`: Holofote radial real (`TGPPathGradientBrush`) acompanhando o ponteiro do mouse.
- ⚡ **`src\FluiMotion.Engine.pas`:** Singleton `TFluiMotionEngine` com **um único `TTimer` compartilhado de 16ms (~60fps)** ligado apenas enquanto há trilhas ativas, observador `FreeNotification` que cancela animações automaticamente se um `TForm`/`TControl` for destruído no meio da animação (zero AVs e zero leaks), suporte a fases paralelas e sequenciais, `Delay`, `RepeatCount`, `AutoReverse`, `PauseAll`/`ResumeAll`/`StopAll`, `ReducedMotion` e `SpeedMultiplier`.
- 🔗 **`src\FluiMotion.Builder.pas` & `src\FluiMotion.Helper.pas`:** API fluente baseada em interface `IFluiMotionBuilder` (sem vazamentos de memória) + `TControlHelper` (`Control.FluiMotion`) com ações encadeáveis e atalhos em uma linha (`FluiShake`, `FluiPulse`, `FluiBounce`, `FluiSlideIn`).
- 🎛️ **`src\FluiMotion4D.pas`:** Componente não-visual mestre **`TFluiMotion`**, registrado na paleta **FLUI**, centralizando presets globais, acessibilidade (`ReducedMotion`), broadcast `WM_FLUI_MOTION_CONFIG` e transições de abas (`AnimateTabTransition`).

---

## 📦 Instalação

1. Abra o Delphi IDE (compatível do Delphi XE ao Delphi 12 Athens).
2. Abra o pacote `FluiMotion4D.dpk` localizado na raiz do projeto.
3. No painel **Project Manager**, clique com o botão direito em `FluiMotion4D.bpl`:
   - Selecione **Build** (ou `Shift + F9`).
   - Selecione **Install**.
4. Os componentes **`TFluiMotion`**, **`TFluiMotionCard`**, **`TFluiMotionButton`** e **`TFluiMotionEffect`** serão registrados na paleta de componentes sob a categoria **FLUI**.
5. Adicione a pasta `src` ao **Library Path** do Delphi:
   - Acesse **Tools > Options > Language > Delphi > Library**.
   - Em **Selected Platform** (Win32 / Win64), adicione `...\FluiMotion4D\src` ao campo **Library Path**.

---

## 📋 API Fluente (`Control.FluiMotion`) e Componente `TFluiMotion`

### 🔗 Métodos do Builder Fluente (`IFluiMotionBuilder`)

| Método | Descrição |
| :--- | :--- |
| `.Translate(DX, DY, Ms)` | Desloca o controle relativamente em pixels. |
| `.MoveTo(X, Y, Ms)` | Move o controle até a coordenada exata `(X, Y)`. |
| `.Resize(W, H, Ms)` | Redimensiona `Width` e `Height` suavemente. |
| `.Shake(Amp, Ms)` | Tremor horizontal com amortecimento (ideal para erros de validação, sem drift de posição). |
| `.Pulse(DeltaPx, Ms)` | Pulso de expansão/retração simétrica mantendo o centro original. |
| `.Bounce(HeightPx, Ms)` | Quique vertical elástico retornando à posição base. |
| `.HoverLift(DeltaY, Ms)` | Elevação suave no eixo Y para estados de hover. |
| `.SlideIn(Dir, Dist, Ms)` | Entrada deslizante (`tdFromLeft`, `tdFromRight`, `tdFromTop`, `tdFromBottom`). |
| `.ColorTo(TargetColor, Ms)` | Interpola cor via RTTI (`BackgroundColor`, `ButtonColor` ou `Color`). |
| `.Custom(Ms, OnProgressProc)` | Anima qualquer propriedade ou desenho GDI+ personalizado com callback `AProgress`. |
| `.WithEase(AEase)` / `.WithSpring(ASpring)` | Seleciona uma das 31 curvas de easing ou uma mola analítica `TFluiSpring`. |
| `.Delay(Ms)` / `.RepeatCount(N)` / `.AutoReverse` | Controla atraso inicial, repetições (`-1` = infinito) e reversão automática. |
| `.&Then` / `.OnComplete(Proc)` / `.Start` | Encadeia fases sequenciais, define callback final e inicia a execução. |

### ⚙️ Propriedades e Métodos de `TFluiMotion`

| Membro | Tipo / Assinatura | Padrão / Descrição |
| :--- | :--- | :--- |
| `Enabled` | `Boolean` | `True` — Ativa ou pausa globalmente as animações da engine. |
| `ReducedMotion` | `Boolean` | `False` — Modo de acessibilidade que conclui transições imediatamente sem movimento brusco. |
| `Preset` | `TFluiMotionPreset` | `fmpFluent` (`fmpSubtle`, `fmpFluent`, `fmpBouncy`, `fmpReduced`). |
| `SpeedMultiplier` | `Single` | `1.0` — Multiplicador global de velocidade (`0.2` a `4.0`). |
| `DefaultEase` | `TFluiEase` | `feOutCubic` — Curva padrão utilizada nos gatilhos do componente. |
| `BorderBeamColorStart` / `End` | `TColor` | `$00EB6325` (Blue-600) / `$00ED3A7C` (Violet-600). |
| `AutoPropagate` | `Boolean` | `True` — Propaga `WM_FLUI_MOTION_CONFIG` ao formulário dono ao alterar propriedades. |
| `ApplyMotionConfig(ARoot)` | `procedure` | Atualiza a engine e envia `WM_FLUI_MOTION_CONFIG` à árvore de controles. |
| `TriggerShake` / `Pulse` / `Bounce` / `SlideIn` | `procedure` | Dispara micro-interações padronizadas em qualquer `TControl`. |
| `AnimateTabTransition(APage, AForward)` | `procedure` | Anima a entrada deslizante de páginas e abas. |

---

## 💻 Exemplos de Uso via Código

```pascal
uses
  FluiMotion.Types, FluiMotion.GDI, FluiMotion.Helper, FluiMotion4D;

// 1. Encadeamento fluente com Física de Mola + fase sequencial (&Then)
BtnSalvar.FluiMotion
  .Translate(0, -10, 260).WithSpring(TFluiSpring.Bouncy)
  .&Then
  .Translate(0, 10, 240).WithEase(feOutCubic)
  .OnComplete(
    procedure
    begin
      ShowMessage('Animação concluída!');
    end)
  .Start;

// 2. Micro-interações em uma linha (TControlHelper)
EditSenha.FluiShake(8, 420);
CardDestaque.FluiPulse(6, 340);
PanelConteudo.FluiSlideIn(tdFromRight, 48, 320);

// 3. BorderBeam luminoso dentro do Paint de qualquer controle GDI+
TFluiMotionGDI.DrawBorderBeam(
  LGraphics,
  MakeRect(4, 4, Width - 8, Height - 8),
  12.0,          // Corner radius
  FBeamPhase,    // 0.0 .. 1.0
  FLUI_CYAN,
  FLUI_VIOLET,
  2.8,           // Largura do feixe
  0.30,          // Comprimento (30% do perímetro)
  165            // Intensidade do halo
);
```

---

## 🖥️ Projeto Demo

O aplicativo demonstrativo em [`demo/`](demo/) segue o padrão visual oficial **FLUI** e oferece testes ao vivo:

- **Painel de Controle (`Configurações | Props`):** Preset global, `ReducedMotion`, duração/largura/comprimento e cores do `BorderBeam`, efeitos de Hover e Clique, seletor de curvas/molas e botões de disparo rápido (`Shake`, `Pulse`, `Bounce`, `SlideIn`, `Iniciar Corrida` e `StopAll`).
- **Vitrine Interativa:**
  1. **BorderBeam Luminoso, Spotlight e Shimmer:** Cartão escuro com duplo BorderBeam Neon 60fps, cartão com Cursor Spotlight + BorderBeam Esmeralda/Azul e botões com Click Ripple, Shimmer e BorderBeam Burst.
  2. **Playground de Micro-Interações:** Cartões interativos (`Shake`, `Pulse`, `Bounce`, `Hover Lift`) e alternador de abas com `AnimateTabTransition`.
  3. **Corrida ao Vivo (Spring vs Easing):** Comparação visual lado a lado de `Spring.Snappy`, `Spring.Bouncy` (com overshoot além de 100%), `Spring.Smooth`, `Ease.OutCubic` e `Ease.OutElastic`.

### Compilação via Linha de Comando (Delphi 10.3 Rio)

```bat
call "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat"
brcc32 FluiMotion4D.rc
dcc32 -B -Q -N0build -LEbuild -LNbuild FluiMotion4D.dpk
brcc32 demo\DemoMotion.rc
dcc32 -B -Q -Usrc -Edemo\Win32\Debug -N0demo\Win32\Debug demo\DemoMotion.dpr
```

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** Compatível do Delphi XE ao Delphi 12 Athens (validado em Delphi 10.3 Rio `dcc32 -H+ -W+` com 0 erros, 0 warnings e 0 hints).
- **Framework:** VCL (Visual Component Library).
- **Bibliotecas Requeridas:** `rtl`, `vcl`, `vclimg`, `Winapi.GDIPAPI`, `Winapi.GDIPOBJ` (GDI+ nativo do Windows, zero dependências FMX/Skia).

---

## 📄 Licença

Este projeto é disponibilizado sob a licença **MIT**. Sinta-se livre para usar, estudar, modificar e distribuir em projetos pessoais e comerciais.
