# Arranque, testes e publicação

[Voltar ao índice](../README.md)

## Desenvolvimento local

Com Node.js 24 e npm em Windows, abre `start.bat` na raiz. O arranque instala as dependências em falta e inicia o PostgreSQL local, a API e a interface. O endereço disponível aparece no terminal. Usa Ctrl+C para terminar. A base local fica normalmente em `backend/data`.

| Objetivo | Comando |
| --- | --- |
| Arrancar em Windows | `start.bat` |
| Pedir uma porta inicial diferente | `start.bat --port 5180` |
| Carregar cursos locais de exemplo | `start.bat --seed` |
| Compilar a interface | `npm run build` em `frontend` |
| Executar as migrações | `npm run migrate` em `backend`, com a ligação adequada |
| Conferir ambiente e contas de produção | `npm run production:check` em `backend` |
| Rever dependências resolvidas | `npm audit` em `frontend` e `backend` |

## Publicação

| Serviço | Configuração do projeto | Variáveis principais |
| --- | --- | --- |
| PostgreSQL | Instância destinada à produção, ligada à API | Endereço de ligação e política TLS do fornecedor |
| Render | `render.yaml`, raiz `backend`, instalação `npm ci --omit=dev`, arranque `npm start` e verificação em `/api/estado` | `DATABASE_URL`, `JWT_SECRET`, `CLIENT_URL`, `FRONTEND_URL`, `NODE_ENV` e `PGSSL` |
| Vercel | `frontend/vercel.json`, raiz `frontend`, instalação `npm ci`, compilação `npm run build` | `VITE_API_URL`, `VITE_SITE_URL` e `VITE_SOCKET_URL` opcional |

A API aplica migrações no arranque e recusa bases com contas de demonstração. O segredo de sessão e a credencial da base pertencem apenas ao ambiente do servidor. As variáveis com prefixo `VITE_` são públicas. A compilação de produção na Vercel valida os endereços quando as variáveis de sistema estão disponíveis.

Abre a aplicação pelo domínio final e valida o CORS com o endereço público. A política de segurança permite o carregamento por HTTPS do leitor YouTube. Os metadados e o sitemap devem indicar o domínio publicado. O [README principal](../../README.md) explica a configuração completa.

## Matriz de verificação

| Área | Cenário | Resultado esperado |
| --- | --- | --- |
| Arranque | Base vazia, nova execução das migrações e reabertura da API | As migrações ficam registadas e a verificação de estado responde |
| Conta | Criar conta, tentar duplicar o nome, entrar e abrir a sessão | Validação explícita e sessão apenas com credenciais aceites |
| Permissões | Abrir painel administrativo com conta de aluno | Pedido recusado e painel protegido |
| Aprendizagem | Inscrever-se, concluir a aula anterior e avançar | Progresso guardado e próxima aula aberta quando disponível |
| Questionários | Abrir questionário longo e percorrer com teclado ou toque | Última pergunta e submissão alcançáveis |
| Projetos | Submeter link de documento e abrir a lista de revisão | O endereço permanece disponível para o formador |
| Mensagens | Enviar mensagem em duas sessões de teste | Receção em tempo real e histórico disponível ao voltar |
| Chamadas | Testar dois dispositivos, rede comum e redes separadas | Registar separadamente sinalização, som, câmara e partilha |
| Produção | Abrir diretamente uma rota interna, verificar API e domínio | Interface estática funciona sem perder o encaminhamento |

A versão que deu origem à sequência foi compilada e testada em navegador com uma base temporária. Foram exercitados registo, sessão, permissões, catálogo, inscrição, progressão, questionários, entrega por link e mensagens em tempo real. A validação do vídeo incluiu um teste com um evento de conclusão simulado. As chamadas entre redes diferentes, a reprodução integral de vídeos externos e o serviço publicado precisam de confirmação própria. Recuperação de palavra-passe e pagamentos reais estão inativos nesta versão.

