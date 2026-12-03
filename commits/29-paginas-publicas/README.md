# 29 · Criar a apresentação pública e as páginas institucionais

[Índice da evolução](../README.md) · [Etapa anterior](../28-apoio-e-pagamentos/README.md) · [Etapa seguinte](../30-dados-de-demonstracao/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 47 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 35 do histórico de demonstração de origem.

## O que muda

Construir a entrada pública, conteúdos de apresentação, privacidade e termos, com fontes e media próprios do projeto. Estas páginas começam a demonstrar o percurso até ao catálogo.

## Como confirmar

Abre a página inicial em desktop e telemóvel e confirma as ligações para catálogo, termos e privacidade.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

As fontes, os ícones, as imagens e o vídeo desta etapa são distribuídos como ficheiros finais em `frontend/public`. O histórico disponível não regista os comandos originais de exportação desses recursos. Para reproduzir esta etapa, copia os ficheiros fornecidos. A geração das versões publicadas de `robots.txt` e `sitemap.xml` aparece na [etapa 33](../33-publicacao-inicial/README.md).

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 29.

~~~powershell
git add -A
git commit -m "Criar a apresentação pública e as páginas institucionais"
~~~

## Ficheiros do commit

- Adicionado · frontend/public/avatar-default.svg
- Adicionado · frontend/public/avatars/iniciais/azul.svg
- Adicionado · frontend/public/avatars/iniciais/cinzento.svg
- Adicionado · frontend/public/avatars/iniciais/indigo.svg
- Adicionado · frontend/public/avatars/iniciais/laranja.svg
- Adicionado · frontend/public/avatars/iniciais/rosa.svg
- Adicionado · frontend/public/avatars/iniciais/turquesa.svg
- Adicionado · frontend/public/avatars/iniciais/verde.svg
- Adicionado · frontend/public/avatars/iniciais/violeta.svg
- Adicionado · frontend/public/favicon.ico
- Adicionado · frontend/public/favicon.svg
- Adicionado · frontend/public/fonts/Nexo-Bold.ttf
- Adicionado · frontend/public/fonts/Nexo-Medium.ttf
- Adicionado · frontend/public/fonts/Nexo-Regular.ttf
- Adicionado · frontend/public/fonts/nexo-bold-italic.ttf
- Adicionado · frontend/public/fonts/nexo-medium-italic.ttf
- Adicionado · frontend/public/fonts/nexo-regular-italic.ttf
- Adicionado · frontend/public/icon-192.png
- Adicionado · frontend/public/icon-512.png
- Adicionado · frontend/public/images/curso-sem-capa.svg
- Adicionado · frontend/public/images/landing/catalogo.webp
- Adicionado · frontend/public/images/landing/certificado.webp
- Adicionado · frontend/public/images/landing/comunidade.webp
- Adicionado · frontend/public/images/landing/curso.webp
- Adicionado · frontend/public/images/landing/programa.webp
- Adicionado · frontend/public/nexo-loop.mp4
- Adicionado · frontend/public/nexo-video-poster.webp
- Adicionado · frontend/public/nexo_wordmark.png
- Adicionado · frontend/public/nexo_wordmark.svg
- Adicionado · frontend/public/nexo_wordmark_dark.svg
- Adicionado · frontend/public/robots.txt
- Adicionado · frontend/public/site.webmanifest
- Adicionado · frontend/public/sitemap.xml
- Adicionado · frontend/src/components/PublicPages/CamposAcesso.jsx
- Adicionado · frontend/src/components/PublicPages/PublicPages.css
- Adicionado · frontend/src/components/PublicPages/PublicPages.jsx
- Adicionado · frontend/src/pages/FAQPage/FAQPage.css
- Adicionado · frontend/src/pages/FAQPage/FAQPage.jsx
- Adicionado · frontend/src/pages/FAQPage/index.js
- Adicionado · frontend/src/pages/HomePage/HomePage.css
- Adicionado · frontend/src/pages/HomePage/HomePage.jsx
- Adicionado · frontend/src/pages/HomePage/gradientReveal.js
- Adicionado · frontend/src/pages/HomePage/index.js
- Adicionado · frontend/src/pages/PrivacyPolicyPage/PrivacyPolicyPage.jsx
- Adicionado · frontend/src/pages/PrivacyPolicyPage/index.js
- Adicionado · frontend/src/pages/TermsPage/TermsPage.jsx
- Adicionado · frontend/src/pages/TermsPage/index.js

[Guia relacionado](../guias/interface.md)
