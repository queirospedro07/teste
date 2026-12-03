# 04 · Organizar as ligações externas dos perfis

[Índice da evolução](../README.md) · [Etapa anterior](../03-componentes-de-interface/README.md) · [Etapa seguinte](../05-contas-e-http/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 1 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 06, 07 do histórico de demonstração de origem.

## O que muda

Guarda uma ligação por rede e por perfil. As vistas de leitura passam a apresentar website, GitHub e LinkedIn a partir dessa relação.

## Como confirmar

Confirma que o mesmo perfil pode guardar ligações para redes diferentes e que só aceita uma ligação por rede.

## Origem dos ficheiros e comandos

O SQL cria a relação de ligações externas e as vistas usadas por perfis.

## Evolução da base de dados

Guarda uma ligação por rede e por perfil. As vistas de leitura passam a apresentar website, GitHub e LinkedIn a partir dessa relação.

**Tabelas adicionadas** · `perfil_ligacoes`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 04.

~~~powershell
git add -A
git commit -m "Organizar as ligações externas dos perfis"
~~~

## Ficheiros do commit

- Adicionado · backend/src/database/migrations/001_04_ligacoes-de-perfil.sql

[Guia relacionado](../guias/base-de-dados.md)
