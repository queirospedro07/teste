# Criar a base de dados desde zero

[Voltar ao índice](../README.md) · [Consultar o modelo final](base-de-dados.md)

Esta demonstração usa uma única base de desenvolvimento, inicialmente vazia. À medida que cada funcionalidade entra, as tabelas já incluem os tipos, as chaves e as relações do modelo normalizado. Podes criar um utilizador nas primeiras etapas, acrescentar um curso mais à frente e confirmar que ambos continuam disponíveis no fim.

## Preparar uma base local no Windows

Faz os commits 01 e 02 no teu repositório de evolução. Na sua pasta, instala as dependências do backend. No terminal em que vais manter a base em execução, usa a variável `$entrega` com o caminho da pasta `commits`.

~~~powershell
npm.cmd --prefix backend ci
node (Join-Path $entrega 'iniciar-base-evolucao.cjs') .
~~~

Mantém esse terminal aberto. O PostgreSQL escuta apenas no teu computador e guarda os ficheiros em `backend/data/evolucao`. Ao parar, usa Ctrl+C. Se voltares a iniciar a base, relê a porta no terminal das migrações.

Num segundo terminal, aberto na raiz do teu repositório de evolução, configura a ligação e aplica a etapa 02.

~~~powershell
$dados = Join-Path (Get-Location).Path 'backend/data/evolucao'
$porta = (Get-Content -Raw -LiteralPath (Join-Path $dados 'porta')).Trim()
$segredo = (Get-Content -Raw -LiteralPath (Join-Path $dados 'credencial')).Trim()
$env:DATABASE_URL = "postgresql://nexo:${segredo}@127.0.0.1:$porta/postgres"
$env:NODE_ENV = 'development'
$env:PGSSL = 'false'
Remove-Variable segredo
npm.cmd --prefix backend run migrate
~~~

Também podes usar uma base PostgreSQL vazia que já tenhas, passando a respetiva ligação por `DATABASE_URL`. Usa a mesma base em todo o percurso.

## Ordem das alterações

Depois de cada commit da tabela abaixo, executa `npm.cmd --prefix backend run migrate` no segundo terminal. Os passos sem linha nesta tabela mudam a aplicação ou a documentação e não exigem uma migração adicional.

| Etapa | O que fica disponível no PostgreSQL |
| --- | --- |
| [02](../02-postgresql-inicial/README.md) | Utilizadores, perfis, consentimentos, tipos nativos e unicidade das contas |
| [04](../04-migracoes-e-progressao/README.md) | Ligações externas separadas por rede e utilizador |
| [05](../05-contas-e-http/README.md) | Pedidos temporários de confirmação do email de registo |
| [08](../08-regras-de-aprendizagem/README.md) | Categorias, cursos, módulos, aulas, inscrições, progresso calculado e materiais de curso normalizados |
| [10](../10-pesquisa-e-notificacoes/README.md) | Notificações persistentes |
| [11](../11-api-de-cursos/README.md) | Avaliações dos cursos |
| [13](../13-api-de-formadores/README.md) | Relação entre cursos e colaboradores |
| [15](../15-estudio-do-formador/README.md) | Candidaturas a formador |
| [16](../16-avaliacoes-e-notas/README.md) | Questionários, perguntas, opções, palavras-chave, submissões, respostas, projetos e notas privadas |
| [19](../19-certificados/README.md) | Certificados por utilizador e curso |
| [21](../21-comunidades-e-permissoes/README.md) | Comunidades, canais, membros, mensagens, anexos e ligação dos cursos aos espaços |
| [25](../25-api-social/README.md) | Amizades, seguidores e mensagens diretas |
| [28](../28-apoio-e-pagamentos/README.md) | Pagamentos simulados, com montantes exatos e código de moeda |
| [41](../41-tipos-e-integridade/README.md) | Proteção das relações entre aulas, módulos, inscrições e progresso. Registo das migrações oficiais na base faseada |
| [42](../42-relacoes-normalizadas/README.md) | Migrações oficiais 001 a 018. Numa base faseada, a etapa 41 preserva o esquema e os registos de aprendizagem durante a transição |

Para observar a diferença entre etapas, abre o pgAdmin com a porta indicada e a credencial guardada localmente. Depois de aplicar a etapa 02, a primeira consulta mostra três tabelas da aplicação. Depois da etapa 08, já inclui cursos, aulas e progresso.

~~~sql
SELECT tablename
FROM pg_tables
WHERE schemaname = 'public' AND tablename <> 'nexo_migrations'
ORDER BY tablename;

SELECT name, applied_at
FROM nexo_migrations
ORDER BY applied_at, name;
~~~

## Ligar a aplicação à mesma base

O commit 30 acrescenta os dados de exemplo e o commit 32 liga o arranque local à interface e à API. A partir do commit 32, no terminal que já tem `DATABASE_URL`, podes carregar os exemplos e abrir a aplicação sobre a própria base de evolução.

~~~powershell
node .\backend\src\database\prepare.js
.\start.bat
~~~

Carregar exemplos é opcional. Para o exercício de criação desde zero, podes manter a base preenchida apenas com os registos que fores criando. `start.bat --seed` destina-se à base local gerida pelo próprio arranque.

## Passar da evolução para a versão final

Aplica a migração do **commit 41 antes de copiar o commit 42**. A migração valida os ficheiros faseados já registados e acrescenta ao histórico os ficheiros oficiais equivalentes. O commit 42 substitui os ficheiros na pasta de migrações.

Se já copiaste o commit 42 com a migração da etapa 41 pendente, aplica a etapa 41 numa cópia de trabalho com a mesma ligação. Para começar diretamente na versão final com uma base vazia, basta aplicar as migrações do commit 44.

Se o commit atual for o 42, podes aplicar o 41 numa cópia de trabalho. Mantém a configuração `DATABASE_URL` da base de evolução no terminal onde executas os comandos.

~~~powershell
git worktree add --detach ..\nexo-etapa-41 HEAD^
npm.cmd --prefix ..\nexo-etapa-41\backend ci
npm.cmd --prefix ..\nexo-etapa-41\backend run migrate
npm.cmd --prefix backend run migrate
~~~

Continua até ao commit 44. No 43 podes usar `npm.cmd --prefix backend run test:database` para repetir a verificação de atualização de uma base antiga numa base temporária independente. O [modelo final](../../docs/modelo-de-dados.md) explica a normalização.

Se já tinhas uma base do percurso anterior de 44 commits, começa este percurso numa base vazia própria. Uma base anterior que já tenha as migrações oficiais registadas pode ser atualizada diretamente pela aplicação final.

A base de evolução é de desenvolvimento. Para pôr a aplicação online, usa as instruções de [publicação](publicacao-e-testes.md) e uma base de produção própria.
