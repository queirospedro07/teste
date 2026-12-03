# 19 · Emitir e descarregar certificados em PDF

[Índice da evolução](../README.md) · [Etapa anterior](../18-interface-de-avaliacoes/README.md) · [Etapa seguinte](../20-painel-e-biblioteca/README.md)

**Perfil de demonstração** · Mariana Rocha  
**Ficheiros prontos** · [Abrir ficheiros/](ficheiros/) · 5 ficheiros · [Patch Git opcional](alteracoes.patch)  
**Origem** · Reorganização dos passos 25 do histórico de demonstração de origem.

## O que muda

Verificar os requisitos de conclusão no servidor, emitir a credencial e gerar o PDF. A consulta e a descarga são limitadas ao titular da conta.

## Como confirmar

Numa base de teste, tenta pedir certificado antes de completar os requisitos. Com um certificado emitido, confirma o PDF na conta que o recebeu.

As etapas intermédias podem depender das seguintes para arrancar. A verificação funcional refere-se à versão integrada do NEXO.

## Origem dos ficheiros e comandos

A aplicação gera o PDF quando o titular escolhe «Descarregar PDF». O ficheiro é produzido pelo servidor a partir da credencial guardada e pode também ser obtido por HTTP. Num ambiente de teste com um certificado já emitido, define o endereço em `$api`, o identificador em `$idCertificado` e um token da conta titular em `$token`.

~~~powershell
Invoke-WebRequest -Uri "$api/api/certificados/pdf/$idCertificado" -Headers @{ Authorization = "Bearer $token" } -OutFile 'certificado-nexo.pdf'
~~~

O PDF individual fica na pasta a partir da qual executas o comando. O commit traz o código que o gera.

## Evolução da base de dados

Acrescenta certificados ligados a utilizadores e cursos.

**Tabelas adicionadas** · `certificados`.

~~~powershell
npm.cmd --prefix backend run migrate
~~~

[Guia da base faseada](../guias/base-de-dados-por-etapas.md)

## Preparar este commit

Copia o conteúdo de [ficheiros/](ficheiros/) para a raiz do teu repositório, mantendo os caminhos. Se um ficheiro já existir, usa a versão desta etapa. Em seguida, prepara os ficheiros e usa a mensagem abaixo. O [guia de cópia](../README.md#fazer-os-commits-com-os-ficheiros) inclui o atalho para preparar a etapa 19.

~~~powershell
git add -A
git commit -m "Emitir e descarregar certificados em PDF"
~~~

## Ficheiros do commit

- Adicionado · backend/src/controllers/certificate.controller.js
- Adicionado · backend/src/database/migrations/001_19_certificados.sql
- Adicionado · backend/src/models/certificate.js
- Adicionado · backend/src/routes/certificate.routes.js
- Adicionado · backend/src/services/certificatePdf.js

[Guia relacionado](../guias/aprendizagem.md)
