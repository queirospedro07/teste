# 08 · Definir acesso, publicação e progressão dos cursos

[Índice da evolução](../README.md) · [Etapa anterior](../07-recuperacao-em-preparacao/README.md) · [Etapa seguinte](../09-identidade-e-navegacao/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 7 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 12 do histórico de demonstração de origem.

## O que muda

Separar a leitura do catálogo do acesso a conteúdo inscrito, identificar aulas bloqueadas e aplicar regras de conclusão. A publicação segue revisão administrativa.

## Como confirmar

Compara um curso de navegação livre com um sequencial. Verifica que a conclusão de uma avaliação depende da aprovação exigida.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Evolução da base de dados

Cria o catálogo com categorias referenciadas, valores monetários exatos, documentos com conteúdo binário e progresso calculado a partir das aulas concluídas. O progresso importado tem uma relação própria.

**Tabelas adicionadas** · `categorias`, `cursos`, `modulos_curso`, `aulas`, `inscricoes`, `progresso_aulas`, `inscricao_progresso_importado`, `curso_textos`, `curso_documentos`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 08.

~~~powershell
git add -A
git commit -m "Definir acesso, publicação e progressão dos cursos"
~~~

## Ficheiros do commit

- Adicionado · backend/src/database/migrations/001_08_cursos-e-inscricoes.sql
- Adicionado · backend/src/services/courseAccess.js
- Adicionado · backend/src/services/coursePricing.js
- Adicionado · backend/src/services/coursePublishing.js
- Adicionado · backend/src/services/progress.js
- Adicionado · backend/src/utils/courseCategories.js
- Adicionado · backend/src/validation/content.js

[Guia relacionado](../guias/aprendizagem.md)
