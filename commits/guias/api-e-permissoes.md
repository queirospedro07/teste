# API, contas e permissões

[Voltar ao índice](../README.md)

A API Express reúne as rotas em `backend/src/app.js`. A interface usa os endereços em português sob `/api`. Existem aliases de compatibilidade no servidor, mas os novos pedidos da interface seguem os caminhos apresentados abaixo.

## Mapa de operações

| Grupo | Exemplos | Resultado |
| --- | --- | --- |
| Estado | `GET /api/estado` | Confirma a disponibilidade da API e do PostgreSQL |
| Autenticação | `POST /api/autenticacao/registar/codigo`, `POST /api/autenticacao/registar`, `POST /api/autenticacao/entrar`, `GET /api/autenticacao/eu` | Pedir o código por email, criar conta, iniciar sessão e ler dados da própria conta |
| Catálogo | `GET /api/cursos`, `GET /api/cursos/:id` | Listar os cursos e consultar os detalhes permitidos |
| Aprendizagem | `POST /api/cursos/:id/inscrever`, `GET /api/cursos/minha-aprendizagem`, `POST /api/cursos/:id/aulas/:aulaId/concluir` | Aceder a um curso, ver inscrições e guardar progresso |
| Questionários, projetos e notas | `/api/questionarios`, `/api/projetos`, `/api/notas` | Abrir avaliações, guardar respostas, submissões e notas |
| Certificados | `GET /api/certificados/meus`, `GET /api/certificados/pdf/:id` | Consultar credenciais e descarregar um PDF |
| Comunidades e canais | `/api/espacos`, `/api/canais/:id/mensagens` | Consultar espaços e enviar ou ler conversas conforme o acesso |
| Social | `/api/social/amigos`, `/api/social/dm/conversas`, `/api/social/dm/enviar` | Gerir contactos e trocar mensagens diretas |
| Formadores | `/api/formador/cursos`, `/api/formador/membros` | Editar cursos e gerir inscrições e colaboradores conforme autorização |
| Administração | `/api/administracao` | Rever publicações e candidaturas, ajustar papéis e suspender contas |
| Notificações, ajuda e chamadas | `/api/notificacoes`, `/api/ajuda/faq`, `/api/servidores-ice` | Avisos, perguntas frequentes e configuração ICE para uma sessão autenticada |

## Papéis e âmbito

| Papel | Responsabilidade |
| --- | --- |
| Visitante | Ler páginas públicas, explorar o catálogo e criar uma conta |
| Aluno | Usar inscrições, aceder às aulas disponíveis, fazer avaliações e entregar projetos |
| Formador | Criar cursos, gerir os cursos em que tem acesso, avaliar alunos e moderar espaços conforme as permissões |
| Administrador | Rever utilizadores, candidaturas e publicações. A capacidade de formação pode ser gerida separadamente. |

O servidor resolve o papel a partir da conta na base de dados. A interface esconde navegação quando o utilizador não tem acesso, mas a verificação decisiva é feita no servidor. A propriedade do curso, o papel de colaborador e a inscrição delimitam as operações sobre cada recurso.

## Sessão e validação

O registo valida campos, aceitação dos termos e requisitos da palavra-passe. O primeiro pedido envia o código por SMTP e devolve o identificador da confirmação. O segundo recebe esse identificador e o código, cria a conta, guarda um hash bcrypt para a palavra-passe e emite um JWT HS256. O middleware verifica a validade do token, a versão da sessão e o estado da conta. O socket verifica esses dados ao ligar e acompanha a expiração do token.

Origens CORS, limite de pedidos e integração do proxy são configurados no servidor. Dados inválidos devolvem tipicamente `400`. Uma sessão em falta ou inválida pode devolver `401`. Falta de acesso, `403`. Recursos ausentes, `404`. Conflitos como e-mail ou nome de utilizador já existentes podem devolver `409`. A API também usa `503` quando não consegue confirmar a disponibilidade da base.

As rotas públicas de recuperação da palavra-passe redirecionam para o início de sessão na versão atual. O código de preparação, incluindo transporte SMTP e páginas, por si só não torna o fluxo disponível.

