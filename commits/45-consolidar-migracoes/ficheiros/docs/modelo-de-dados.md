# Modelo PostgreSQL do NEXO

O NEXO usa relações com chaves e restrições para contas, conteúdos, inscrições, avaliações e comunicação. O [dicionário PostgreSQL](dicionario-postgresql.md) lista as colunas, os tipos, os valores predefinidos, as chaves e as restrições do esquema final.

## Normalização

| Grupo | Chave e dependência | Decisão |
| --- | --- | --- |
| Categorias | O identificador de categoria determina o nome e os restantes atributos da categoria | Cursos e espaços referenciam o slug único da categoria. |
| Perfis | O utilizador e a rede determinam o endereço | `perfil_ligacoes` tem uma linha por rede e utilizador. Os campos antigos são apresentados pelas vistas de consulta. |
| Objetivos e requisitos | Curso, tipo e ordem determinam o texto | `curso_textos` guarda cada elemento separadamente, conservando a ordem. |
| Documentos | Curso e ordem determinam o documento | `curso_documentos` separa título, nome, tamanho, URL, tipo MIME e bytes. |
| Questionários | A aula identifica o questionário. O questionário e a chave identificam a pergunta. | Perguntas, opções e palavras-chave têm tabelas próprias. A aula de questionário não guarda uma segunda cópia da definição. |
| Respostas | A submissão e a chave da pergunta identificam a resposta | Uma seleção múltipla tem uma linha por opção. A nota, a aprovação e o número de pendências vivem na submissão. |
| Progresso | A inscrição e a aula identificam cada conclusão | A percentagem é calculada a partir das aulas concluídas. Os valores antigos que divergiam da contagem ficam como exceção histórica até à primeira conclusão registada. |
| Espaços e canais | O tipo do canal identifica se é de voz. Os membros pertencem à relação de adesão. | A condição de voz e a contagem de participantes são calculadas nas vistas de leitura. |
| Preços | O preço do curso determina se é gratuito | A vista apresenta o estado de gratuidade a partir do preço e o pagamento simulado guarda o valor em cêntimos. |

As coleções com identidade própria passam a relações. O resultado de uma tentativa conserva em JSONB o parecer produzido na altura, sem repetir a nota ou o estado da submissão. Os metadados opcionais dos documentos, os anexos antigos e alguns conteúdos editoriais são documentos com formato variável. As credenciais guardam o nome do destinatário e o título que constavam na data de emissão. Esses valores históricos podem diferir dos atuais.

## Tipos e integridade

- **Instantes** usam `timestamptz`. A API continua a devolver datas em ISO 8601. Na migração, datas antigas sem fuso são interpretadas em UTC.
- **Sinalizadores** usam `boolean`. As vistas mantêm valores de compatibilidade para os ecrãs que ainda trabalham com `0` e `1`.
- **Preços** usam `numeric(12,2)`. Cêntimos nas simulações usam inteiro, com código de moeda de três letras.
- **Documentos incorporados** usam `bytea`. A API reconstrói o formato de descarga que o navegador espera.
- **Identificadores** mantêm `text`. A aplicação já usa UUID, identificadores prefixados e referências antigas. Já existem relações baseadas nesses valores.
- **Integridade** inclui índices únicos para nomes e e-mails sem distinguir maiúsculas, notas por aluno e aula, avaliações por aluno e curso e relações entre mensagens no mesmo canal. O progresso recusa uma aula de outro curso.

## Atualizar uma instalação existente

Os ficheiros de migração anteriores conservam o conteúdo original. O arranque aplica as migrações em falta por ordem e dentro de uma transação. Se uma base antiga contiver dados que violem as novas regras, a migração interrompe a transação e indica o erro para revisão.

A migração 015 mantém os módulos e as inscrições ligados ao curso em que foram criados. É possível reorganizar aulas entre módulos do mesmo curso e preservar o progresso já registado.

A migração 016 retira as colunas de tempo de estudo sem utilização e a preferência de visibilidade associada. O progresso continua a ser calculado a partir das aulas concluídas.

A migração 017 limpa campos sem utilização em perfis, espaços, categorias e cursos. Retira também as recompensas de XP, a pontuação fixa dos certificados e as tabelas antigas de denúncias, tentativas de questionário e recuperação por email. As submissões e as notas dos questionários pertencem ao fluxo de avaliação atual.

A migração 019 elimina os pedidos de confirmação de email introduzidos pela migração 018. Os dados das contas registadas mantêm-se na tabela `utilizadores`.

A versão atual também aceita a base do [percurso por etapas](../commits/guias/base-de-dados-por-etapas.md) a partir da etapa 28. Se a etapa 41 estiver pendente, o migrador aplica as suas regras de integridade e valida os registos das migrações faseadas antes de registar o esquema oficial na mesma transação.

Com as dependências do backend instaladas e `DATABASE_URL` a apontar para a base pretendida, corre a partir da raiz.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

O teste automático cria um PostgreSQL temporário, aplica o esquema antigo, insere dados, migra duas vezes e verifica os tipos, chaves e dados convertidos.

~~~powershell
npm.cmd --prefix backend run test:database
~~~

O teste precisa das dependências de desenvolvimento do backend, incluindo o PostgreSQL incorporado. A base de teste é separada da base da aplicação.
