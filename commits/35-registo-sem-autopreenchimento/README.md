# 35 · Remover o preenchimento de teste do registo

[Índice da evolução](../README.md) · [Etapa anterior](../34-instalacao-e-pgadmin/README.md) · [Etapa seguinte](../36-producao-e-migracoes/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 2 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Alterações presentes na versão de trabalho do projeto.

## O que muda

Retirar o controlo que inseria dados de teste, a geração desses valores e os estilos exclusivos. O formulário continua a validar os campos e a aceitação dos termos.

## Como confirmar

Abre /registar em ambiente local. Confirma que os campos se preenchem manualmente e que o botão de teste já não aparece.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 35.

~~~powershell
git add -A
git commit -m "Remover o preenchimento de teste do registo"
~~~

## Ficheiros do commit

- Alterado · frontend/src/components/PublicPages/PublicPages.css
- Alterado · frontend/src/pages/RegisterPage/RegisterPage.jsx

[Guia relacionado](../guias/interface.md)
