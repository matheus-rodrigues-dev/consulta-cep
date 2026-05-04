unit CEP.Provider.ViaCEP;

interface

uses
  CEP.Model.Endereco,
  CEP.Model.Interfaces,
  CEP.Provider.Base,
  System.JSON;

type
  TViaCEPProvider = class(TCEPProviderBase)
  private const
    BASE_URL = 'https://viacep.com.br/ws/%s/json/';
  protected
    function MontarURL(const aCEP: string): string; override;
    function ParsearRetorno(const aJSON: TJSONObject; var aEndereco: TEnderecoInfo): Boolean; override;
  public
    function NomeProvedor: string; override;
  end;

implementation

uses
  System.SysUtils;

function TViaCEPProvider.NomeProvedor: string;
begin
  Result := 'ViaCEP';
end;

function TViaCEPProvider.MontarURL(const aCEP: string): string;
begin
  Result := Format(BASE_URL, [aCEP]);
end;

function TViaCEPProvider.ParsearRetorno(const aJSON: TJSONObject; var aEndereco: TEnderecoInfo): Boolean;
begin
  Result := False;

  // ViaCEP sinaliza CEP não encontrado com {"erro": true}
  if aJSON.GetValue('erro') <> nil then
    Exit;

  aEndereco.CEP         := aJSON.GetValue('cep', EmptyStr);
  aEndereco.Logradouro  := aJSON.GetValue('logradouro', EmptyStr);
  aEndereco.Complemento := aJSON.GetValue('complemento', EmptyStr);
  aEndereco.Bairro      := aJSON.GetValue('bairro', EmptyStr);
  aEndereco.Cidade      := aJSON.GetValue('localidade', EmptyStr);
  aEndereco.UF          := aJSON.GetValue('uf', EmptyStr);
  aEndereco.IBGE        := aJSON.GetValue('ibge', EmptyStr);
  aEndereco.DDD         := aJSON.GetValue('ddd', EmptyStr);

  Result := True;
end;

end.
