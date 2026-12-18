unit FluiMotion.Helper;

interface

uses
  Vcl.Controls,
  FluiMotion.Types,
  FluiMotion.Engine,
  FluiMotion.Builder;

type
  TFluiMotionControlHelper = class helper for TControl
  public
    function FluiMotion: IFluiMotionBuilder;
    procedure FluiShake(AAmplitude: Integer = 8; ADurationMs: Integer = 420);
    procedure FluiPulse(ADeltaPx: Integer = 6; ADurationMs: Integer = 340);
    procedure FluiBounce(AHeightPx: Integer = 14; ADurationMs: Integer = 480);
    procedure FluiSlideIn(ADir: TFluiTransitionDirection = tdFromLeft;
      ADistance: Integer = 36; ADurationMs: Integer = 320);
    procedure FluiStopMotion;
  end;

implementation

{ TFluiMotionControlHelper }

function TFluiMotionControlHelper.FluiMotion: IFluiMotionBuilder;
begin
  Result := TFluiMotionBuilder.Create(Self);
end;

procedure TFluiMotionControlHelper.FluiShake(AAmplitude, ADurationMs: Integer);
begin
  FluiMotion.Shake(AAmplitude, ADurationMs).Start;
end;

procedure TFluiMotionControlHelper.FluiPulse(ADeltaPx, ADurationMs: Integer);
begin
  FluiMotion.Pulse(ADeltaPx, ADurationMs).Start;
end;

procedure TFluiMotionControlHelper.FluiBounce(AHeightPx, ADurationMs: Integer);
begin
  FluiMotion.Bounce(AHeightPx, ADurationMs).Start;
end;

procedure TFluiMotionControlHelper.FluiSlideIn(ADir: TFluiTransitionDirection;
  ADistance, ADurationMs: Integer);
begin
  FluiMotion.SlideIn(ADir, ADistance, ADurationMs).Start;
end;

procedure TFluiMotionControlHelper.FluiStopMotion;
begin
  TFluiMotionEngine.Instance.StopTarget(Self);
end;

end.
