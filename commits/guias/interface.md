# Interface e mapa de páginas

[Voltar ao índice](../README.md)

A interface está organizada por páginas React e por componentes partilhados. `App.jsx` monta as rotas e os fornecedores de sessão, socket, chamadas e alertas. O enquadramento comum define a navegação e os acessos visíveis para cada papel.

| Área | Caminhos principais | O que o utilizador pode fazer |
| --- | --- | --- |
| Apresentação | `/`, `/ajuda`, `/privacidade`, `/termos` | Conhecer o produto, procurar apoio e consultar as páginas institucionais |
| Conta | `/entrar`, `/registar` | Entrar com e-mail ou nome de utilizador, criar conta e aceitar os termos |
| Catálogo | `/explorar`, `/cursos/:id`, `/pesquisar` | Explorar cursos, consultar detalhes, pesquisar e iniciar uma inscrição. A rota de pesquisa é protegida pela sessão. |
| Aprendizagem | `/painel`, `/biblioteca`, `/aprender/:idCurso` | Retomar aulas, acompanhar inscrições e consultar recursos, notas e avaliações |
| Credenciais | `/certificados/verificar/:id` | Consultar e descarregar um certificado na conta titular |
| Comunidade | `/comunidade/:id`, `/mensagens` | Conversar com a turma ou com contactos e iniciar chamadas quando disponíveis |
| Perfil | `/perfil`, `/perfil/:username`, `/definicoes` | Atualizar apresentação, preferências, visibilidade e contactos |
| Formação | `/formador`, `/formador/candidatar`, `/formador/cursos/novo`, `/formador/cursos/:idCurso/editar`, `/formador/membros`, `/formador/avaliacoes` | Candidatura, gestão de cursos, alunos e avaliação de entregas |
| Administração | `/administracao` | Gestão de utilizadores, cursos e candidaturas |

As rotas antigas previstas no código passam por redirecionamentos de compatibilidade. Endereços desconhecidos apresentam uma página própria. As páginas de recuperação inativas conduzem a `/entrar`.

## Padrões que atravessam a interface

- Os controlos de formulário partilham estados de erro, foco e submissão. Os alertas transitórios informam ações recentes. As notificações da conta são consultadas junto da API.
- O catálogo distingue cursos públicos, dados de detalhe e ações de inscrição. O leitor mostra a aula, as ferramentas da turma, materiais e o avanço reportado pelo servidor.
- A área «Questionários disponíveis» tem um painel com scroll próprio, acessível por teclado, rato e toque. O cabeçalho do leitor fica fora dessa área.
- «Concluir e continuar» centraliza a conclusão de cada aula. Quando existe uma condição, como o fim do vídeo ou a aprovação numa avaliação, a indicação aparece junto do botão.
- O formulário de projeto usa o rótulo «Link do projeto» e pede que o formador tenha permissão para abrir o endereço.
- O registo é preenchido manualmente. Os requisitos de palavra-passe e as mensagens de validação aparecem no formulário.

Os estilos de navegação, identidade, responsividade e gestão vivem na interface. Os metadados e o sitemap partem da configuração do domínio no momento da compilação. Para testar uma página, usa uma sessão com o papel adequado e abre também o URL diretamente para verificar o encaminhamento.

