# 06 · Criar formulários de entrada e confirmação de email

[Índice da evolução](../README.md) · [Etapa anterior](../05-contas-e-http/README.md) · [Etapa seguinte](../07-recuperacao-em-preparacao/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 16 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 10 do histórico de demonstração de origem.

## O que muda

Adiciona os ecrãs de entrada e registo. O formulário pede o código por email e usa-o para concluir a criação da conta.

## Como confirmar

Quando tiveres o arranque integrado da [etapa 32](../32-arranque-no-windows/README.md), testa o registo com um endereço a que tenhas acesso e entra com a conta confirmada.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 06.

~~~powershell
git add -A
git commit -m "Criar formulários de entrada e confirmação de email"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/Button/Button.css
- Adicionado · frontend/src/components/Button/Button.jsx
- Adicionado · frontend/src/components/Button/index.js
- Adicionado · frontend/src/components/CookieConsent/CookieConsent.css
- Adicionado · frontend/src/components/CookieConsent/CookieConsent.jsx
- Adicionado · frontend/src/components/CookieConsent/index.js
- Adicionado · frontend/src/components/ProtectedRoute/ProtectedRoute.css
- Adicionado · frontend/src/components/ProtectedRoute/ProtectedRoute.jsx
- Adicionado · frontend/src/components/ProtectedRoute/index.js
- Adicionado · frontend/src/components/Skeleton/Skeleton.css
- Adicionado · frontend/src/components/Skeleton/Skeleton.jsx
- Adicionado · frontend/src/components/Skeleton/index.js
- Adicionado · frontend/src/pages/LoginPage/LoginPage.jsx
- Adicionado · frontend/src/pages/LoginPage/index.js
- Adicionado · frontend/src/pages/RegisterPage/RegisterPage.jsx
- Adicionado · frontend/src/pages/RegisterPage/index.js

[Guia relacionado](../guias/interface.md)
