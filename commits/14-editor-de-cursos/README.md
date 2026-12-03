# 14 · Construir o editor e a configuração de preços

[Índice da evolução](../README.md) · [Etapa anterior](../13-api-de-formadores/README.md) · [Etapa seguinte](../15-estudio-do-formador/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 7 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 19 do histórico de demonstração de origem.

## O que muda

Organizar o preenchimento do curso, a edição de módulos e aulas, e os campos de preço, incluindo referência quando aplicável. O envio para revisão transforma o rascunho em candidato a publicação.

## Como confirmar

Cria um rascunho, guarda alterações num módulo e volta a abrir o editor antes de o submeter.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 14.

~~~powershell
git add -A
git commit -m "Construir o editor e a configuração de preços"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/CoursePriceFields/CoursePriceFields.css
- Adicionado · frontend/src/components/CoursePriceFields/CoursePriceFields.jsx
- Adicionado · frontend/src/components/CourseReviewPanel/CourseReviewPanel.css
- Adicionado · frontend/src/components/CourseReviewPanel/CourseReviewPanel.jsx
- Adicionado · frontend/src/pages/CourseEditorPage/CourseEditorPage.css
- Adicionado · frontend/src/pages/CourseEditorPage/CourseEditorPage.jsx
- Adicionado · frontend/src/pages/CourseEditorPage/index.js

[Guia relacionado](../guias/aprendizagem.md)
