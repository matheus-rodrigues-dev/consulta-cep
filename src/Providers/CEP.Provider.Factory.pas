unit CEP.Provider.Factory;

interface

uses
  CEP.Model.Interfaces,
  CEP.Model.Consulta;

type
  TCEPProviderFactory = class
  public
    class procedure RegistrarProviders(const aConsulta: TConsultaCEP);
  end;

implementation

uses
  CEP.Provider.ViaCEP,
  CEP.Provider.ApiCEP,
  CEP.Provider.AwesomeAPI;

class procedure TCEPProviderFactory.RegistrarProviders(const aConsulta: TConsultaCEP);
begin
  aConsulta.RegistrarProvedor(TViaCEPProvider.Create);
  aConsulta.RegistrarProvedor(TApiCEPProvider.Create);
  aConsulta.RegistrarProvedor(TAwesomeAPIProvider.Create);
end;

end.
