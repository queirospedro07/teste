# 05 · Implementar contas, sessões e confirmação de email

[Índice da evolução](../README.md) · [Etapa anterior](../04-migracoes-e-progressao/README.md) · [Etapa seguinte](../06-formularios-de-acesso/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 17 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 08, 09 do histórico de demonstração de origem.

## O que muda

Acrescenta a API de contas e sessões e o envio do código de confirmação por SMTP. O código tem validade de 15 minutos e é consumido quando a conta é criada.

## Como confirmar

Configura o SMTP em `backend/.env` com as variáveis de `backend/.env.example`. Quando tiveres o arranque integrado da [etapa 32](../32-arranque-no-windows/README.md), confirma que a API exige um código válido antes de criar a conta.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Evolução da base de dados

Guarda códigos de confirmação com prazo e limite de tentativas. A API cria a conta depois da confirmação.

**Tabelas adicionadas** · `confirmacoes_email`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 05.

~~~powershell
git add -A
git commit -m "Implementar contas, sessões e confirmação de email"
~~~

## Ficheiros do commit

- Alterado · backend/.env.example
- Adicionado · backend/src/config/email.js
- Adicionado · backend/src/config/production.js
- Adicionado · backend/src/config/sessionSecret.js
- Adicionado · backend/src/config/storage.js
- Adicionado · backend/src/controllers/authentication.controller.js
- Adicionado · backend/src/database/migrations/001_05_confirmacao-email.sql
- Adicionado · backend/src/middleware/asyncHandler.js
- Adicionado · backend/src/middleware/authentication.js
- Adicionado · backend/src/middleware/security.js
- Adicionado · backend/src/models/authentication.js
- Adicionado · backend/src/models/user.js
- Adicionado · backend/src/routes/authentication.routes.js
- Adicionado · backend/src/services/defaultAvatar.js
- Adicionado · backend/src/services/emailVerification.js
- Adicionado · backend/src/services/userRoles.js
- Adicionado · backend/src/validation/password.js

[Guia relacionado](../guias/api-e-permissoes.md)
