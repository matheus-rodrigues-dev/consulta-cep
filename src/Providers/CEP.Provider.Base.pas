unit CEP.Provider.Base;

interface

uses
  CEP.Model.Endereco,
  CEP.Model.Interfaces,
  System.JSON;

type
  TCEPProviderBase = class abstract(TInterfacedObject, ICEPProvider)
  private const
    TIMEOUT_MS = 5000;
  public
    function Consultar(const aCEP: string; var aEndereco: TEnderecoInfo): Boolean;
    function NomeProvedor: string; virtual; abstract;
  protected
    function MontarURL(const aCEP: string): string; virtual; abstract;
    function ParsearRetorno(const aJSON: TJSONObject; var aEndereco: TEnderecoInfo): Boolean; virtual; abstract;
  end;

implementation

uses
  System.Net.HttpClient;

function TCEPProviderBase.Consultar(const aCEP: string; var aEndereco: TEnderecoInfo): Boolean;
var
  Client: THTTPClient;
  Response: IHTTPResponse;
  JSON: TJSONObject;
begin
  Result := False;

  Client := THTTPClient.Create;
  try
    Client.ConnectionTimeout := TIMEOUT_MS;
    Client.ResponseTimeout   := TIMEOUT_MS;

    Response := Client.Get(MontarURL(aCEP));

    if Response.StatusCode <> 200 then
      Exit;

    JSON := TJSONObject.ParseJSONValue(Response.ContentAsString) as TJSONObject;
    if not Assigned(JSON) then
      Exit;

    try
      Result := ParsearRetorno(JSON, aEndereco);
    finally
      JSON.Free;
    end;
  finally
    Client.Free;
  end;
end;

end.
