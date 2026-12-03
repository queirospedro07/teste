# 23 · Construir salas de chamada e partilha de ecrã

[Índice da evolução](../README.md) · [Etapa anterior](../22-interface-de-canais/README.md) · [Etapa seguinte](../24-sinalizacao-webrtc/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 12 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 29 do histórico de demonstração de origem.

## O que muda

Preparar a interface para entrar numa sala com preferências de áudio e vídeo, gerir dispositivos e apresentar participantes. A partilha de ecrã depende das permissões do navegador e da sala.

## Como confirmar

Com duas contas de teste, valida seleção de microfone, muting, câmara e partilha. Repete entre redes antes de publicar.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 23.

~~~powershell
git add -A
git commit -m "Construir salas de chamada e partilha de ecrã"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/CallRoomDialog/CallRoomDialog.css
- Adicionado · frontend/src/components/CallRoomDialog/CallRoomDialog.jsx
- Adicionado · frontend/src/components/CallRoomDialog/index.js
- Adicionado · frontend/src/components/CallStage/CallStage.css
- Adicionado · frontend/src/components/CallStage/CallStage.jsx
- Adicionado · frontend/src/components/CallStage/index.js
- Adicionado · frontend/src/components/IncomingCallDialog/IncomingCallDialog.css
- Adicionado · frontend/src/components/IncomingCallDialog/IncomingCallDialog.jsx
- Adicionado · frontend/src/components/IncomingCallDialog/index.js
- Adicionado · frontend/src/components/JoinCallDialog/JoinCallDialog.css
- Adicionado · frontend/src/components/JoinCallDialog/JoinCallDialog.jsx
- Adicionado · frontend/src/components/JoinCallDialog/index.js

[Guia relacionado](../guias/chamadas-e-comunidade.md)
