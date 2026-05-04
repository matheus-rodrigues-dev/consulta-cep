# Consulta CEP

Aplicação desktop Windows em Delphi VCL para consulta de endereços a partir de CEPs brasileiros. Utiliza três provedores de API com fallback automático: ViaCEP → ApiCEP → AwesomeAPI.

**Requisitos:** Delphi com suporte a `System.Net.HttpClient` · conexão à internet

## Build

Abra `src/ConsultaCEP.dproj` no Delphi IDE e compile. O executável é gerado em `bin\Win32\Debug\ConsultaCEP.exe`.

## Testes

Compile e execute `test/ConsultaCEP.Test.dproj`. Para desabilitar os testes de integração (chamadas reais às APIs), adicione `{$DEFINE SKIP_INTEGRATION}` em `CEP.Test.Integracao.pas`.

## Documentação

- [Manual do Usuário](docs/manual-usuario.md)
- [Documentação Técnica](docs/documentacao-tecnica.md)
