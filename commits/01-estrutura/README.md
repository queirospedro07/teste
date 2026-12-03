# 01 · Preparar a estrutura e as dependências

[Índice da evolução](../README.md) · [Etapa seguinte](../02-postgresql-inicial/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 7 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 01 do histórico de demonstração de origem.

## O que muda

Separar a interface Vite da API Express e fixar as dependências com os respetivos ficheiros de versões. Os exemplos de configuração e as exclusões do Git definem o que pertence ao projeto.

## Como confirmar

Abre os dois package.json e identifica os comandos de arranque e compilação. Confirma que as configurações privadas ficam fora do Git.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Os dois `package-lock.json` são produzidos pelo npm a partir dos respetivos `package.json`. Para gerar um lockfile a partir de cada manifesto, corre da raiz de uma cópia de trabalho.

~~~powershell
npm.cmd --prefix backend install --package-lock-only
npm.cmd --prefix frontend install --package-lock-only
~~~

Para instalar **as versões já fixadas nesta etapa**, usa `npm.cmd --prefix backend ci` e `npm.cmd --prefix frontend ci`. Os lockfiles fornecidos são a referência exata do commit. Uma nova resolução pode escolher versões diferentes dentro dos intervalos do manifesto. Os manifestos, `.gitignore` e os exemplos de ambiente são ficheiros de configuração editados no projeto.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 01.

~~~powershell
git add -A
git commit -m "Preparar a estrutura e as dependências"
~~~

## Ficheiros do commit

- Adicionado · .gitignore
- Adicionado · backend/.env.example
- Adicionado · backend/package-lock.json
- Adicionado · backend/package.json
- Adicionado · frontend/.env.example
- Adicionado · frontend/package-lock.json
- Adicionado · frontend/package.json

[Guia relacionado](../guias/arquitetura.md)
