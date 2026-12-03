# 34 · Documentar a instalação, o pgAdmin e a entrega

[Índice da evolução](../README.md) · [Etapa anterior](../33-publicacao-inicial/README.md) · [Etapa seguinte](../35-registo-sem-autopreenchimento/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 2 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 41, 42 do histórico de demonstração de origem.

## O que muda

Reunir as instruções para iniciar o projeto, aceder à base local com pgAdmin e configurar os serviços de produção. Registar o caráter demonstrativo do histórico.

## Como confirmar

Segue o guia de ligação local a partir da porta que a aplicação apresenta, sem expor ou copiar a credencial local.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 34.

~~~powershell
git add -A
git commit -m "Documentar a instalação, o pgAdmin e a entrega"
~~~

## Ficheiros do commit

- Adicionado · README.md
- Adicionado · docs/pgadmin.md

[Guia relacionado](../guias/base-de-dados.md)
