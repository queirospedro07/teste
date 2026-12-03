# 06 · Criar os formulários de entrada e registo

[Índice da evolução](../README.md) · [Etapa anterior](../05-contas-e-http/README.md) · [Etapa seguinte](../07-recuperacao-em-preparacao/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 10 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 10 do histórico de demonstração de origem.

## O que muda

Criar as páginas e os controlos de acesso, com identificação por e-mail ou nome de utilizador, requisitos da palavra-passe e apresentação de erros por campo.

## Como confirmar

Em /registar, tenta submeter palavras-passe diferentes e verifica se o campo fica identificado. Confirma que /entrar aceita o nome de utilizador.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 06.

~~~powershell
git add -A
git commit -m "Criar os formulários de entrada e registo"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/CookieConsent/CookieConsent.css
- Adicionado · frontend/src/components/CookieConsent/CookieConsent.jsx
- Adicionado · frontend/src/components/CookieConsent/index.js
- Adicionado · frontend/src/components/ProtectedRoute/ProtectedRoute.css
- Adicionado · frontend/src/components/ProtectedRoute/ProtectedRoute.jsx
- Adicionado · frontend/src/components/ProtectedRoute/index.js
- Adicionado · frontend/src/pages/LoginPage/LoginPage.jsx
- Adicionado · frontend/src/pages/LoginPage/index.js
- Adicionado · frontend/src/pages/RegisterPage/RegisterPage.jsx
- Adicionado · frontend/src/pages/RegisterPage/index.js

[Guia relacionado](../guias/interface.md)
