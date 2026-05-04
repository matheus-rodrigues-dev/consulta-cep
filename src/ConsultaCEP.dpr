program ConsultaCEP;

uses
  Vcl.Forms,
  FrmPrincipal in 'View\FrmPrincipal.pas'; {FormPrincipal}

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmPrincipal, FormPrincipal);
  Application.Run;
end.
