# 41 · Proteger a integridade de aulas e inscrições

[Índice da evolução](../README.md) · [Etapa anterior](../40-estado-da-versao/README.md) · [Etapa seguinte](../42-relacoes-normalizadas/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 2 ficheiros · [Patch Git opcional](alteracoes.patch)

## O que muda

Acrescenta regras que mantêm as aulas e o progresso no curso correto. Regista no PostgreSQL a equivalência entre os SQL faseados e as migrações de publicação.

## Como confirmar

Na base usada desde o início, aplica a etapa e confirma que as dezassete migrações oficiais estão registadas em `nexo_migrations`.

## Origem dos ficheiros e comandos

A migração acrescenta as regras de integridade e valida os ficheiros faseados antes de registar o esquema oficial.

## Evolução da base de dados

Mantém a mesma ligação PostgreSQL. Acrescenta regras que mantêm as aulas e o progresso no curso correto. Regista no PostgreSQL a equivalência entre os SQL faseados e as migrações de publicação.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para o teu repositório, mantendo os caminhos. O [atalho de preparação](../README.md#fazer-os-commits-com-os-ficheiros) também pode copiar e preparar a etapa 41.

~~~powershell
git add -A
git commit -m "Proteger a integridade de aulas e inscrições"
~~~

## Ficheiros do commit

- Adicionado · backend/src/database/migrations/001_41_integridade-do-percurso.sql
- Adicionado · backend/src/database/migrations/001_41_registar-esquema.sql

[Guia relacionado](../guias/base-de-dados.md)
