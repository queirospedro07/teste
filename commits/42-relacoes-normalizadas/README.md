# 42 · Consolidar as migrações de publicação

[Índice da evolução](../README.md) · [Etapa anterior](../41-tipos-e-integridade/README.md) · [Etapa seguinte](../43-testar-migracao/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 18 ficheiros · [Patch Git opcional](alteracoes.patch)

## O que muda

Troca os ficheiros SQL de aprendizagem pelos dezoito ficheiros oficiais. A migração 018 acrescenta a confirmação de email a instalações anteriores. Uma base faseada reutiliza os registos da etapa 41.

## Como confirmar

Executa a migração na base evoluída e confirma que os registos de aprendizagem continuam disponíveis.

## Origem dos ficheiros e comandos

Os dezoito SQL oficiais passam a acompanhar a aplicação. Aplica primeiro a etapa 41 na base de evolução.

## Evolução da base de dados

Mantém a mesma ligação PostgreSQL. Troca os ficheiros SQL de aprendizagem pelos dezoito ficheiros oficiais. A migração 018 acrescenta a confirmação de email a instalações anteriores. Uma base faseada reutiliza os registos da etapa 41.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para o teu repositório, mantendo os caminhos. Remove os SQL faseados listados em [remover.txt](remover.txt). O [atalho de preparação](../README.md#fazer-os-commits-com-os-ficheiros) também pode preparar a etapa 42.

~~~powershell
git rm -- (Get-Content -LiteralPath (Join-Path $entrega '42-relacoes-normalizadas/remover.txt'))
git add -A
git commit -m "Consolidar as migrações de publicação"
~~~

## Ficheiros do commit

- Removido · backend/src/database/migrations/001_02_contas-e-perfis.sql
- Removido · backend/src/database/migrations/001_04_ligacoes-de-perfil.sql
- Removido · backend/src/database/migrations/001_05_confirmacao-email.sql
- Removido · backend/src/database/migrations/001_08_cursos-e-inscricoes.sql
- Removido · backend/src/database/migrations/001_10_notificacoes.sql
- Removido · backend/src/database/migrations/001_11_avaliacoes-de-curso.sql
- Removido · backend/src/database/migrations/001_13_colaboradores.sql
- Removido · backend/src/database/migrations/001_15_candidaturas.sql
- Removido · backend/src/database/migrations/001_16_questionarios-projetos-e-notas.sql
- Removido · backend/src/database/migrations/001_19_certificados.sql
- Removido · backend/src/database/migrations/001_21_espacos-canais-e-mensagens.sql
- Removido · backend/src/database/migrations/001_25_perfis-sociais-e-mensagens-diretas.sql
- Removido · backend/src/database/migrations/001_28_pagamentos-simulados.sql
- Removido · backend/src/database/migrations/001_41_integridade-do-percurso.sql
- Removido · backend/src/database/migrations/001_41_registar-esquema.sql
- Adicionado · backend/src/database/migrations/001_initial.sql
- Adicionado · backend/src/database/migrations/002_concurrency.sql
- Adicionado · backend/src/database/migrations/003_initial_avatars.sql
- Adicionado · backend/src/database/migrations/004_admin_teaching.sql
- Adicionado · backend/src/database/migrations/005_consultas_portugues.sql
- Adicionado · backend/src/database/migrations/006_atualizar_consultas_portugues.sql
- Adicionado · backend/src/database/migrations/007_preco_referencia.sql
- Adicionado · backend/src/database/migrations/008_progressao_cursos.sql
- Adicionado · backend/src/database/migrations/009_tipos_e_integridade.sql
- Adicionado · backend/src/database/migrations/010_relacoes_normalizadas.sql
- Adicionado · backend/src/database/migrations/011_questionarios_normalizados.sql
- Adicionado · backend/src/database/migrations/012_respostas_normalizadas.sql
- Adicionado · backend/src/database/migrations/013_catalogo_e_progresso_normalizados.sql
- Adicionado · backend/src/database/migrations/014_ficheiros_e_opcoes_de_resposta.sql
- Adicionado · backend/src/database/migrations/015_integridade_do_percurso.sql
- Adicionado · backend/src/database/migrations/016_remover_metricas_de_estudo.sql
- Adicionado · backend/src/database/migrations/017_remover_campos_sem_efeito.sql
- Adicionado · backend/src/database/migrations/018_confirmacao_email.sql

[Guia relacionado](../guias/base-de-dados.md)
