# 24 · Ligar a sinalização WebRTC ao Socket.IO

[Índice da evolução](../README.md) · [Etapa anterior](../23-salas-e-media/README.md) · [Etapa seguinte](../25-api-social/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 3 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 30 do histórico de demonstração de origem.

## O que muda

Validar a identidade do socket, gerir entradas e saídas e encaminhar ofertas, respostas e candidatos ICE. O Socket.IO coordena a ligação entre navegadores.

## Como confirmar

Em ambiente próprio, estabelece uma chamada e observa se os dois participantes entram, recebem media e desaparecem ao sair.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 24.

~~~powershell
git add -A
git commit -m "Ligar a sinalização WebRTC ao Socket.IO"
~~~

## Ficheiros do commit

- Adicionado · backend/src/config/iceServers.js
- Adicionado · backend/src/realtime/conversationSocket.js
- Adicionado · backend/src/realtime/security.js

[Guia relacionado](../guias/chamadas-e-comunidade.md)
