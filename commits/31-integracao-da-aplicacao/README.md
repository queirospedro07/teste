# 31 · Integrar sessão, serviços, rotas e administração

[Índice da evolução](../README.md) · [Etapa anterior](../30-dados-de-demonstracao/README.md) · [Etapa seguinte](../32-arranque-no-windows/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 36 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 37, 38 do histórico de demonstração de origem.

## O que muda

Reunir contextos, cliente da API, Socket.IO e rotas em produção, incluindo navegabilidade entre áreas públicas e reservadas. Montar o painel administrativo sobre as permissões e os serviços anteriores.

## Como confirmar

Abre uma rota reservada sem sessão, entra com cada papel de teste e confirma os destinos disponíveis.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 31.

~~~powershell
git add -A
git commit -m "Integrar sessão, serviços, rotas e administração"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/App.jsx
- Adicionado · frontend/src/components/AppState/AppState.css
- Adicionado · frontend/src/components/AppState/AppState.jsx
- Adicionado · frontend/src/components/AppState/index.js
- Adicionado · frontend/src/components/PaymentHistory/PaymentHistory.css
- Adicionado · frontend/src/components/PaymentHistory/PaymentHistory.jsx
- Adicionado · frontend/src/components/PaymentHistory/index.js
- Adicionado · frontend/src/components/PaymentSimulationDialog/PaymentSimulationDialog.css
- Adicionado · frontend/src/components/PaymentSimulationDialog/PaymentSimulationDialog.jsx
- Adicionado · frontend/src/components/PaymentSimulationDialog/index.js
- Adicionado · frontend/src/components/PreviousRouteRedirect.jsx
- Adicionado · frontend/src/components/UserRoleEditor/UserRoleEditor.css
- Adicionado · frontend/src/components/UserRoleEditor/UserRoleEditor.jsx
- Adicionado · frontend/src/constants/coursePublishing.js
- Adicionado · frontend/src/contexts/ActiveCallContext.jsx
- Adicionado · frontend/src/contexts/AuthContext.jsx
- Adicionado · frontend/src/contexts/SocketContext.jsx
- Adicionado · frontend/src/contexts/contexts.js
- Adicionado · frontend/src/main.jsx
- Adicionado · frontend/src/pages/AdminDashboardPage/AdminDashboardPage.css
- Adicionado · frontend/src/pages/AdminDashboardPage/AdminDashboardPage.jsx
- Adicionado · frontend/src/pages/AdminDashboardPage/index.js
- Adicionado · frontend/src/services/api.js
- Adicionado · frontend/src/services/soundEffects.js
- Adicionado · frontend/src/utils/avatarColors.js
- Adicionado · frontend/src/utils/courseProgression.js
- Adicionado · frontend/src/utils/cssClasses.js
- Adicionado · frontend/src/utils/fieldCompatibility.js
- Adicionado · frontend/src/utils/formatting.js
- Adicionado · frontend/src/utils/helpSearch.js
- Adicionado · frontend/src/utils/permissions.js
- Adicionado · frontend/src/utils/profileSocialLinks.js
- Adicionado · frontend/src/utils/safeUrl.js
- Adicionado · frontend/src/utils/usageAnalytics.js
- Adicionado · frontend/src/utils/visualViewport.js
- Adicionado · frontend/src/utils/windowPositioning.js

[Guia relacionado](../guias/arquitetura.md)
