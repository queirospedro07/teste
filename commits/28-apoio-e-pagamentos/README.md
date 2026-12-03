# 28 · Integrar apoio e pagamentos simulados

[Índice da evolução](../README.md) · [Etapa anterior](../27-administracao/README.md) · [Etapa seguinte](../29-paginas-publicas/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 9 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 34 do histórico de demonstração de origem.

## O que muda

Acrescenta pagamentos simulados com valores exatos, moeda de três letras e referências a utilizadores e cursos.

## Como confirmar

Confirma a consulta de perguntas frequentes e verifica os tipos de montante e moeda na tabela de simulações.

## Origem dos ficheiros e comandos

O SQL desta etapa cria a tabela e as respetivas chaves. A API integra os métodos de apoio e simulação.

## Evolução da base de dados

Acrescenta pagamentos simulados com valores exatos, moeda de três letras e referências a utilizadores e cursos.

**Tabelas adicionadas** · `simulacoes_pagamento`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 28.

~~~powershell
git add -A
git commit -m "Integrar apoio e pagamentos simulados"
~~~

## Ficheiros do commit

- Adicionado · backend/src/content/frequentlyAskedQuestions.js
- Adicionado · backend/src/controllers/help.controller.js
- Adicionado · backend/src/controllers/payment.controller.js
- Adicionado · backend/src/database/migrations/001_28_pagamentos-simulados.sql
- Adicionado · backend/src/routes/help.routes.js
- Adicionado · backend/src/routes/payment.routes.js
- Adicionado · backend/src/services/payments.js
- Adicionado · backend/src/utils/asyncCollections.js
- Adicionado · backend/src/utils/fieldCompatibility.js

[Guia relacionado](../guias/publicacao-e-testes.md)
