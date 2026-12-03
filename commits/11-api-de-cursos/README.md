# 11 · Criar o catálogo e as inscrições na API

[Índice da evolução](../README.md) · [Etapa anterior](../10-pesquisa-e-notificacoes/README.md) · [Etapa seguinte](../12-catalogo-e-inscricao/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 4 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 15 do histórico de demonstração de origem.

## O que muda

Expor listagem, detalhe, colegas, inscrições e ações de aprendizagem. Distinguir os dados públicos do curso dos dados disponíveis para um aluno inscrito.

## Como confirmar

Consulta o mesmo curso sem sessão e com uma conta inscrita. No segundo caso, confirma o progresso individual.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Evolução da base de dados

Acrescenta avaliações de curso e liga-as a contas e cursos com uma classificação válida.

**Tabelas adicionadas** · `avaliacoes`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 11.

~~~powershell
git add -A
git commit -m "Criar o catálogo e as inscrições na API"
~~~

## Ficheiros do commit

- Adicionado · backend/src/controllers/course.controller.js
- Adicionado · backend/src/database/migrations/001_11_avaliacoes-de-curso.sql
- Adicionado · backend/src/models/course.js
- Adicionado · backend/src/routes/course.routes.js

[Guia relacionado](../guias/api-e-permissoes.md)
