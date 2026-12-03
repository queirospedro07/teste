# 32 · Ligar a API, a interface e o PostgreSQL no Windows

[Índice da evolução](../README.md) · [Etapa anterior](../31-integracao-da-aplicacao/README.md) · [Etapa seguinte](../33-publicacao-inicial/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 6 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 39 do histórico de demonstração de origem.

## O que muda

Coordenar a instalação inicial, a base local, as portas e a abertura da interface com `start.bat`. O Vite já conhece o endereço local da API, pelo que a interface e o servidor podem funcionar juntos a partir desta etapa.

## Como confirmar

Arranca com `start.bat` e verifica o URL apresentado e a resposta de `/api/estado`. Se já manténs a base de evolução aberta, usa o terminal onde definiste `DATABASE_URL` para ligar a aplicação à mesma base. Termina a aplicação com Ctrl+C.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Da raiz do NEXO, corre o arranque. Para indicar a primeira porta a tentar, usa a segunda variante.

~~~powershell
.\start.bat
.\start.bat --port 5180
~~~

Na primeira execução, o arranque pode instalar as dependências e preparar os ficheiros do PostgreSQL local em `backend/data`. Escolhe uma das duas variantes para cada execução. A base local e as dependências instaladas são resultados do arranque e ficam fora do commit.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 32.

~~~powershell
git add -A
git commit -m "Ligar a API, a interface e o PostgreSQL no Windows"
~~~

## Ficheiros do commit

- Adicionado · backend/src/app.js
- Adicionado · backend/src/server.js
- Adicionado · backend/start-local.js
- Adicionado · frontend/site-metadata.js
- Adicionado · frontend/vite.config.js
- Adicionado · start.bat

[Guia relacionado](../guias/publicacao-e-testes.md)
