# 16 · Guardar questionários, projetos e notas pessoais

[Índice da evolução](../README.md) · [Etapa anterior](../15-estudio-do-formador/README.md) · [Etapa seguinte](../17-leitor-e-recursos/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 11 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 21, 22 do histórico de demonstração de origem.

## O que muda

Persistir tentativas de questionário, submissões de projeto e notas por aula. A avaliação pode envolver classificação automática e revisão do formador. As notas são pessoais.

## Como confirmar

Submete respostas numa base de teste, consulta a tentativa e confirma que uma nota de uma conta não aparece na sessão de outra.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Evolução da base de dados

Cria o modelo relacional de questionários e respostas, com linhas para perguntas, opções, palavras-chave e escolhas. Inclui entregas de projetos por link e notas privadas.

**Tabelas adicionadas** · `submissoes_questionario`, `submissoes_projeto`, `questionarios`, `perguntas_quiz`, `pergunta_opcoes`, `pergunta_palavras_chave`, `notas`, `respostas_questionario`, `resposta_opcoes`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 16.

~~~powershell
git add -A
git commit -m "Guardar questionários, projetos e notas pessoais"
~~~

## Ficheiros do commit

- Adicionado · backend/src/controllers/notes.controller.js
- Adicionado · backend/src/controllers/project.controller.js
- Adicionado · backend/src/controllers/quiz.controller.js
- Adicionado · backend/src/database/migrations/001_16_questionarios-projetos-e-notas.sql
- Adicionado · backend/src/models/notes.js
- Adicionado · backend/src/models/project.js
- Adicionado · backend/src/models/quiz.js
- Adicionado · backend/src/routes/notes.routes.js
- Adicionado · backend/src/routes/project.routes.js
- Adicionado · backend/src/routes/quiz.routes.js
- Adicionado · backend/src/services/reviews.js

[Guia relacionado](../guias/aprendizagem.md)
