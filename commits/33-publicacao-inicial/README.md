# 33 · Configurar a compilação e a publicação

[Índice da evolução](../README.md) · [Etapa anterior](../32-arranque-no-windows/README.md) · [Etapa seguinte](../34-instalacao-e-pgadmin/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 2 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 40 do histórico de demonstração de origem.

## O que muda

Definir a configuração da Vercel e do Render sobre a aplicação já integrada. Os metadados e o endereço público são definidos no momento da compilação.

## Como confirmar

Compila a interface com endereços de teste e confirma que uma rota interna é servida pelo frontend estático.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

A compilação gera `frontend/dist`, incluindo os ficheiros da interface, `dist/index.html`, `dist/robots.txt` e `dist/sitemap.xml`. Corre da raiz do projeto.

~~~powershell
npm.cmd --prefix frontend ci
$env:VITE_SITE_URL = 'https://nexo.example.test'
npm.cmd --prefix frontend run build
~~~

O valor de exemplo permite verificar localmente a origem usada nos metadados. Para publicar, usa o domínio real. `site-metadata.js` e `vite.config.js` vêm da etapa 32. `vercel.json` e `render.yaml` configuram os serviços publicados. `frontend/dist` é regenerada no deploy e fica fora do Git.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 33.

~~~powershell
git add -A
git commit -m "Configurar a compilação e a publicação"
~~~

## Ficheiros do commit

- Adicionado · frontend/vercel.json
- Adicionado · render.yaml

[Guia relacionado](../guias/publicacao-e-testes.md)
