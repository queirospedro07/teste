# 02 · Preparar o PostgreSQL e criar as primeiras contas

[Índice da evolução](../README.md) · [Etapa anterior](../01-estrutura/README.md) · [Etapa seguinte](../03-componentes-de-interface/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 5 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 02, 03 do histórico de demonstração de origem.

## O que muda

Introduz a ligação ao PostgreSQL e o executor de migrações. O primeiro esquema contém contas, perfis e consentimentos.

## Como confirmar

Aplica a migração numa base vazia e confirma as três tabelas da aplicação. Verifica que `utilizadores.criado_em` é uma data com fuso horário e `utilizadores.esta_suspenso` é um valor booleano.

## Origem dos ficheiros e comandos

Os ficheiros SQL são escritos por etapa. Configura uma base vazia de desenvolvimento e corre da raiz.

~~~powershell
npm.cmd --prefix backend ci
npm.cmd --prefix backend run migrate
~~~

## Evolução da base de dados

Cria contas, perfis e consentimentos com datas com fuso horário, valores booleanos e unicidade de email e nome de utilizador sem distinguir maiúsculas.

**Tabelas adicionadas** · `utilizadores`, `perfis`, `consentimentos_utilizador`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 02.

~~~powershell
git add -A
git commit -m "Preparar o PostgreSQL e criar as primeiras contas"
~~~

## Ficheiros do commit

- Adicionado · backend/src/config/environment.js
- Adicionado · backend/src/database/connection.js
- Adicionado · backend/src/database/migrate.js
- Adicionado · backend/src/database/migrations/001_02_contas-e-perfis.sql
- Adicionado · backend/src/database/schema.js

[Guia relacionado](../guias/base-de-dados.md)
