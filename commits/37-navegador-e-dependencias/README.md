# 37 · Atualizar o cliente e corrigir vídeo e ligações em produção

[Índice da evolução](../README.md) · [Etapa anterior](../36-producao-e-migracoes/README.md) · [Etapa seguinte](../38-conclusao-e-scroll/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 5 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Alterações presentes na versão de trabalho do projeto.

## O que muda

Atualizar o encaminhamento e o cliente Socket.IO, prever alternativa de transporte e validar os endereços de publicação. Carregar a API do YouTube por HTTPS e permitir essa origem na política de segurança.

## Como confirmar

Compila a interface e abre uma aula de vídeo para verificar o carregamento por HTTPS. Confirma que a compilação da Vercel em produção rejeita variáveis obrigatórias ausentes.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Os comandos foram executados em `frontend`. A restrição de `ws` para `engine.io-client` foi corrigida diretamente em `package.json` antes do comando `npm update`.

~~~powershell
npm.cmd install react-router-dom@^7.18.7 socket.io-client@^4.8.4 --no-fund --no-audit
npm.cmd update engine.io-client ws --no-fund --no-audit
npm.cmd uninstall youtube-player --no-fund --no-audit
~~~

O npm atualizou `package-lock.json`. Para instalar as versões exatas e gerar a interface, corre `npm.cmd ci` e `npm.cmd run build` em `frontend`. O código do leitor, a configuração de publicação e a ligação do socket foram editados no projeto.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 37.

~~~powershell
git add -A
git commit -m "Atualizar o cliente e corrigir vídeo e ligações em produção"
~~~

## Ficheiros do commit

- Alterado · frontend/package-lock.json
- Alterado · frontend/package.json
- Alterado · frontend/src/components/LessonVideoPlayer/LessonVideoPlayer.jsx
- Alterado · frontend/src/contexts/SocketContext.jsx
- Alterado · frontend/vite.config.js

[Guia relacionado](../guias/publicacao-e-testes.md)
