# 20 · Apresentar a biblioteca, o progresso e os certificados

[Índice da evolução](../README.md) · [Etapa anterior](../19-certificados/README.md) · [Etapa seguinte](../21-comunidades-e-permissoes/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 17 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 26 do histórico de demonstração de origem.

## O que muda

Reunir os cursos inscritos, o avanço guardado e as credenciais do aluno. O painel dá acesso à aprendizagem, enquanto a biblioteca permite reorganizar os cursos visíveis.

## Como confirmar

Conclui uma aula e confirma a continuidade no painel e na biblioteca após atualizar a página.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 20.

~~~powershell
git add -A
git commit -m "Apresentar a biblioteca, o progresso e os certificados"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/CourseCompletion/CourseCompletion.css
- Adicionado · frontend/src/components/CourseCompletion/CourseCompletion.jsx
- Adicionado · frontend/src/components/CourseProgressChart/CourseProgressChart.css
- Adicionado · frontend/src/components/CourseProgressChart/CourseProgressChart.jsx
- Adicionado · frontend/src/components/CourseProgressChart/index.js
- Adicionado · frontend/src/components/ProgressBar/ProgressBar.css
- Adicionado · frontend/src/components/ProgressBar/ProgressBar.jsx
- Adicionado · frontend/src/components/ProgressBar/index.js
- Adicionado · frontend/src/pages/CertificateViewPage/CertificateViewPage.css
- Adicionado · frontend/src/pages/CertificateViewPage/CertificateViewPage.jsx
- Adicionado · frontend/src/pages/CertificateViewPage/index.js
- Adicionado · frontend/src/pages/DashboardPage/DashboardPage.css
- Adicionado · frontend/src/pages/DashboardPage/DashboardPage.jsx
- Adicionado · frontend/src/pages/DashboardPage/index.js
- Adicionado · frontend/src/pages/LibraryPage/LibraryPage.css
- Adicionado · frontend/src/pages/LibraryPage/LibraryPage.jsx
- Adicionado · frontend/src/pages/LibraryPage/index.js

[Guia relacionado](../guias/interface.md)
