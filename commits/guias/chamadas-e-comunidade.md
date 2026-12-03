# Chamadas, comunidades e mensagens

[Voltar ao índice](../README.md)

Uma comunidade pode estar ligada a um curso. Os seus canais têm finalidades diferentes, como conversa, anúncios, perguntas, projetos e voz. O acesso às áreas privadas depende da inscrição, da participação no espaço ou das permissões de gestão aplicáveis.

## Mensagens persistentes e presença

| Fluxo | Meio | O que fica |
| --- | --- | --- |
| Canal de texto | API HTTP e eventos Socket.IO | Mensagem e metadados guardados na base e notificação para quem acompanha o canal |
| Mensagem direta | API social e eventos para a conta destinatária | Histórico das duas contas na base de dados |
| Presença e escrita | Socket.IO | Estado transitório, calculado a partir das sessões ligadas |
| Chat durante uma chamada | Eventos da sala de voz | Mensagens transmitidas dentro da sessão da chamada |

O servidor confirma a identidade do socket e o acesso ao canal ou à sala. Uma ligação pode ser restabelecida após falha. A interface tenta WebSocket e pode recorrer a polling. Mensagens permanentes podem ser lidas novamente pela API.

## Como a chamada se estabelece

~~~mermaid
sequenceDiagram
  participant A as Navegador A
  participant S as API e Socket.IO
  participant B as Navegador B
  A->>S: Entrar na sala com sessão válida
  B->>S: Entrar na mesma sala
  S-->>B: Participantes existentes
  A->>S: Oferta WebRTC e candidatos ICE
  S->>B: Encaminhar sinalização
  B->>S: Resposta WebRTC e candidatos ICE
  S->>A: Encaminhar sinalização
  A->>B: Áudio, vídeo e ecrã por WebRTC
  B->>A: Áudio, vídeo e ecrã por WebRTC
~~~

O Socket.IO liga a sala e encaminha a sinalização. Depois, o navegador usa WebRTC para media. No fluxo de chamadas diretas há ainda um convite com aceitar, rejeitar e terminar. A interface também gere a escolha de microfone, câmara, partilha de ecrã, estado de fala e controlos de sala.

| Evento ou grupo | Papel |
| --- | --- |
| `join-voice-room` e `leave-voice-room` | Entrar e sair de uma sala |
| `voice-room-existing-users` | Informar quem já está ligado |
| `voice-signal-offer`, `voice-signal-answer`, `voice-signal-ice` | Encaminhar a negociação WebRTC |
| `voice-state-update`, `voice-speaking-state` | Difundir sinais de estado da sessão |
| `voice-set-room-mode`, pedidos de fala e permissões | Coordenar as regras de participação e moderação da sala |
| `direct-call-start`, `direct-call-accepted` e eventos de fim ou recusa | Gerir o ciclo de convite e encerramento de uma chamada direta |

## Redes e diagnóstico

`GET /api/servidores-ice` entrega a configuração ICE a uma conta autenticada. O projeto configura servidores STUN. A ligação pode falhar em algumas redes quando a comunicação direta é impedida, porque a versão atual não tem um servidor de retransmissão TURN. O acesso a microfone, câmara e partilha também depende do navegador, da permissão concedida e do contexto seguro.

Para testar, entra numa sala a partir de duas sessões. Primeiro verifica se cada pessoa vê a outra na lista. Depois testa som, vídeo, partilha e saída. Repete com dois dispositivos e ligações diferentes. Uma mensagem recebida por Socket.IO confirma a componente de sinalização em uso, mas a qualidade e a disponibilidade dos meios precisam de um teste próprio.

Os ficheiros principais estão em `backend/src/realtime/`, `backend/src/config/iceServers.js`, `frontend/src/contexts/SocketContext.jsx` e nos componentes `CallStage`, `CallRoomDialog`, `IncomingCallDialog` e `JoinCallDialog`.

