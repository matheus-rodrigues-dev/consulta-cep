unit CEP.Provider.AwesomeAPI;

interface

uses
  CEP.Model.Endereco,
  CEP.Model.Interfaces,
  CEP.Provider.Base,
  System.JSON;

type
  TAwesomeAPIProvider = class(TCEPProviderBase)
  private const
    BASE_URL = 'https://cep.awesomeapi.com.br/json/%s';
  protected
    function MontarURL(const aCEP: string): string; override;
    function ParsearRetorno(const aJSON: TJSONObject; var aEndereco: TEnderecoInfo): Boolean; override;
  public
    function NomeProvedor: string; override;
  end;

implementation

uses
  System.SysUtils;

function TAwesomeAPIProvider.NomeProvedor: string;
begin
  Result := 'AwesomeAPI';
end;

function TAwesomeAPIProvider.MontarURL(const aCEP: string): string;
begin
  Result := Format(BASE_URL, [aCEP]);
end;

function TAwesomeAPIProvider.ParsearRetorno(const aJSON: TJSONObject; var aEndereco: TEnderecoInfo): Boolean;
begin
  aEndereco.CEP        := aJSON.GetValue('cep', EmptyStr);
  aEndereco.Logradouro := aJSON.GetValue('address', EmptyStr);
  aEndereco.Bairro     := aJSON.GetValue('district', EmptyStr);
  aEndereco.Cidade     := aJSON.GetValue('city', EmptyStr);
  aEndereco.UF         := aJSON.GetValue('state', EmptyStr);
  aEndereco.IBGE       := aJSON.GetValue('city_ibge', EmptyStr);
  aEndereco.DDD        := aJSON.GetValue('ddd', EmptyStr);

  Result := True;
end;

end.
