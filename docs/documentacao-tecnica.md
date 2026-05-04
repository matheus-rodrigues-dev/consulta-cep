# Documentação Técnica — Consulta CEP

Aplicação desktop Windows em **Delphi VCL** que consulta endereços a partir de CEPs brasileiros. Utiliza três provedores de API com fallback automático (ViaCEP → ApiCEP → AwesomeAPI).

**Stack:** Delphi / VCL · `System.Net.HttpClient` · `System.JSON` · `System.Threading` · DUnit · Win32/Win64

---

## Arquitetura

Três camadas com separação clara de responsabilidades:

- **View** (`FrmPrincipal`) — captura o CEP, dispara a consulta em `TTask.Run` e atualiza a UI via `TThread.Synchronize`
- **Model** (`TConsultaCEP`) — normaliza e valida o CEP, itera pelos provedores registrados com fallback silencioso
- **Providers** — cada provedor herda de `TCEPProviderBase`, que faz o HTTP com timeout de 5s; a subclasse implementa apenas a URL e o parsing do JSON

**Padrões utilizados:** Strategy (`ICEPProvider`), Template Method (`TCEPProviderBase`), Factory (`TCEPProviderFactory`), Chain of Responsibility (loop de fallback).

---

## Provedores

| Prioridade | Provedor | Endpoint | Sinal de erro |
|-----------|----------|----------|---------------|
| 1 | ViaCEP | `https://viacep.com.br/ws/{CEP}/json/` | JSON `{"erro": true}` |
| 2 | ApiCEP | `https://cdn.apicep.com/file/apicep/{XXXXX-XXX}.json` | campo `status ≠ 200` |
| 3 | AwesomeAPI | `https://cep.awesomeapi.com.br/json/{CEP}` | HTTP 404 |

O CEP é formatado com hífen apenas para o ApiCEP; os demais recebem 8 dígitos sem hífen.

---

## Tratamento de Erros

| Cenário | Comportamento |
|---------|---------------|
| CEP com ≠ 8 dígitos | `EArgumentException` antes de chamar qualquer provedor |
| HTTP status ≠ 200 | Provedor retorna `False`; tenta o próximo |
| Timeout (> 5s) | Exceção capturada; tenta o próximo |
| Todos os provedores falham | `Executar` retorna `False`; UI exibe erro em vermelho |

---

## Testes

Execute `ConsultaCEP.Test.exe`. O DUnit exibe os resultados em janela.

| Suite | Casos |
|-------|-------|
| Orquestrador (`CEP.Test.Consulta.pas`) | 13 |
| Integração live (`CEP.Test.Integracao.pas`) | 3 |

Para desabilitar os testes de integração em ambientes sem internet, adicione `{$DEFINE SKIP_INTEGRATION}` em `CEP.Test.Integracao.pas`.

---

## Como adicionar um novo provedor

1. Crie `src/Providers/CEP.Provider.NomeNovo.pas` herdando de `TCEPProviderBase`
2. Implemente `MontarURL`, `ParsearRetorno` e `NomeProvedor`
3. Registre em `CEP.Provider.Factory.pas` com `AConsulta.RegistrarProvedor(TNomeNovoProvider.Create)`
