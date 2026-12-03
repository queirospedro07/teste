# NEXO · Evolução do projeto em 44 commits

Este percurso reconstrói o NEXO a partir de uma pasta e de uma base de dados vazias. O primeiro commit cria a estrutura. O segundo prepara contas, perfis e consentimentos com os tipos definitivos. Cursos, avaliações, comunidade e mensagens entram nos commits que lhes dão uso, com as relações normalizadas desde a criação. As últimas etapas reforçam o progresso, consolidam o histórico de migrações e documentam o modelo final.

Mariana Rocha e Tiago Martins são os dois perfis fictícios usados na demonstração. Cada perfil tem 22 commits na sequência. O histórico serve para estudar as alterações e reproduzir a entrega.

## Percurso

| Etapas | Área | O que fica preparado |
| --- | --- | --- |
| 01–10 | Fundação | Estrutura, primeiras tabelas, contas, componentes, cursos e navegação |
| 11–20 | Aprendizagem | Catálogo, editor, aulas, avaliações, certificados e biblioteca |
| 21–28 | Colaboração | Comunidades, chamadas, presença, mensagens, administração e apoio |
| 29–34 | Integração | Páginas públicas, demonstração, arranque e publicação |
| 35–40 | Versão integrada | Registo, leitor, questionários, entregas por link e documentação de arranque |
| 41–44 | Integridade e publicação | Proteção do progresso, passagem às migrações oficiais, testes e dicionário de dados |

Usa o [guia da base faseada](guias/base-de-dados-por-etapas.md) a partir do commit 02. Começa com uma base vazia e mantém a mesma ligação durante o percurso. Aplica a migração do commit **41 antes de preparar o 42** para conservar os dados quando entrarem os ficheiros oficiais. Para uma instalação nova na versão final, podes aplicar diretamente as migrações do commit 44.

## Guias gerais

- [Arquitetura e fluxos](guias/arquitetura.md)
- [PostgreSQL e modelo de dados](guias/base-de-dados.md)
- [Criar a base desde zero, etapa a etapa](guias/base-de-dados-por-etapas.md)
- [Normalização, tipos e migração](../docs/modelo-de-dados.md)
- [Dicionário completo do PostgreSQL](../docs/dicionario-postgresql.md)
- [API, contas e permissões](guias/api-e-permissoes.md)
- [Interface e mapa de páginas](guias/interface.md)
- [Cursos, progresso e avaliações](guias/aprendizagem.md)
- [Chamadas, comunidades e mensagens](guias/chamadas-e-comunidade.md)
- [Arranque, testes e publicação](guias/publicacao-e-testes.md)
- [Guião de demonstração](guias/demonstracao.md)

## Fazer os commits com os ficheiros

Cada etapa tem uma subpasta **ficheiros/** com as versões completas dos ficheiros adicionados ou alterados. Os caminhos já estão prontos para copiar, incluindo ficheiros ocultos como `.gitignore` e `.env.example`.

Cria um repositório vazio, ao lado da pasta do NEXO. No PowerShell, começa na pasta `commits`.

~~~powershell
$entrega = (Get-Location).Path
git init --object-format=sha1 -b evolucao ..\..\nexo-por-etapas
Set-Location ..\..\nexo-por-etapas
git config core.autocrlf false
~~~

Em cada etapa, corre o [atalho de preparação](preparar-etapa.ps1) com o número correspondente. O atalho verifica a etapa anterior, copia os ficheiros e deixa as alterações preparadas no Git. Depois só precisas de fazer o commit com a mensagem indicada no README da etapa. Usa a tua conta Git para registar a autoria.

~~~powershell
& (Join-Path $entrega 'preparar-etapa.ps1') -Numero 1
git commit -m "Preparar a estrutura e as dependências"
~~~

Repete de 02 até 44. Para copiar manualmente, abre a pasta da etapa e copia **o conteúdo** de `ficheiros/` para a raiz do repositório, mantendo os caminhos. Aceita a substituição dos ficheiros que já existem e inclui os ficheiros ocultos. Corre `git add -A` e usa a mensagem do README dessa etapa. O commit 42 também retira os SQL faseados listados em [remover.txt](42-relacoes-normalizadas/remover.txt). O atalho prepara essas remoções automaticamente.

## Comandos que geram ficheiros ou dados

Cada README indica a origem dos ficheiros da etapa. Para reconstruir o histórico, usa as versões de `ficheiros/`. Os comandos de geração servem para explicar ou reproduzir o resultado quando necessário.

Num repositório com o histórico reconstruído, `git format-patch --stdout --binary --full-index --no-signature -1 HEAD` gera o patch da etapa atual. O comando `git bundle create nexo-evolucao.bundle evolucao-progressiva` empacota o histórico quando essa é a referência local.

| Etapa | Comando principal | Resultado |
| --- | --- | --- |
| [01](01-estrutura/README.md) | `npm install --package-lock-only` | Gera os lockfiles a partir dos manifestos |
| [02–28 · etapas com SQL](guias/base-de-dados-por-etapas.md) | `npm run migrate` | Cria os grupos de tabelas do esquema normalizado por ordem |
| [19](19-certificados/README.md) | `Invoke-WebRequest` para a rota de PDF | Descarrega o certificado gerado pelo servidor |
| [27](27-administracao/README.md) | `npm run admin:create` ou `npm run account:promote` | Cria ou promove uma conta na base configurada |
| [29](29-paginas-publicas/README.md) | Recursos fornecidos em `frontend/public` | Imagens, vídeo, ícones e fontes já exportados |
| [30](30-dados-de-demonstracao/README.md) | `start.bat --seed` | Grava cursos e contas de exemplo na base local |
| [32](32-arranque-no-windows/README.md) | `start.bat` | Prepara o ambiente local e arranca o projeto |
| [33](33-publicacao-inicial/README.md) | `npm run build` | Gera a interface compilada, o sitemap e as regras de indexação |
| [36](36-producao-e-migracoes/README.md) e [37](37-navegador-e-dependencias/README.md) | `npm install`, `npm update` e `npm uninstall` | Atualizam as dependências e gravam os lockfiles |
| [41](41-tipos-e-integridade/README.md) e [42](42-relacoes-normalizadas/README.md) | `npm run migrate` | Protege o progresso, regista a equivalência e valida a passagem para a versão oficial |
| [43](43-testar-migracao/README.md) | `npm run test:database` | Testa a atualização de uma base antiga com registos |

## Abrir ou importar o histórico existente

O [ficheiro Git portátil](nexo-evolucao.bundle) contém o histórico completo. No PowerShell, a partir da pasta que contém este README, cria uma cópia local em «nexo-evolucao», ao lado da pasta «commits».

~~~powershell
git clone --branch evolucao-progressiva .\nexo-evolucao.bundle ..\nexo-evolucao
git -C ..\nexo-evolucao log --reverse --oneline
~~~

Os patches permitem importar os commits já preparados numa pasta vazia. No PowerShell, começa nesta pasta e aplica-os pela ordem numérica.

~~~powershell
$origem = (Get-Location).Path
git init -b evolucao ..\..\nexo-por-patches
Set-Location ..\..\nexo-por-patches
git config core.autocrlf false
$alteracoes = Get-ChildItem -LiteralPath $origem -Directory |
  Where-Object Name -Match '^\d{2}-' |
  Sort-Object Name |
  ForEach-Object { Join-Path $_.FullName 'alteracoes.patch' }
git am --keep-cr $alteracoes
git log --reverse --oneline
~~~

O bundle e os patches preservam os perfis da demonstração. A aplicação atual fica completa no fim da sequência.

## Índice

| Etapa | Commit | Perfil | Ficheiros alterados |
| ---: | --- | --- | ---: |
| 01 | [Preparar a estrutura e as dependências](01-estrutura/README.md) | Mariana Rocha | 7 |
| 02 | [Preparar o PostgreSQL e criar as primeiras contas](02-postgresql-inicial/README.md) | Tiago Martins | 5 |
| 03 | [Criar os componentes comuns da interface](03-componentes-de-interface/README.md) | Mariana Rocha | 33 |
| 04 | [Organizar as ligações externas dos perfis](04-migracoes-e-progressao/README.md) | Tiago Martins | 1 |
| 05 | [Implementar contas, sessões e proteções HTTP](05-contas-e-http/README.md) | Mariana Rocha | 14 |
| 06 | [Criar os formulários de entrada e registo](06-formularios-de-acesso/README.md) | Tiago Martins | 10 |
| 07 | [Preparar as páginas de recuperação da palavra-passe](07-recuperacao-em-preparacao/README.md) | Mariana Rocha | 6 |
| 08 | [Definir acesso, publicação e progressão dos cursos](08-regras-de-aprendizagem/README.md) | Tiago Martins | 7 |
| 09 | [Montar a identidade visual e a navegação](09-identidade-e-navegacao/README.md) | Mariana Rocha | 26 |
| 10 | [Integrar pesquisa global, notificações e metadados](10-pesquisa-e-notificacoes/README.md) | Tiago Martins | 11 |
| 11 | [Criar o catálogo e as inscrições na API](11-api-de-cursos/README.md) | Mariana Rocha | 4 |
| 12 | [Construir a exploração, o detalhe e a inscrição](12-catalogo-e-inscricao/README.md) | Tiago Martins | 16 |
| 13 | [Implementar a gestão de cursos e alunos](13-api-de-formadores/README.md) | Mariana Rocha | 5 |
| 14 | [Construir o editor e a configuração de preços](14-editor-de-cursos/README.md) | Tiago Martins | 7 |
| 15 | [Criar o estúdio, as candidaturas e a gestão de alunos](15-estudio-do-formador/README.md) | Mariana Rocha | 13 |
| 16 | [Guardar questionários, projetos e notas pessoais](16-avaliacoes-e-notas/README.md) | Tiago Martins | 11 |
| 17 | [Montar o leitor, o vídeo e os recursos](17-leitor-e-recursos/README.md) | Mariana Rocha | 15 |
| 18 | [Apresentar questionários, entregas e revisão](18-interface-de-avaliacoes/README.md) | Tiago Martins | 9 |
| 19 | [Emitir e descarregar certificados em PDF](19-certificados/README.md) | Mariana Rocha | 5 |
| 20 | [Apresentar a biblioteca, o progresso e os certificados](20-painel-e-biblioteca/README.md) | Tiago Martins | 14 |
| 21 | [Criar comunidades e controlar o acesso aos canais](21-comunidades-e-permissoes/README.md) | Mariana Rocha | 6 |
| 22 | [Construir canais, listas de membros e conversas](22-interface-de-canais/README.md) | Tiago Martins | 21 |
| 23 | [Construir salas de chamada e partilha de ecrã](23-salas-e-media/README.md) | Mariana Rocha | 12 |
| 24 | [Ligar a sinalização WebRTC ao Socket.IO](24-sinalizacao-webrtc/README.md) | Tiago Martins | 3 |
| 25 | [Disponibilizar perfis, contactos e mensagens na API](25-api-social/README.md) | Mariana Rocha | 14 |
| 26 | [Construir os perfis, os contactos e as definições](26-perfil-e-definicoes/README.md) | Tiago Martins | 21 |
| 27 | [Organizar as ferramentas administrativas e os comandos de conta](27-administracao/README.md) | Mariana Rocha | 6 |
| 28 | [Integrar apoio e pagamentos simulados](28-apoio-e-pagamentos/README.md) | Tiago Martins | 9 |
| 29 | [Criar a apresentação pública e as páginas institucionais](29-paginas-publicas/README.md) | Mariana Rocha | 47 |
| 30 | [Preparar os cursos e as contas de demonstração](30-dados-de-demonstracao/README.md) | Tiago Martins | 3 |
| 31 | [Integrar sessão, serviços, rotas e administração](31-integracao-da-aplicacao/README.md) | Mariana Rocha | 33 |
| 32 | [Ligar a API, a interface e o PostgreSQL no Windows](32-arranque-no-windows/README.md) | Tiago Martins | 6 |
| 33 | [Configurar a compilação e a publicação](33-publicacao-inicial/README.md) | Mariana Rocha | 2 |
| 34 | [Documentar a instalação, o pgAdmin e a entrega](34-instalacao-e-pgadmin/README.md) | Tiago Martins | 2 |
| 35 | [Remover o preenchimento de teste do registo](35-registo-sem-autopreenchimento/README.md) | Mariana Rocha | 2 |
| 36 | [Reforçar o arranque de produção e a compatibilidade das migrações](36-producao-e-migracoes/README.md) | Tiago Martins | 6 |
| 37 | [Atualizar o cliente e corrigir vídeo e ligações em produção](37-navegador-e-dependencias/README.md) | Mariana Rocha | 5 |
| 38 | [Simplificar a conclusão de aulas e corrigir o scroll dos questionários](38-conclusao-e-scroll/README.md) | Tiago Martins | 2 |
| 39 | [Generalizar a entrega por link](39-projeto-por-link/README.md) | Mariana Rocha | 1 |
| 40 | [Documentar o estado da aplicação integrada](40-estado-da-versao/README.md) | Tiago Martins | 1 |
| 41 | [Proteger a integridade de aulas e inscrições](41-tipos-e-integridade/README.md) | Mariana Rocha | 2 |
| 42 | [Consolidar as migrações de publicação](42-relacoes-normalizadas/README.md) | Tiago Martins | 31 |
| 43 | [Testar a migração com uma base legada preenchida](43-testar-migracao/README.md) | Mariana Rocha | 2 |
| 44 | [Documentar o modelo e o dicionário de dados](44-documentar-modelo-final/README.md) | Tiago Martins | 3 |

## Verificação da entrega

O bundle, a aplicação dos 44 patches e a preparação dos 44 commits a partir das pastas produzem a mesma árvore final. A comparação com a versão de trabalho aceita a diferença entre finais de linha LF e CRLF em texto.

A base começa com três tabelas da aplicação e chega a 37 na etapa 28, além do registo de migrações. A transição das etapas 41 e 42 preservou os registos criados durante o percurso. A base evoluída e a instalação de raiz coincidiram em colunas, vistas, índices, restrições, funções e regras de integridade.

A API arrancou nas etapas 32, 38 e 44. A interface final compilou e foram testados no navegador a autenticação, os cursos, a conclusão de aulas, os questionários e as entregas por link.
