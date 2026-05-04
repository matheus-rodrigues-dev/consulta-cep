unit CEP.Test.Consulta;

interface

uses
  TestFramework,
  CEP.Model.Consulta,
  CEP.Model.Endereco,
  CEP.Test.Mock.Provider;

type
  TTestConsultaCEP = class(TTestCase)
  private
    FConsulta: TConsultaCEP;
    FEndereco: TEnderecoInfo;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure DeveRetornarVerdadeiroQuandoProvedorTerSucesso;
    procedure DevePreencherNomeDoProvedorNoEndereco;
    procedure DeveRetornarFalsoQuandoNenhumProvedorTerSucesso;
    procedure DeveTentarSegundoProvedorQuandoPrimeiroFalhar;
    procedure DeveLancarExcecaoParaCEPMenorQue8Digitos;
    procedure DeveLancarExcecaoParaCEPMaiorQue8Digitos;
    procedure DeveLancarExcecaoParaCEPVazio;
    procedure DeveNormalizarCEPComHifen;
    procedure DeveNormalizarCEPComEspacos;
    procedure DevePularProvedorQueGeraExcecaoETentarProximo;
    procedure DeveRetornarFalsoSemNenhumProvedorRegistrado;
    procedure DeveLimparEnderecoAntesDeConsultar;
  end;

implementation

uses
  SysUtils;

procedure TTestConsultaCEP.SetUp;
begin
  FConsulta := TConsultaCEP.Create;
  FEndereco.Limpar;
end;

procedure TTestConsultaCEP.TearDown;
begin
  FConsulta.Free;
end;

procedure TTestConsultaCEP.DeveRetornarVerdadeiroQuandoProvedorTerSucesso;
begin
  FConsulta.RegistrarProvedor(TMockProvider.Create('Mock', True));
  CheckTrue(FConsulta.Executar('87511151', FEndereco));
end;

procedure TTestConsultaCEP.DevePreencherNomeDoProvedorNoEndereco;
var
  Mock: TMockProvider;
begin
  Mock := TMockProvider.Create('ViaCEP', True);
  FConsulta.RegistrarProvedor(Mock);
  FConsulta.Executar('87511151', FEndereco);
  CheckEquals('ViaCEP', FEndereco.Provedor);
end;

procedure TTestConsultaCEP.DeveRetornarFalsoQuandoNenhumProvedorTerSucesso;
begin
  FConsulta.RegistrarProvedor(TMockProvider.Create('Mock1', False));
  FConsulta.RegistrarProvedor(TMockProvider.Create('Mock2', False));
  CheckFalse(FConsulta.Executar('87511151', FEndereco));
end;

procedure TTestConsultaCEP.DeveTentarSegundoProvedorQuandoPrimeiroFalhar;
var
  Endereco: TEnderecoInfo;
begin
  Endereco.Limpar;
  Endereco.Cidade := 'Umuarama';

  FConsulta.RegistrarProvedor(TMockProvider.Create('Falhou', False));

  var MockSucesso := TMockProvider.Create('Segundo', True);
  MockSucesso.DefinirEndereco(Endereco);
  FConsulta.RegistrarProvedor(MockSucesso);

  CheckTrue(FConsulta.Executar('87511151', FEndereco));
  CheckEquals('Segundo', FEndereco.Provedor);
  CheckEquals('Umuarama', FEndereco.Cidade);
end;

procedure TTestConsultaCEP.DeveLancarExcecaoParaCEPMenorQue8Digitos;
begin
  FConsulta.RegistrarProvedor(TMockProvider.Create('Mock', True));
  StartExpectingException(EArgumentException);
  FConsulta.Executar('0100100', FEndereco);
  StopExpectingException;
end;

procedure TTestConsultaCEP.DeveLancarExcecaoParaCEPMaiorQue8Digitos;
begin
  FConsulta.RegistrarProvedor(TMockProvider.Create('Mock', True));
  StartExpectingException(EArgumentException);
  FConsulta.Executar('010010000', FEndereco);
  StopExpectingException;
end;

procedure TTestConsultaCEP.DeveLancarExcecaoParaCEPVazio;
begin
  FConsulta.RegistrarProvedor(TMockProvider.Create('Mock', True));
  StartExpectingException(EArgumentException);
  FConsulta.Executar('', FEndereco);
  StopExpectingException;
end;

procedure TTestConsultaCEP.DeveNormalizarCEPComHifen;
begin
  FConsulta.RegistrarProvedor(TMockProvider.Create('Mock', True));
  CheckTrue(FConsulta.Executar('87511-151', FEndereco));
end;

procedure TTestConsultaCEP.DeveNormalizarCEPComEspacos;
begin
  FConsulta.RegistrarProvedor(TMockProvider.Create('Mock', True));
  CheckTrue(FConsulta.Executar('8 7 5 1 1 1 5 1', FEndereco));
end;

procedure TTestConsultaCEP.DevePularProvedorQueGeraExcecaoETentarProximo;
begin
  FConsulta.RegistrarProvedor(TMockProviderComExcecao.Create);
  FConsulta.RegistrarProvedor(TMockProvider.Create('Backup', True));
  CheckTrue(FConsulta.Executar('87511151', FEndereco));
  CheckEquals('Backup', FEndereco.Provedor);
end;

procedure TTestConsultaCEP.DeveRetornarFalsoSemNenhumProvedorRegistrado;
begin
  CheckFalse(FConsulta.Executar('87511151', FEndereco));
end;

procedure TTestConsultaCEP.DeveLimparEnderecoAntesDeConsultar;
begin
  FEndereco.Cidade := 'ValorAntigo';
  FConsulta.RegistrarProvedor(TMockProvider.Create('Mock', False));
  FConsulta.Executar('87511151', FEndereco);
  CheckEquals('', FEndereco.Cidade);
end;

initialization
  RegisterTest(TTestConsultaCEP.Suite);

end.
