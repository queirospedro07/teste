# 05 · Implementar contas, sessões e proteções HTTP

[Índice da evolução](../README.md) · [Etapa anterior](../04-migracoes-e-progressao/README.md) · [Etapa seguinte](../06-formularios-de-acesso/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 14 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 08, 09 do histórico de demonstração de origem.

## O que muda

Validar registo e início de sessão na API, guardar a palavra-passe como hash e identificar a sessão através de JWT. Configurar as origens permitidas, limites de pedidos e regras de ambiente.

## Como confirmar

Cria uma conta descartável e consulta a sessão. Compara os resultados de credenciais válidas, erradas e de um pedido sem sessão.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 05.

~~~powershell
git add -A
git commit -m "Implementar contas, sessões e proteções HTTP"
~~~

## Ficheiros do commit

- Adicionado · backend/src/config/email.js
- Adicionado · backend/src/config/production.js
- Adicionado · backend/src/config/sessionSecret.js
- Adicionado · backend/src/config/storage.js
- Adicionado · backend/src/controllers/authentication.controller.js
- Adicionado · backend/src/middleware/asyncHandler.js
- Adicionado · backend/src/middleware/authentication.js
- Adicionado · backend/src/middleware/security.js
- Adicionado · backend/src/models/authentication.js
- Adicionado · backend/src/models/user.js
- Adicionado · backend/src/routes/authentication.routes.js
- Adicionado · backend/src/services/defaultAvatar.js
- Adicionado · backend/src/services/userRoles.js
- Adicionado · backend/src/validation/password.js

[Guia relacionado](../guias/api-e-permissoes.md)
