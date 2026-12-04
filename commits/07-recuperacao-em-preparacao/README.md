# 07 · Preparar as páginas de recuperação da palavra-passe

[Índice da evolução](../README.md) · [Etapa anterior](../06-formularios-de-acesso/README.md) · [Etapa seguinte](../08-regras-de-aprendizagem/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 9 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 11 do histórico de demonstração de origem.

## O que muda

Guardar no código o trabalho preparatório para pedir uma ligação e definir uma nova palavra-passe, junto à configuração de e-mail. Na aplicação atual os dois endereços redirecionam para a entrada.

## Como confirmar

Abre os endereços de recuperação e confirma que encaminham para a página de entrada.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 07.

~~~powershell
git add -A
git commit -m "Preparar as páginas de recuperação da palavra-passe"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/Card/Card.css
- Adicionado · frontend/src/components/Card/Card.jsx
- Adicionado · frontend/src/components/Card/index.js
- Adicionado · frontend/src/pages/ForgotPasswordPage/ForgotPasswordPage.css
- Adicionado · frontend/src/pages/ForgotPasswordPage/ForgotPasswordPage.jsx
- Adicionado · frontend/src/pages/ForgotPasswordPage/index.js
- Adicionado · frontend/src/pages/ResetPasswordPage/ResetPasswordPage.css
- Adicionado · frontend/src/pages/ResetPasswordPage/ResetPasswordPage.jsx
- Adicionado · frontend/src/pages/ResetPasswordPage/index.js

[Guia relacionado](../guias/api-e-permissoes.md)
