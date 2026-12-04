# PostgreSQL e modelo de dados

[Voltar ao índice](../README.md)

Para acompanhar a criação das tabelas à medida que cada funcionalidade entra no projeto, segue o [percurso da base de dados desde zero](base-de-dados-por-etapas.md). O [modelo normalizado](../../docs/modelo-de-dados.md) explica os tipos e as decisões de modelação. O [dicionário de dados](../../docs/dicionario-postgresql.md) lista os campos, chaves e índices do esquema completo.

O esquema físico usa nomes em português. Vistas antigas como `users` e `courses` mantêm compatibilidade. A API usa também vistas `consulta_*`, nas quais alguns nomes correspondem aos campos esperados pelo código, como `idCurso` e `percentagemProgresso`.

## Relações principais

~~~mermaid
erDiagram
  UTILIZADORES ||--o| PERFIS : tem
  UTILIZADORES ||--o{ PERFIL_LIGACOES : guarda
  UTILIZADORES ||--o{ CURSOS : cria
  CATEGORIAS ||--o{ CURSOS : classifica
  CURSOS ||--o{ CURSO_DOCUMENTOS : inclui
  CURSOS ||--o{ MODULOS_CURSO : contem
  MODULOS_CURSO ||--o{ AULAS : agrupa
  UTILIZADORES ||--o{ INSCRICOES : realiza
  CURSOS ||--o{ INSCRICOES : recebe
  INSCRICOES ||--o{ PROGRESSO_AULAS : regista
  AULAS ||--o{ PROGRESSO_AULAS : identifica
  AULAS ||--o{ QUESTIONARIOS : associa
  QUESTIONARIOS ||--o{ PERGUNTAS_QUIZ : contem
  PERGUNTAS_QUIZ ||--o{ PERGUNTA_OPCOES : oferece
  AULAS ||--o{ SUBMISSOES_PROJETO : recebe
  ESPACOS ||--o{ CANAIS : agrupa
  CANAIS ||--o{ MENSAGENS : recebe
  MENSAGENS ||--o{ MENSAGEM_ANEXOS : inclui
~~~

| Área | Tabelas | Finalidade |
| --- | --- | --- |
| Conta, perfil e consentimento | `utilizadores`, `perfis`, `perfil_ligacoes`, `consentimentos_utilizador` | Identidade, preferências, uma ligação por rede e registo do consentimento |
| Conteúdo | `categorias`, `cursos`, `curso_textos`, `curso_documentos`, `modulos_curso`, `aulas` | Catálogo, autoria, preço, objetivos, requisitos, documentos e conteúdo das aulas |
| Processo de formação | `inscricoes`, `progresso_aulas`, `inscricao_progresso_importado`, `notas`, `certificados`, `avaliacoes` | Acesso, conclusões usadas no cálculo do progresso, valores importados, notas pessoais, credenciais e avaliações do curso |
| Questionários | `questionarios`, `perguntas_quiz`, `pergunta_opcoes`, `pergunta_palavras_chave`, `submissoes_questionario`, `respostas_questionario`, `resposta_opcoes` | Enunciados, perguntas, opções, escolhas, respostas e informação para revisão |
| Projetos | `submissoes_projeto` | Link, parecer, estado e datas de entrega e revisão |
| Comunidades | `espacos`, `canais`, `membros_espacos`, `mensagens`, `mensagem_anexos`, `resolucoes_mensagens` | Acesso à turma, canais, mensagens, anexos e resolução de tópicos |
| Área social | `amizades`, `seguidores`, `mensagens_diretas`, `notificacoes` | Relações entre contas, conversas e avisos persistentes |
| Gestão | `colaboradores_curso`, `candidaturas_criador`, `simulacoes_pagamento` | Delegação de gestão, candidaturas e transações de demonstração |

## Ordem das migrações na versão final

Na base faseada, estas alterações entram por grupos de funcionalidades. As migrações oficiais incluem os passos que permitem atualizar instalações anteriores.

| Ficheiro | Alteração |
| --- | --- |
| `001_initial.sql` | Tabelas, relações, índices e vistas de compatibilidade |
| `002_concurrency.sql` | Unicidade de certificados por aluno e curso e de pagamentos simulados aprovados |
| `003_initial_avatars.sql` | Ajustes de avatares iniciais |
| `004_admin_teaching.sql` | Capacidade de formação para contas administrativas |
| `005_consultas_portugues.sql` | Vistas de consulta com nomes em português |
| `006_atualizar_consultas_portugues.sql` | Atualização das vistas e dos campos de consulta |
| `007_preco_referencia.sql` | Preço de referência nos cursos |
| `008_progressao_cursos.sql` | Modos de progressão por curso |
| `009_tipos_e_integridade.sql` | Datas com fuso horário, valores booleanos, montantes exatos e restrições |
| `010_relacoes_normalizadas.sql` | Materiais, ligações de perfil, anexos e contagem de membros |
| `011_questionarios_normalizados.sql` | Perguntas, opções e palavras-chave |
| `012_respostas_normalizadas.sql` | Respostas e resultados de questionários |
| `013_catalogo_e_progresso_normalizados.sql` | Categorias referenciadas e cálculo do progresso |
| `014_ficheiros_e_opcoes_de_resposta.sql` | Conteúdo binário e escolhas guardadas por linha |
| `015_integridade_do_percurso.sql` | Validação das relações entre cursos, módulos, aulas e inscrições |
| `016_remover_metricas_de_estudo.sql` | Remoção das métricas de estudo sem utilização e da preferência de visibilidade associada |
| `017_remover_campos_sem_efeito.sql` | Remoção dos últimos campos e tabelas da versão antiga sem utilização na aplicação |
| `018_confirmacao_email.sql` | Pedidos de confirmação do endereço antes de criar a conta |

## Ligações, alterações e concorrência

A aplicação cria um conjunto de ligações PostgreSQL e usa parâmetros separados do texto SQL. O executor aplica as migrações por ordem e regista nome, checksum e data em `nexo_migrations`. Usa uma transação e um bloqueio para coordenar arranques simultâneos. O verificador reconhece as variantes históricas conhecidas e a diferença entre LF e CRLF quando o conteúdo é equivalente.

As operações sensíveis usam transações. A conclusão de uma aula coordena pedidos concorrentes por inscrição e atualiza o progresso. A emissão do certificado coordena a operação por utilizador e curso. Um índice único reforça a regra de uma credencial por par utilizador–curso.

## Inspeção local

O [guia do pgAdmin](../../docs/pgadmin.md) explica como usar a porta indicada por `start.bat`. Para confirmar o conteúdo sem o alterar, começa com consultas simples.

~~~sql
SELECT name, applied_at
FROM nexo_migrations
ORDER BY name;

SELECT c.id, c.titulo, count(i.id) AS inscricoes
FROM cursos c
LEFT JOIN inscricoes i ON i.id_curso = c.id
GROUP BY c.id, c.titulo
ORDER BY c.titulo;
~~~

Em Windows, a base local criada pelo arranque fica em `backend/data` e persiste entre sessões. Mantém essa pasta e as credenciais fora do Git. Usa uma base separada para produção. Dados e contas de demonstração ficam reservados ao ambiente local.

