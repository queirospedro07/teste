# 10 · Integrar pesquisa global, notificações e metadados

[Índice da evolução](../README.md) · [Etapa anterior](../09-identidade-e-navegacao/README.md) · [Etapa seguinte](../11-api-de-cursos/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 14 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 14 do histórico de demonstração de origem.

## O que muda

Juntar a pesquisa na navegação, a apresentação de avisos de conta e os metadados das páginas. As notificações persistentes são separadas dos alertas momentâneos da interface.

## Como confirmar

Pesquisa um curso, abre uma notificação e confirma a atualização do estado de leitura quando houver uma notificação disponível.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Evolução da base de dados

Acrescenta notificações persistentes por utilizador.

**Tabelas adicionadas** · `notificacoes`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 10.

~~~powershell
git add -A
git commit -m "Integrar pesquisa global, notificações e metadados"
~~~

## Ficheiros do commit

- Adicionado · backend/src/database/migrations/001_10_notificacoes.sql
- Adicionado · frontend/src/components/Dialog/Dialog.css
- Adicionado · frontend/src/components/Dialog/Dialog.jsx
- Adicionado · frontend/src/components/Dialog/index.js
- Adicionado · frontend/src/components/GlobalSearch/GlobalSearch.css
- Adicionado · frontend/src/components/GlobalSearch/GlobalSearch.jsx
- Adicionado · frontend/src/components/GlobalSearch/index.js
- Adicionado · frontend/src/components/Notifications/Notifications.css
- Adicionado · frontend/src/components/Notifications/Notifications.jsx
- Adicionado · frontend/src/components/SEO/SEO.jsx
- Adicionado · frontend/src/components/SEO/index.js
- Adicionado · frontend/src/pages/NotFoundPage/NotFoundPage.css
- Adicionado · frontend/src/pages/NotFoundPage/NotFoundPage.jsx
- Adicionado · frontend/src/pages/NotFoundPage/index.js

[Guia relacionado](../guias/interface.md)
