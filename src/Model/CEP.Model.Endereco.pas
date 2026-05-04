unit CEP.Model.Endereco;

interface

uses
  SysUtils;

type
  TEnderecoInfo = record
    CEP: string;
    Logradouro: string;
    Complemento: string;
    Bairro: string;
    Cidade: string;
    UF: string;
    IBGE: string;
    DDD: string;
    Provedor: string;
    procedure Limpar;
  end;

implementation

procedure TEnderecoInfo.Limpar;
begin
  CEP         := EmptyStr;
  Logradouro  := EmptyStr;
  Complemento := EmptyStr;
  Bairro      := EmptyStr;
  Cidade      := EmptyStr;
  UF          := EmptyStr;
  IBGE        := EmptyStr;
  DDD         := EmptyStr;
  Provedor    := EmptyStr;
end;

end.
