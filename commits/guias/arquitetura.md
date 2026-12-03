# Arquitetura e fluxos do NEXO

[Voltar ao índice](../README.md)

O NEXO é uma aplicação de formação com três partes operacionais. A interface React corre no navegador. A API Express verifica as permissões e executa as regras da aplicação. O PostgreSQL guarda o estado que precisa de sobreviver ao fecho do navegador ou ao reinício do servidor.

~~~mermaid
flowchart LR
  Browser["Navegador · React e Vite"]
  API["Servidor · Express e Socket.IO"]
  DB[("PostgreSQL")]
  Peer["Navegador de outro participante"]
  Browser <-->|HTTP e eventos| API
  API <-->|SQL e transações| DB
  Browser <-->|Áudio, vídeo e ecrã · WebRTC| Peer
~~~

## Como seguir uma funcionalidade no código

| Camada | Local | O que procurar |
| --- | --- | --- |
| Rotas da interface | `frontend/src/App.jsx` | Caminhos públicos, áreas protegidas, fornecedores de sessão e socket |
| Páginas e componentes | `frontend/src/pages/` e `frontend/src/components/` | Ecrãs inteiros e controlos reutilizáveis |
| Pedidos do navegador | `frontend/src/services/api.js` | Endereço da API, cabeçalho de autenticação e mensagens de erro |
| Entrada do servidor | `backend/src/server.js` e `backend/src/app.js` | Arranque, Socket.IO, HTTP, validação do ambiente e montagem das rotas |
| Rotas e controladores | `backend/src/routes/` e `backend/src/controllers/` | Validação de entrada, associação entre URL e operação, resposta HTTP |
| Regras de negócio | `backend/src/services/` | Acesso, publicação, preços, progresso, certificados e papéis |
| Persistência | `backend/src/models/` e `backend/src/database/` | Consultas parametrizadas, transações e migrações |
| Eventos em tempo real | `backend/src/realtime/` | Presença, canais, chamadas e sinalização |

## Três pedidos de ponta a ponta

1. **Entrar**. A página envia a identificação e a palavra-passe à API. A API valida a conta e devolve um JWT. A interface guarda a sessão e inclui a credencial nos pedidos seguintes. Se a aplicação tiver socket ativo, esse socket apresenta o mesmo token no arranque da conexão.
2. **Concluir uma aula**. O leitor valida a condição de interface, envia a conclusão e recebe de volta o progresso atualizado. O servidor consulta inscrição, ordem de aprendizagem e aprovações exigidas. Quando terminam os requisitos do curso, o fluxo pode emitir uma credencial.
3. **Enviar uma mensagem**. A API verifica o acesso à conversa e guarda a mensagem. O Socket.IO informa o canal ou destinatário relevante. Ao regressar à conversa, a interface consulta o histórico persistido.

## Onde fica cada estado

- **PostgreSQL** guarda contas, conteúdos, inscrições, avaliações, certificados e mensagens persistentes.
- **Navegador** guarda a sessão, consoante a opção de início de sessão, e preferências locais como a última aula, a vista selecionada e as opções de privacidade.
- **Processo do servidor** mantém a presença e o estado transitório das salas de chamada.
- **Serviços externos** alojam vídeos incorporados ou ficheiros de projeto partilhados. A plataforma guarda as ligações relevantes.

O arranque local reúne a interface, a API e a base na mesma máquina. Em publicação, Vercel aloja a interface estática e o Render aloja a API. Os dados devem ficar numa instância PostgreSQL própria. A configuração está no [guia de publicação](publicacao-e-testes.md).

