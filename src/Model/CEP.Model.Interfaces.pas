unit CEP.Model.Interfaces;

interface

uses
  CEP.Model.Endereco;

type
  ICEPProvider = interface
    ['{4A2F8B1C-3E7D-4F9A-B2C5-8D6E1F0A3B4C}']
    function Consultar(const aCEP: string; var aEndereco: TEnderecoInfo): Boolean;
    function NomeProvedor: string;
  end;


implementation

end.
