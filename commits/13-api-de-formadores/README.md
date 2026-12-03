# 13 · Implementar a gestão de cursos e alunos

[Índice da evolução](../README.md) · [Etapa anterior](../12-catalogo-e-inscricao/README.md) · [Etapa seguinte](../14-editor-de-cursos/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 5 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 18 do histórico de demonstração de origem.

## O que muda

Permitir a criação e manutenção de cursos, inscrições, colaboradores e membros. A API verifica o papel e a relação do utilizador com o curso.

## Como confirmar

Compara a resposta para um aluno, o formador proprietário e um formador sem relação com o curso.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Evolução da base de dados

Liga contas colaboradoras aos cursos.

**Tabelas adicionadas** · `colaboradores_curso`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 13.

~~~powershell
git add -A
git commit -m "Implementar a gestão de cursos e alunos"
~~~

## Ficheiros do commit

- Adicionado · backend/src/controllers/instructor.controller.js
- Adicionado · backend/src/database/migrations/001_13_colaboradores.sql
- Adicionado · backend/src/models/instructor.js
- Adicionado · backend/src/routes/instructor.routes.js
- Adicionado · backend/src/services/quizDefinition.js

[Guia relacionado](../guias/api-e-permissoes.md)
