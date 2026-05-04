unit CEP.Model.Consulta;

interface

uses
  System.Generics.Collections,
  CEP.Model.Endereco,
  CEP.Model.Interfaces;

type
  TConsultaCEP = class
  private
    FProviders: TList<ICEPProvider>;
    function NormalizarCEP(const aCEP: string): string;
    function ValidarCEP(const aCEP: string): Boolean;
  public
    constructor Create;
    destructor Destroy; override;
    procedure RegistrarProvedor(const aProvider: ICEPProvider);
    function Executar(const aCEP: string; var aEndereco: TEnderecoInfo): Boolean;
  end;

implementation

uses
  System.SysUtils, System.Character;

constructor TConsultaCEP.Create;
begin
  FProviders := TList<ICEPProvider>.Create;
end;

destructor TConsultaCEP.Destroy;
begin
  FProviders.Free;
  inherited;
end;

procedure TConsultaCEP.RegistrarProvedor(const aProvider: ICEPProvider);
begin
  FProviders.Add(aProvider);
end;

function TConsultaCEP.NormalizarCEP(const aCEP: string): string;
var
  C: Char;
begin
  Result := EmptyStr;

  for C in aCEP do
    if C.IsDigit then
      Result := Result + C;
end;

function TConsultaCEP.ValidarCEP(const aCEP: string): Boolean;
begin
  Result := Length(aCEP) = 8;
end;

function TConsultaCEP.Executar(const aCEP: string; var aEndereco: TEnderecoInfo): Boolean;
var
  CEPLimpo: string;
  Provider: ICEPProvider;
begin
  Result := False;

  aEndereco.Limpar;

  CEPLimpo := NormalizarCEP(aCEP);
  if not ValidarCEP(CEPLimpo) then
    raise EArgumentException.Create('CEP inválido. Informe exatamente 8 dígitos.');

  for Provider in FProviders do
  begin
    try
      if Provider.Consultar(CEPLimpo, aEndereco) then
      begin
        aEndereco.Provedor := Provider.NomeProvedor;
        Exit(True);
      end;
    except
      // falha no provedor; tenta o próximo
    end;
  end;
end;

end.
