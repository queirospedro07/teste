# Cursos, progresso e avaliações

[Voltar ao índice](../README.md)

Um curso reúne módulos. Cada módulo contém aulas ordenadas e pode ter regras próprias. A inscrição liga o aluno ao curso e identifica a sequência de registos de progresso. O aluno pode consultar cursos públicos antes de se inscrever.

## Criar, rever e publicar

1. O formador cria um rascunho no estúdio. No editor define apresentação, conteúdos, recursos, preço e progressão.
2. Quando a informação obrigatória e a estrutura estão completas, o formador submete o curso para revisão.
3. A administração avalia o pedido. A aprovação publica o curso. O pedido de alterações devolve informação ao formador para revisão.
4. Um curso gratuito pode receber inscrições diretas. Para cursos pagos, a aplicação atual permite trabalhar com acessos concedidos pelo formador. A simulação pertence ao desenvolvimento e a versão pública não faz cobranças.

## Regras de progressão

| Modo | Acesso |
| --- | --- |
| Navegação livre | O aluno escolhe os módulos. Um módulo pode ainda obrigar a seguir as suas aulas por ordem. |
| Módulos por ordem | O módulo seguinte abre quando as aulas do anterior estiverem concluídas. Dentro do módulo aplica-se a sua regra. |
| Curso passo a passo | Cada aula abre depois de as aulas anteriores da sequência estarem concluídas. |

No leitor, «Concluir e continuar» guarda o progresso e abre a próxima aula se estiver disponível. A interface mostra junto ao botão o motivo pelo qual ainda não se pode concluir. Se uma aula continuar bloqueada por outro requisito, o aluno mantém a posição atual e pode consultar a ordem na lista lateral.

## Tipos de aula e avaliação

| Tipo | Atividade | Requisito mostrado ao aluno |
| --- | --- | --- |
| Vídeo | Ver conteúdo incorporado ou um ficheiro de vídeo | A interface assinala o fim do vídeo. Quando o leitor externo falha, pode apresentar um caminho para ver fora e confirmar manualmente. |
| Texto ou artigo | Ler orientação ou completar passos | Uma aula simples permite concluir diretamente. Uma atividade com lista de passos pede que sejam marcados. |
| Recurso | Consultar materiais | Após consultar, usar a ação de conclusão. |
| Questionário | Responder e submeter uma tentativa | A nota mínima é definida no questionário. Respostas que exigem revisão ficam pendentes até à decisão do formador. |
| Projeto | Entregar um link para o trabalho | O formador precisa de conseguir abrir o link e pode aprovar ou pedir alterações com parecer. |

«Questionários disponíveis» reúne as aulas de questionário acessíveis. O formulário inclui scroll próprio até «Submeter respostas». Também se pode abrir o questionário no contexto da sua aula.

A entrega de projetos aceita endereços HTTP ou HTTPS. Pode ser um Word, PDF, pasta partilhada, site, demonstração ou repositório. A base guarda o endereço e o resultado da revisão. Os ficheiros permanecem onde foram partilhados.

## Progresso, revisão e credenciais

A API valida a inscrição e a ordem de progressão. Para questionários e projetos, confirma também a aprovação exigida. As notas pessoais pertencem ao aluno e à aula. Um projeto aprovado pode atualizar a conclusão através do fluxo de revisão do formador.

Quando todas as aulas e avaliações exigidas estão concluídas, o servidor pode emitir a credencial. A aplicação apresenta o nome do aluno, o título do curso, a data e o código. O PDF e a página de consulta estão disponíveis à conta titular. A vantagem deste fluxo é poder confirmar a autoria e o progresso antes de emitir o documento.

Para seguir as regras no código, começa em `backend/src/services/courseAccess.js`, `coursePublishing.js` e `progress.js`. Na interface, o ponto central é `frontend/src/pages/CoursePlayerPage/CoursePlayerPage.jsx`.

