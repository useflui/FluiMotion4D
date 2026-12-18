program DemoMotion;

uses
  Vcl.Forms,
  UFormDemo in 'UFormDemo.pas' {FormDemo};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FluiMotion4D - Animações, Molas e BorderBeam VCL';
  Application.CreateForm(TFormDemo, FormDemo);
  Application.Run;
end.
