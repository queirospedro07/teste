# 36 · Reforçar o arranque de produção e a compatibilidade das migrações

[Índice da evolução](../README.md) · [Etapa anterior](../35-registo-sem-autopreenchimento/README.md) · [Etapa seguinte](../37-navegador-e-dependencias/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 6 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Alterações presentes na versão de trabalho do projeto.

## O que muda

Atualizar dependências do servidor, declarar o transporte de e-mail usado pelo módulo preparatório e recusar bases com contas de demonstração em produção. Aceitar finais de linha equivalentes durante a verificação de migrações.

## Como confirmar

Com uma base temporária, verifica a aplicação das migrações, os formatos LF e CRLF e a recusa de arranque caso existam contas de demonstração.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Foram executados estes comandos em `backend` para atualizar as dependências e voltar a gravar `package-lock.json`.

~~~powershell
npm.cmd install socket.io@^4.8.4 --no-fund --no-audit
npm.cmd update engine.io socket.io-adapter ws --no-fund --no-audit
npm.cmd install nodemailer@^10.6.2 --no-fund --no-audit
~~~

Para reproduzir as versões exatas desta etapa, mantém o lockfile fornecido e corre `npm.cmd ci` em `backend`. Com uma base e um ambiente de teste configurados, `npm.cmd run migrate` aplica as migrações pendentes e `npm.cmd run production:check` verifica a configuração e a presença de contas de demonstração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 36.

~~~powershell
git add -A
git commit -m "Reforçar o arranque de produção e a compatibilidade das migrações"
~~~

## Ficheiros do commit

- Alterado · backend/check-production.js
- Alterado · backend/package-lock.json
- Alterado · backend/package.json
- Alterado · backend/src/config/production.js
- Alterado · backend/src/database/schema.js
- Alterado · backend/src/server.js

[Guia relacionado](../guias/publicacao-e-testes.md)
