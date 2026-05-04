unit CEP.Test.Integracao;

{ Testes de integracao real com as APIs externas.
  Requerem conexao com a internet e podem ser lentos.
  Desative com $DEFINE SKIP_INTEGRATION se necessario. }

interface

uses
  TestFramework,
  CEP.Model.Consulta,
  CEP.Model.Endereco,
  CEP.Provider.Factory;

type
  TTestIntegracao = class(TTestCase)
  private
    FConsulta: TConsultaCEP;
    FEndereco: TEnderecoInfo;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure DeveConsultarCEPValido;
    procedure DeveRetornarFalsoParaCEPInexistente;
    procedure DeveLancarExcecaoParaCEPInvalido;
  end;

implementation

uses
  System.SysUtils;

procedure TTestIntegracao.SetUp;
begin
  FConsulta := TConsultaCEP.Create;
  TCEPProviderFactory.RegistrarProviders(FConsulta);
  FEndereco.Limpar;
end;

procedure TTestIntegracao.TearDown;
begin
  FConsulta.Free;
end;

procedure TTestIntegracao.DeveConsultarCEPValido;
begin
  if not FConsulta.Executar('87511151', FEndereco) then
  begin
    Fail('Nenhum provedor retornou resultado para o CEP 87511-151');
    Exit;
  end;

  CheckEquals('PR', FEndereco.UF);
  CheckNotEquals('', FEndereco.Cidade);
  CheckNotEquals('', FEndereco.Provedor);
end;

procedure TTestIntegracao.DeveRetornarFalsoParaCEPInexistente;
begin
  // CEP composto so de zeros nunca existe
  CheckFalse(FConsulta.Executar('00000000', FEndereco));
end;

procedure TTestIntegracao.DeveLancarExcecaoParaCEPInvalido;
begin
  StartExpectingException(EArgumentException);
  FConsulta.Executar('123', FEndereco);
  StopExpectingException;
end;

initialization
  {$IFNDEF SKIP_INTEGRATION}
  RegisterTest('Integracao', TTestIntegracao.Suite);
  {$ENDIF}

end.
