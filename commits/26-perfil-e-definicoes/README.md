# 26 · Construir os perfis, os contactos e as definições

[Índice da evolução](../README.md) · [Etapa anterior](../25-api-social/README.md) · [Etapa seguinte](../27-administracao/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 21 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 32 do histórico de demonstração de origem.

## O que muda

Apresentar o perfil próprio e de outros utilizadores, preferências e contactos. A interface aplica os campos de visibilidade disponíveis no perfil.

## Como confirmar

Altera um campo de perfil e compara a vista própria com a de outra conta em sessão separada.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 26.

~~~powershell
git add -A
git commit -m "Construir os perfis, os contactos e as definições"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/FriendsManager/FriendsManager.css
- Adicionado · frontend/src/components/FriendsManager/FriendsManager.jsx
- Adicionado · frontend/src/components/FriendsManager/index.js
- Adicionado · frontend/src/components/ProfileCover/ProfileCover.css
- Adicionado · frontend/src/components/ProfileCover/ProfileCover.jsx
- Adicionado · frontend/src/components/ProfileCover/index.js
- Adicionado · frontend/src/components/ProfileEditor/ProfileEditor.css
- Adicionado · frontend/src/components/ProfileEditor/ProfileEditor.jsx
- Adicionado · frontend/src/components/ProfileEditor/index.js
- Adicionado · frontend/src/components/ProfileSocialLinks/ProfileSocialLinks.css
- Adicionado · frontend/src/components/ProfileSocialLinks/ProfileSocialLinks.jsx
- Adicionado · frontend/src/components/ProfileSocialLinks/index.js
- Adicionado · frontend/src/components/SocialShareDialog/SocialShareDialog.css
- Adicionado · frontend/src/components/SocialShareDialog/SocialShareDialog.jsx
- Adicionado · frontend/src/components/SocialShareDialog/index.js
- Adicionado · frontend/src/pages/ProfilePage/ProfilePage.css
- Adicionado · frontend/src/pages/ProfilePage/ProfilePage.jsx
- Adicionado · frontend/src/pages/ProfilePage/index.js
- Adicionado · frontend/src/pages/SettingsPage/SettingsPage.css
- Adicionado · frontend/src/pages/SettingsPage/SettingsPage.jsx
- Adicionado · frontend/src/pages/SettingsPage/index.js

[Guia relacionado](../guias/interface.md)
