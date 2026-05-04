unit CEP.Test.Mock.Provider;

interface

uses
  CEP.Model.Endereco,
  CEP.Model.Interfaces;

type
  TMockProvider = class(TInterfacedObject, ICEPProvider)
  private
    FNome: string;
    FDeveRetornarSucesso: Boolean;
    FEnderecoPadrao: TEnderecoInfo;
  public
    constructor Create(const aNome: string; aDeveRetornarSucesso: Boolean);
    procedure DefinirEndereco(const aEndereco: TEnderecoInfo);
    function Consultar(const aCEP: string; var aEndereco: TEnderecoInfo): Boolean;
    function NomeProvedor: string;
  end;

  TMockProviderComExcecao = class(TInterfacedObject, ICEPProvider)
  public
    function Consultar(const aCEP: string; var aEndereco: TEnderecoInfo): Boolean;
    function NomeProvedor: string;
  end;

implementation

uses
  System.SysUtils;

constructor TMockProvider.Create(const aNome: string; aDeveRetornarSucesso: Boolean);
begin
  FNome := aNome;
  FDeveRetornarSucesso := aDeveRetornarSucesso;
  FEnderecoPadrao.Limpar;
end;

procedure TMockProvider.DefinirEndereco(const aEndereco: TEnderecoInfo);
begin
  FEnderecoPadrao := aEndereco;
end;

function TMockProvider.Consultar(const aCEP: string; var aEndereco: TEnderecoInfo): Boolean;
begin
  Result := FDeveRetornarSucesso;
  if Result then
    aEndereco := FEnderecoPadrao;
end;

function TMockProvider.NomeProvedor: string;
begin
  Result := FNome;
end;

function TMockProviderComExcecao.Consultar(const aCEP: string; var aEndereco: TEnderecoInfo): Boolean;
begin
  raise Exception.Create('Erro simulado de rede');
end;

function TMockProviderComExcecao.NomeProvedor: string;
begin
  Result := 'MockComExcecao';
end;

end.
