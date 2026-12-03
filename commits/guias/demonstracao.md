# Guião de demonstração do NEXO

[Voltar ao índice](../README.md)

Prepara a aplicação local com `start.bat`. Usa `start.bat --seed` se quiseres apresentar o catálogo e as contas de exemplo. A demonstração deve usar uma base descartável ou dedicada. Mantém duas sessões de navegador separadas para mostrar simultaneamente a experiência do aluno e a do formador.

## Parte 1 · Entrada e aprendizagem

1. Abre a página inicial e o catálogo público. Mostra o detalhe do curso, módulos, preço e indicações de progressão.
2. Cria ou abre uma conta de aluno. Mostra a inscrição num curso gratuito e confirma a sua presença na biblioteca.
3. Entra no leitor. Mostra uma aula bloqueada, conclui o pré-requisito e confirma que a próxima abre. Usa o curso de SQL «Junções e relações entre tabelas» se a conta já tiver cumprido as aulas anteriores.
4. Abre «Questionários disponíveis». Percorre as perguntas até ao botão de submissão. Mostra a nota mínima e a forma como aparecem os resultados.
5. Abre uma aula de projeto. Entrega o link de um documento de teste com permissão de leitura para o formador. Mostra o estado da entrega após atualizar a página.

## Parte 2 · Gestão e colaboração

1. Na sessão de formador, abre «Os meus cursos» e o editor. Mostra como a estrutura do curso se divide em módulos e aulas.
2. Localiza a entrega em «Avaliar trabalhos». Faz a revisão na base de demonstração e volta à conta do aluno para consultar o estado e o parecer.
3. Mostra um canal da comunidade de um curso e uma mensagem direta. Confirma a diferença entre conversa partilhada e conversa entre duas contas.
4. Entra numa sala de voz com duas sessões. Mostra passagem de áudio e vídeo e termina a sessão. Se as redes impedirem a ligação, apresenta o [fluxo de sinalização e a limitação de TURN](chamadas-e-comunidade.md).
5. Na área de administração, mostra as listas de cursos e candidaturas, o controlo de acessos e a publicação. Usa cópias de teste para alterações que afetam contas.

## Parte 3 · Explicar a implementação

| Se perguntarem por… | Mostra… |
| --- | --- |
| Estrutura e separação da aplicação | O [diagrama de arquitetura](arquitetura.md) e a divisão entre navegador, API e base |
| Dados e coerência | O [modelo de dados](base-de-dados.md), a ligação entre inscrição e progresso e o registo de migrações |
| Sessão e controlo de acessos | O [mapa de operações da API](api-e-permissoes.md) e a diferença entre utilizador, formador e administração |
| Funcionalidades por ecrã | O [mapa de páginas](interface.md) e o percurso de aluno |
| Chamadas e mensagens | O [guia de chamadas](chamadas-e-comunidade.md) e a diferença entre sinalização, presença e media |
| Publicação e limitações | A [matriz de verificação](publicacao-e-testes.md) e os testes por completar |

## Percorrer o histórico sem repetir a apresentação inteira

- Compara 01–05 para mostrar a passagem de uma estrutura vazia para persistência e identidade.
- Compara 08–20 para explicar a integração entre catálogo, leitor, avaliação e certificado.
- Compara 21–28 para mostrar comunidade, comunicação e administração.
- Termina em 35–40. Estas etapas ligam as correções recentes a problemas concretos como o scroll do questionário ou a entrega de um Word.

A distribuição entre Mariana Rocha e Tiago Martins pertence à simulação. Para registar contributos reais de um grupo, usa a identidade de cada participante nos seus próprios commits.

