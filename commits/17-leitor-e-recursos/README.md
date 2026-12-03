# 17 · Montar o leitor, o vídeo e os recursos

[Índice da evolução](../README.md) · [Etapa anterior](../16-avaliacoes-e-notas/README.md) · [Etapa seguinte](../18-interface-de-avaliacoes/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 15 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 23 do histórico de demonstração de origem.

## O que muda

Apresentar o programa, mostrar cada tipo de aula e integrar materiais, notas e vídeo. O leitor usa o estado da inscrição para mostrar o avanço e o bloqueio de aulas.

## Como confirmar

Abre uma aula de vídeo e uma de recursos e compara os controlos apresentados e o acesso pelos menus.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 17.

~~~powershell
git add -A
git commit -m "Montar o leitor, o vídeo e os recursos"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/CourseDocumentsView/CourseDocumentsView.css
- Adicionado · frontend/src/components/CourseDocumentsView/CourseDocumentsView.jsx
- Adicionado · frontend/src/components/CourseDocumentsView/index.js
- Adicionado · frontend/src/components/LessonNotesTab/LessonNotesTab.css
- Adicionado · frontend/src/components/LessonNotesTab/LessonNotesTab.jsx
- Adicionado · frontend/src/components/LessonNotesTab/index.js
- Adicionado · frontend/src/components/LessonResourcesTab/LessonResourcesTab.css
- Adicionado · frontend/src/components/LessonResourcesTab/LessonResourcesTab.jsx
- Adicionado · frontend/src/components/LessonResourcesTab/index.js
- Adicionado · frontend/src/components/LessonVideoPlayer/LessonVideoPlayer.css
- Adicionado · frontend/src/components/LessonVideoPlayer/LessonVideoPlayer.jsx
- Adicionado · frontend/src/components/LessonVideoPlayer/index.js
- Adicionado · frontend/src/pages/CoursePlayerPage/CoursePlayerPage.css
- Adicionado · frontend/src/pages/CoursePlayerPage/CoursePlayerPage.jsx
- Adicionado · frontend/src/pages/CoursePlayerPage/index.js

[Guia relacionado](../guias/aprendizagem.md)
