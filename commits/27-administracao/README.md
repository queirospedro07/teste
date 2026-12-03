# 27 · Organizar as ferramentas administrativas e os comandos de conta

[Índice da evolução](../README.md) · [Etapa anterior](../26-perfil-e-definicoes/README.md) · [Etapa seguinte](../28-apoio-e-pagamentos/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 6 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 33 do histórico de demonstração de origem.

## O que muda

Disponibilizar aprovação e rejeição de cursos e candidaturas, gestão de papéis e suspensão. Os comandos locais apoiam a criação ou promoção de uma conta administrativa.

## Como confirmar

Verifica que o painel é inacessível a uma conta de aluno. Usa uma base descartável para testar a transição de papel.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

Em `backend`, com a ligação à base configurada, os comandos seguintes atuam sobre registos de contas. Para criar, configura `ADMIN_EMAIL`, `ADMIN_USERNAME` e `ADMIN_PASSWORD` no ambiente. Para promover, substitui `nome_utilizador` por uma conta existente na base de teste.

~~~powershell
npm.cmd --prefix backend run admin:create
npm.cmd --prefix backend run account:promote -- nome_utilizador
~~~

Os comandos criam ou atualizam registos no PostgreSQL. Os scripts já estão incluídos na pasta da etapa.

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 27.

~~~powershell
git add -A
git commit -m "Organizar as ferramentas administrativas e os comandos de conta"
~~~

## Ficheiros do commit

- Adicionado · backend/check-production.js
- Adicionado · backend/create-admin.js
- Adicionado · backend/promote-admin.js
- Adicionado · backend/src/controllers/administration.controller.js
- Adicionado · backend/src/models/administration.js
- Adicionado · backend/src/routes/administration.routes.js

[Guia relacionado](../guias/api-e-permissoes.md)
