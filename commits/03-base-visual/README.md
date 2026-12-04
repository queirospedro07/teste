# 03 · Preparar a base visual da interface

[Índice da evolução](../README.md) · [Etapa anterior](../02-postgresql-inicial/README.md) · [Etapa seguinte](../04-migracoes-e-progressao/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 2 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 04, 05 do histórico de demonstração de origem.

## O que muda

Cria o documento HTML e a folha de estilos global com as regras de base. Os componentes entram com os ecrãs que os usam.

## Como confirmar

Confirma o ponto de montagem da interface no HTML e os estilos globais no CSS.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 03.

~~~powershell
git add -A
git commit -m "Preparar a base visual da interface"
~~~

## Ficheiros do commit

- Adicionado · frontend/index.html
- Adicionado · frontend/src/index.css

[Guia relacionado](../guias/interface.md)
