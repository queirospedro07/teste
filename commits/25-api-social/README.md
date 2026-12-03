# 25 · Disponibilizar perfis, contactos e mensagens na API

[Índice da evolução](../README.md) · [Etapa anterior](../24-sinalizacao-webrtc/README.md) · [Etapa seguinte](../26-perfil-e-definicoes/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 14 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 31 do histórico de demonstração de origem.

## O que muda

Implementar as operações de perfil, seguimento, amizades e mensagens diretas. A API preserva o histórico e envia eventos apenas aos destinatários previstos pelo fluxo.

## Como confirmar

Cria duas contas descartáveis, aceita um pedido de amizade e verifica se uma mensagem direta aparece ao destinatário e no histórico.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Evolução da base de dados

Cria amizades, seguidores e mensagens diretas com referências às contas.

**Tabelas adicionadas** · `amizades`, `seguidores`, `mensagens_diretas`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 25.

~~~powershell
git add -A
git commit -m "Disponibilizar perfis, contactos e mensagens na API"
~~~

## Ficheiros do commit

- Adicionado · backend/src/controllers/conversation.controller.js
- Adicionado · backend/src/controllers/notification.controller.js
- Adicionado · backend/src/controllers/profile.controller.js
- Adicionado · backend/src/controllers/social.controller.js
- Adicionado · backend/src/database/migrations/001_25_perfis-sociais-e-mensagens-diretas.sql
- Adicionado · backend/src/models/conversation.js
- Adicionado · backend/src/models/notification.js
- Adicionado · backend/src/models/profile.js
- Adicionado · backend/src/models/profileSocialLinks.js
- Adicionado · backend/src/models/social.js
- Adicionado · backend/src/routes/conversation.routes.js
- Adicionado · backend/src/routes/notification.routes.js
- Adicionado · backend/src/routes/profile.routes.js
- Adicionado · backend/src/routes/social.routes.js

[Guia relacionado](../guias/api-e-permissoes.md)
