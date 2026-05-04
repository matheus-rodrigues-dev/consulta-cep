unit CEP.Provider.ApiCEP;

interface

uses
  CEP.Model.Endereco,
  CEP.Model.Interfaces,
  CEP.Provider.Base,
  System.JSON;

type
  TApiCEPProvider = class(TCEPProviderBase)
  private const
    // ApiCEP exige o CEP formatado: XXXXX-XXX
    BASE_URL = 'https://cdn.apicep.com/file/apicep/%s.json';
  protected
    function MontarURL(const aCEP: string): string; override;
    function ParsearRetorno(const aJSON: TJSONObject; var aEndereco: TEnderecoInfo): Boolean; override;
  public
    function NomeProvedor: string; override;
  end;

implementation

uses
  System.SysUtils,
  System.MaskUtils;

function TApiCEPProvider.NomeProvedor: string;
begin
  Result := 'ApiCEP';
end;

function TApiCEPProvider.MontarURL(const aCEP: string): string;
var
  CEPFormatado: string;
begin
  // "01001000" → "01001-000"
  CEPFormatado := FormatMaskText('00000\-000;0', aCEP);
  Result := Format(BASE_URL, [CEPFormatado]);
end;

function TApiCEPProvider.ParsearRetorno(const aJSON: TJSONObject; var aEndereco: TEnderecoInfo): Boolean;
begin
  Result := False;

  // ApiCEP sinaliza falha com status <> 200 dentro do payload
  if aJSON.GetValue<Integer>('status', 0) <> 200 then
    Exit;

  aEndereco.CEP        := aJSON.GetValue('code', EmptyStr);
  aEndereco.Logradouro := aJSON.GetValue('address', EmptyStr);
  aEndereco.Bairro     := aJSON.GetValue('district', EmptyStr);
  aEndereco.Cidade     := aJSON.GetValue('city', EmptyStr);
  aEndereco.UF         := aJSON.GetValue('state', EmptyStr);

  Result := True;
end;

end.
