# 30 · Preparar os cursos e as contas de demonstração

[Índice da evolução](../README.md) · [Etapa anterior](../29-paginas-publicas/README.md) · [Etapa seguinte](../31-integracao-da-aplicacao/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 3 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 36 do histórico de demonstração de origem.

## O que muda

Carregar cinco cursos de exemplo, contas e conteúdos numa base local. A operação está separada do arranque de produção e foi concebida para ser repetida sem duplicar cursos.

## Como confirmar

Em Windows, executa a seed duas vezes numa base local de teste e confirma que a lista de cursos não duplica.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Para inserir os exemplos na mesma base que tens usado desde o commit 02, corre da raiz, no terminal em que já definiste `DATABASE_URL`.

~~~powershell
node .\backend\src\database\prepare.js
~~~

Se quiseres usar a base que o arranque local gere por si, a partir do commit 32 podes correr, num terminal sem `DATABASE_URL` definido.

~~~powershell
.\start.bat --seed
~~~

O comando executa a preparação e grava os cursos, aulas e contas de exemplo no PostgreSQL local. `demoData.js` e `demoCurricula.js` são os ficheiros de entrada que definem esses conteúdos.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 30.

~~~powershell
git add -A
git commit -m "Preparar os cursos e as contas de demonstração"
~~~

## Ficheiros do commit

- Adicionado · backend/src/database/demoCurricula.js
- Adicionado · backend/src/database/demoData.js
- Adicionado · backend/src/database/prepare.js

[Guia relacionado](../guias/demonstracao.md)
