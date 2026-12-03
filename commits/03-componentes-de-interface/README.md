# 03 · Criar os componentes comuns da interface

[Índice da evolução](../README.md) · [Etapa anterior](../02-postgresql-inicial/README.md) · [Etapa seguinte](../04-migracoes-e-progressao/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 33 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 04, 05 do histórico de demonstração de origem.

## O que muda

Preparar botões, campos, cartões, seletores e janelas usados nos vários ecrãs. Centralizar também alertas, avatares e estados de carregamento.

## Como confirmar

Compara o uso dos controlos em autenticação e no catálogo. Navega por um diálogo com Tab e Esc quando a aplicação estiver montada.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 03.

~~~powershell
git add -A
git commit -m "Criar os componentes comuns da interface"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/Alerts/Alerts.css
- Adicionado · frontend/src/components/Alerts/Alerts.jsx
- Adicionado · frontend/src/components/Alerts/index.js
- Adicionado · frontend/src/components/AppState/AppState.css
- Adicionado · frontend/src/components/AppState/AppState.jsx
- Adicionado · frontend/src/components/AppState/index.js
- Adicionado · frontend/src/components/Avatar/Avatar.css
- Adicionado · frontend/src/components/Avatar/Avatar.jsx
- Adicionado · frontend/src/components/Avatar/index.js
- Adicionado · frontend/src/components/Badge/Badge.css
- Adicionado · frontend/src/components/Badge/Badge.jsx
- Adicionado · frontend/src/components/Badge/index.js
- Adicionado · frontend/src/components/Button/Button.css
- Adicionado · frontend/src/components/Button/Button.jsx
- Adicionado · frontend/src/components/Button/index.js
- Adicionado · frontend/src/components/Card/Card.css
- Adicionado · frontend/src/components/Card/Card.jsx
- Adicionado · frontend/src/components/Card/index.js
- Adicionado · frontend/src/components/Dialog/Dialog.css
- Adicionado · frontend/src/components/Dialog/Dialog.jsx
- Adicionado · frontend/src/components/Dialog/index.js
- Adicionado · frontend/src/components/ProgressBar/ProgressBar.css
- Adicionado · frontend/src/components/ProgressBar/ProgressBar.jsx
- Adicionado · frontend/src/components/ProgressBar/index.js
- Adicionado · frontend/src/components/Select/Select.css
- Adicionado · frontend/src/components/Select/Select.jsx
- Adicionado · frontend/src/components/Select/index.js
- Adicionado · frontend/src/components/Skeleton/Skeleton.css
- Adicionado · frontend/src/components/Skeleton/Skeleton.jsx
- Adicionado · frontend/src/components/Skeleton/index.js
- Adicionado · frontend/src/components/StatusPage/StatusPage.css
- Adicionado · frontend/src/components/StatusPage/StatusPage.jsx
- Adicionado · frontend/src/components/StatusPage/index.js

[Guia relacionado](../guias/interface.md)
