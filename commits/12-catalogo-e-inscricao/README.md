# 12 · Construir a exploração, o detalhe e a inscrição

[Índice da evolução](../README.md) · [Etapa anterior](../11-api-de-cursos/README.md) · [Etapa seguinte](../13-api-de-formadores/README.md)

**Perfil de demonstração** · Tiago Martins  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 22 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 16, 17 do histórico de demonstração de origem.

## O que muda

Levar o catálogo à interface com resultados de pesquisa, detalhe, conteúdo, preço e inscrição. A inscrição gratuita abre o leitor e o acesso pago segue as regras disponíveis no ambiente.

## Como confirmar

Abre um curso gratuito, inscreve-te e procura-o na biblioteca. Em produção, abre um curso pago e verifica a informação de indisponibilidade de pagamento.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Esta etapa traz alterações diretas ao código, aos estilos ou à documentação. Os ficheiros de `ficheiros/` já estão prontos para copiar e não precisam de um comando de geração.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 12.

~~~powershell
git add -A
git commit -m "Construir a exploração, o detalhe e a inscrição"
~~~

## Ficheiros do commit

- Adicionado · frontend/src/components/Badge/Badge.css
- Adicionado · frontend/src/components/Badge/Badge.jsx
- Adicionado · frontend/src/components/Badge/index.js
- Adicionado · frontend/src/components/CourseCard/CourseCard.css
- Adicionado · frontend/src/components/CourseCard/CourseCard.jsx
- Adicionado · frontend/src/components/CourseEnrollmentDialog/CourseEnrollmentDialog.css
- Adicionado · frontend/src/components/CourseEnrollmentDialog/CourseEnrollmentDialog.jsx
- Adicionado · frontend/src/components/CourseEnrollmentDialog/index.js
- Adicionado · frontend/src/components/CourseReview/CourseReview.css
- Adicionado · frontend/src/components/CourseReview/CourseReview.jsx
- Adicionado · frontend/src/components/Select/Select.css
- Adicionado · frontend/src/components/Select/Select.jsx
- Adicionado · frontend/src/components/Select/index.js
- Adicionado · frontend/src/pages/CourseDetailsPage/CourseDetailsPage.css
- Adicionado · frontend/src/pages/CourseDetailsPage/CourseDetailsPage.jsx
- Adicionado · frontend/src/pages/CourseDetailsPage/index.js
- Adicionado · frontend/src/pages/DiscoverSpacesPage/DiscoverSpacesPage.css
- Adicionado · frontend/src/pages/DiscoverSpacesPage/DiscoverSpacesPage.jsx
- Adicionado · frontend/src/pages/DiscoverSpacesPage/index.js
- Adicionado · frontend/src/pages/SearchResultsPage/SearchResultsPage.css
- Adicionado · frontend/src/pages/SearchResultsPage/SearchResultsPage.jsx
- Adicionado · frontend/src/pages/SearchResultsPage/index.js

[Guia relacionado](../guias/aprendizagem.md)
