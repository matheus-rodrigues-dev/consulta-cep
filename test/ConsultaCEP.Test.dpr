program ConsultaCEP.Test;

uses
  Vcl.Forms,
  TestFramework,
  GUITestRunner,
  CEP.Test.Mock.Provider in 'Mock\CEP.Test.Mock.Provider.pas',
  CEP.Test.Consulta in 'Unit\CEP.Test.Consulta.pas',
  CEP.Test.Integracao in 'Unit\CEP.Test.Integracao.pas';

{$R *.res}

begin
  Application.Initialize;
  GUITestRunner.RunRegisteredTests;
end.
