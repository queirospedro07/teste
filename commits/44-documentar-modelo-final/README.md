# 44 · Documentar o modelo e o dicionário de dados

[Índice da evolução](../README.md) · [Etapa anterior](../43-testar-migracao/README.md) · [Etapa seguinte](../45-consolidar-migracoes/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 3 ficheiros · [Patch Git opcional](alteracoes.patch)

## O que muda

Explica a terceira forma normal aplicada ao NEXO e lista tipos, nulabilidade, valores predefinidos, chaves e restrições da base final. Documenta a passagem do formato anterior para o novo.

## Como confirmar

Compara o dicionário com a definição da base no pgAdmin e repete os testes da etapa 43.

## Origem dos ficheiros e comandos

O dicionário foi extraído do catálogo PostgreSQL depois da migração. Consulta as colunas com SELECT * FROM information_schema.columns WHERE table_schema = 'public'; e as restrições via pg_get_constraintdef.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para o teu repositório, mantendo os caminhos. O [atalho de preparação](../README.md#fazer-os-commits-com-os-ficheiros) também pode copiar e preparar a etapa 44.

~~~powershell
git add -A
git commit -m "Documentar o modelo e o dicionário de dados"
~~~

## Ficheiros do commit

- Alterado · README.md
- Adicionado · docs/dicionario-postgresql.md
- Adicionado · docs/modelo-de-dados.md

[Guia relacionado](../guias/base-de-dados.md)
