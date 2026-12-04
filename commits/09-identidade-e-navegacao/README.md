# 09 · Montar a identidade visual e a navegação

[Índice da evolução](../README.md) · [Etapa anterior](../08-regras-de-aprendizagem/README.md) · [Etapa seguinte](../10-pesquisa-e-notificacoes/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 30 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 13 do histórico de demonstração de origem.

## O que muda

Estruturar o enquadramento das páginas, os menus, as vistas compactas e a identidade gráfica. A navegação serve tanto a área pública como a área com sessão.

## Como confirmar

Abre a aplicação em duas larguras e compara o menu, a hierarquia de títulos e a navegação pelo teclado.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 09.

~~~powershell
git add -A
git commit -m "Montar a identidade visual e a navegação"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/App.css
- Adicionado · frontend/src/components/Alerts/Alerts.css
- Adicionado · frontend/src/components/Alerts/Alerts.jsx
- Adicionado · frontend/src/components/Alerts/index.js
- Adicionado · frontend/src/components/Avatar/Avatar.css
- Adicionado · frontend/src/components/Avatar/Avatar.jsx
- Adicionado · frontend/src/components/Avatar/index.js
- Adicionado · frontend/src/components/Footer/Footer.css
- Adicionado · frontend/src/components/Footer/Footer.jsx
- Adicionado · frontend/src/components/Footer/index.js
- Adicionado · frontend/src/components/Layout/Layout.css
- Adicionado · frontend/src/components/Layout/Layout.jsx
- Adicionado · frontend/src/components/Layout/index.js
- Adicionado · frontend/src/components/Logo/Logo.css
- Adicionado · frontend/src/components/Logo/Logo.jsx
- Adicionado · frontend/src/components/Logo/index.js
- Adicionado · frontend/src/components/MobileBottomNavigation/MobileBottomNavigation.css
- Adicionado · frontend/src/components/MobileBottomNavigation/MobileBottomNavigation.jsx
- Adicionado · frontend/src/components/MobileBottomNavigation/index.js
- Adicionado · frontend/src/components/NavigationBar/NavigationBar.css
- Adicionado · frontend/src/components/NavigationBar/NavigationBar.jsx
- Adicionado · frontend/src/components/NavigationBar/index.js
- Adicionado · frontend/src/components/Sidebar/Sidebar.css
- Adicionado · frontend/src/components/Sidebar/Sidebar.jsx
- Adicionado · frontend/src/components/Sidebar/index.js
- Adicionado · frontend/src/styles/editor-management.css
- Adicionado · frontend/src/styles/identity.css
- Adicionado · frontend/src/styles/management.css
- Adicionado · frontend/src/styles/responsive.css
- Adicionado · frontend/src/styles/skip-link.css

[Guia relacionado](../guias/interface.md)
