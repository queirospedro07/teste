# 21 · Criar comunidades e controlar o acesso aos canais

[Índice da evolução](../README.md) · [Etapa anterior](../20-painel-e-biblioteca/README.md) · [Etapa seguinte](../22-interface-de-canais/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 6 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 27 do histórico de demonstração de origem.

## O que muda

Associar espaços e canais aos cursos e aplicar regras distintas por membro, formador ou administração. As conversas podem suportar discussão, anúncios, perguntas e projetos.

## Como confirmar

Abre o mesmo canal com e sem acesso e confirma o comportamento da interface e da API.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Evolução da base de dados

Acrescenta espaços, canais, membros, mensagens e anexos. Calcula o número de membros e completa a chave estrangeira do espaço associado ao curso.

**Tabelas adicionadas** · `espacos`, `canais`, `membros_espacos`, `mensagens`, `resolucoes_mensagens`, `mensagem_anexos`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 21.

~~~powershell
git add -A
git commit -m "Criar comunidades e controlar o acesso aos canais"
~~~

## Ficheiros do commit

- Adicionado · backend/src/controllers/space.controller.js
- Adicionado · backend/src/database/migrations/001_21_espacos-canais-e-mensagens.sql
- Adicionado · backend/src/middleware/channelAccess.js
- Adicionado · backend/src/models/space.js
- Adicionado · backend/src/routes/space.routes.js
- Adicionado · backend/src/services/courseCommunity.js

[Guia relacionado](../guias/chamadas-e-comunidade.md)
