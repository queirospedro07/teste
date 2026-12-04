# 43 · Testar a migração com uma base legada preenchida

[Índice da evolução](../README.md) · [Etapa anterior](../42-relacoes-normalizadas/README.md) · [Etapa seguinte](../44-documentar-modelo-final/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 2 ficheiros · [Patch Git opcional](alteracoes.patch)

## O que muda

O teste cria uma base no modelo 008, insere dados, migra duas vezes e verifica tipos, materiais, relações, respostas, progresso e certificados. Exercita também as regras para mover aulas, módulos e inscrições e testa o registo com códigos válidos, inválidos e expirados.

## Como confirmar

Instala as dependências de desenvolvimento do backend e corre o teste. A base temporária do teste é separada da base da aplicação.

## Origem dos ficheiros e comandos

O comando cria e remove uma base PostgreSQL temporária para verificar a migração.

~~~powershell
npm.cmd --prefix backend ci
npm.cmd --prefix backend run test:database
~~~

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para o teu repositório, mantendo os caminhos. O [atalho de preparação](../README.md#fazer-os-commits-com-os-ficheiros) também pode copiar e preparar a etapa 43.

~~~powershell
git add -A
git commit -m "Testar a migração com uma base legada preenchida"
~~~

## Ficheiros do commit

- Alterado · backend/package.json
- Adicionado · backend/test/database-normalization.test.js

[Guia relacionado](../guias/base-de-dados.md)
