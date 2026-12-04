# 15 · Criar o estúdio, as candidaturas e a gestão de alunos

[Índice da evolução](../README.md) · [Etapa anterior](../14-editor-de-cursos/README.md) · [Etapa seguinte](../16-avaliacoes-e-notas/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 16 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 20 do histórico de demonstração de origem.

## O que muda

Dar ao formador um ponto de entrada para cursos, membros e avaliações. A candidatura liga a conta de aluno ao processo de decisão administrativa.

## Como confirmar

Submete uma candidatura numa conta de teste e verifica o seu estado. Com autorização, abre a lista de membros de um curso.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Evolução da base de dados

Cria as candidaturas a formador.

**Tabelas adicionadas** · `candidaturas_criador`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 15.

~~~powershell
git add -A
git commit -m "Criar o estúdio, as candidaturas e a gestão de alunos"
~~~

## Ficheiros do commit

- Adicionado · backend/src/database/migrations/001_15_candidaturas.sql
- Adicionado · frontend/src/components/InstructorTools/InstructorTools.css
- Adicionado · frontend/src/components/InstructorTools/InstructorTools.jsx
- Adicionado · frontend/src/components/InstructorTools/index.js
- Adicionado · frontend/src/components/StatusPage/StatusPage.css
- Adicionado · frontend/src/components/StatusPage/StatusPage.jsx
- Adicionado · frontend/src/components/StatusPage/index.js
- Adicionado · frontend/src/pages/InstructorApplicationPage/InstructorApplicationPage.css
- Adicionado · frontend/src/pages/InstructorApplicationPage/InstructorApplicationPage.jsx
- Adicionado · frontend/src/pages/InstructorApplicationPage/index.js
- Adicionado · frontend/src/pages/InstructorDashboardPage/InstructorDashboardPage.css
- Adicionado · frontend/src/pages/InstructorDashboardPage/InstructorDashboardPage.jsx
- Adicionado · frontend/src/pages/InstructorDashboardPage/index.js
- Adicionado · frontend/src/pages/InstructorMembersPage/InstructorMembersPage.css
- Adicionado · frontend/src/pages/InstructorMembersPage/InstructorMembersPage.jsx
- Adicionado · frontend/src/pages/InstructorMembersPage/index.js

[Guia relacionado](../guias/api-e-permissoes.md)
