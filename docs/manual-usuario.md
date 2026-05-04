# Manual do Usuário — Consulta CEP

O **Consulta CEP** é um aplicativo Windows para buscar o endereço completo de qualquer CEP brasileiro.

**Requisitos:** Windows 7 ou superior com conexão à internet.

---

## Como usar

1. Digite os 8 dígitos do CEP no campo **CEP** (com ou sem hífen)
2. Clique em **Consultar**
3. O endereço é exibido nos campos abaixo: logradouro, complemento, bairro, cidade, UF, IBGE e DDD

O botão **Consultar** só fica ativo com exatamente 8 dígitos. Durante a consulta, o campo e o botão ficam desabilitados até o resultado chegar.

Uma linha em itálico abaixo dos campos indica qual serviço respondeu a consulta.

---

## Mensagens de status

| Cor | Significado |
|-----|-------------|
| Verde | CEP encontrado com sucesso |
| Vermelho | CEP não encontrado ou erro |
| Cinza | Aguardando ou processando |

---

## Situações comuns

**CEP não encontrado** — verifique se o número está correto e tente novamente.

**Campos em branco** — alguns CEPs (grande entrega, POBox) retornam dados parciais; é comportamento normal.

**Demora na resposta** — o programa tenta até 3 serviços automaticamente. Se todos estiverem lentos, pode levar alguns segundos a mais.
