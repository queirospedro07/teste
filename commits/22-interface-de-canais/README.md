# 22 · Construir canais, listas de membros e conversas

[Índice da evolução](../README.md) · [Etapa anterior](../21-comunidades-e-permissoes/README.md) · [Etapa seguinte](../23-salas-e-media/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 21 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 28 do histórico de demonstração de origem.

## O que muda

Apresentar os canais da turma e as mensagens, incluindo estados e operações permitidas conforme o tipo de canal. A lista de membros contextualiza quem participa.

## Como confirmar

Em duas sessões da mesma comunidade, envia uma mensagem num canal de conversa e verifica a sua chegada.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 22.

~~~powershell
git add -A
git commit -m "Construir canais, listas de membros e conversas"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/CourseCommunitySidebar/CourseCommunitySidebar.css
- Adicionado · frontend/src/components/CourseCommunitySidebar/CourseCommunitySidebar.jsx
- Adicionado · frontend/src/components/CourseCommunitySidebar/index.js
- Adicionado · frontend/src/components/CourseDiscussionChannel/CourseDiscussionChannel.css
- Adicionado · frontend/src/components/CourseDiscussionChannel/CourseDiscussionChannel.jsx
- Adicionado · frontend/src/components/CourseDiscussionChannel/index.js
- Adicionado · frontend/src/components/SpaceChannelList/SpaceChannelList.css
- Adicionado · frontend/src/components/SpaceChannelList/SpaceChannelList.jsx
- Adicionado · frontend/src/components/SpaceChannelList/index.js
- Adicionado · frontend/src/components/SpaceMembersSidebar/SpaceMembersSidebar.css
- Adicionado · frontend/src/components/SpaceMembersSidebar/SpaceMembersSidebar.jsx
- Adicionado · frontend/src/components/SpaceMembersSidebar/index.js
- Adicionado · frontend/src/components/SpaceMessageList/SpaceMessageList.css
- Adicionado · frontend/src/components/SpaceMessageList/SpaceMessageList.jsx
- Adicionado · frontend/src/components/SpaceMessageList/index.js
- Adicionado · frontend/src/pages/MessagesPage/MessagesPage.css
- Adicionado · frontend/src/pages/MessagesPage/MessagesPage.jsx
- Adicionado · frontend/src/pages/MessagesPage/index.js
- Adicionado · frontend/src/pages/SpaceConversationPage/SpaceConversationPage.css
- Adicionado · frontend/src/pages/SpaceConversationPage/SpaceConversationPage.jsx
- Adicionado · frontend/src/pages/SpaceConversationPage/index.js

[Guia relacionado](../guias/chamadas-e-comunidade.md)
