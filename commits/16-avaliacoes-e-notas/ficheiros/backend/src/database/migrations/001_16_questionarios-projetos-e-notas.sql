CREATE TABLE notas (
  id text CONSTRAINT notas_id_not_null NOT NULL,
  id_utilizador text CONSTRAINT notas_id_utilizador_not_null NOT NULL,
  id_aula text CONSTRAINT notas_id_aula_not_null NOT NULL,
  conteudo text CONSTRAINT notas_conteudo_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT notas_criado_em_not_null NOT NULL,
  atualizado_em timestamp with time zone CONSTRAINT notas_atualizado_em_not_null NOT NULL
);

CREATE TABLE pergunta_opcoes (
  id_questionario text CONSTRAINT pergunta_opcoes_id_questionario_not_null NOT NULL,
  chave_pergunta text CONSTRAINT pergunta_opcoes_chave_pergunta_not_null NOT NULL,
  chave text CONSTRAINT pergunta_opcoes_chave_not_null NOT NULL,
  ordem integer CONSTRAINT pergunta_opcoes_ordem_not_null NOT NULL,
  texto text CONSTRAINT pergunta_opcoes_texto_not_null NOT NULL,
  correta boolean DEFAULT false CONSTRAINT pergunta_opcoes_correta_not_null NOT NULL
);

CREATE TABLE pergunta_palavras_chave (
  id_questionario text CONSTRAINT pergunta_palavras_chave_id_questionario_not_null NOT NULL,
  chave_pergunta text CONSTRAINT pergunta_palavras_chave_chave_pergunta_not_null NOT NULL,
  ordem integer CONSTRAINT pergunta_palavras_chave_ordem_not_null NOT NULL,
  palavra text CONSTRAINT pergunta_palavras_chave_palavra_not_null NOT NULL
);

CREATE TABLE perguntas_quiz (
  id_questionario text CONSTRAINT perguntas_quiz_id_questionario_not_null NOT NULL,
  chave text CONSTRAINT perguntas_quiz_chave_not_null NOT NULL,
  ordem integer CONSTRAINT perguntas_quiz_ordem_not_null NOT NULL,
  tipo text CONSTRAINT perguntas_quiz_tipo_not_null NOT NULL,
  pergunta text CONSTRAINT perguntas_quiz_pergunta_not_null1 NOT NULL,
  pontos smallint CONSTRAINT perguntas_quiz_pontos_not_null NOT NULL,
  explicacao text,
  resposta_esperada text,
  modo_correcao text,
  minimo_palavras integer
);

CREATE TABLE questionarios (
  id text CONSTRAINT questionarios_id_not_null NOT NULL,
  id_aula text CONSTRAINT questionarios_id_aula_not_null NOT NULL,
  titulo text CONSTRAINT questionarios_titulo_not_null NOT NULL,
  descricao text,
  pontuacao_aprovacao smallint DEFAULT 70 CONSTRAINT questionarios_pontuacao_aprovacao_not_null NOT NULL
);

CREATE TABLE resposta_opcoes (
  id_submissao text CONSTRAINT resposta_opcoes_id_submissao_not_null NOT NULL,
  chave_pergunta text CONSTRAINT resposta_opcoes_chave_pergunta_not_null NOT NULL,
  ordem integer CONSTRAINT resposta_opcoes_ordem_not_null NOT NULL,
  chave_opcao text CONSTRAINT resposta_opcoes_chave_opcao_not_null NOT NULL
);

CREATE TABLE respostas_questionario (
  id_submissao text CONSTRAINT respostas_questionario_id_submissao_not_null NOT NULL,
  chave_pergunta text CONSTRAINT respostas_questionario_chave_pergunta_not_null NOT NULL,
  texto text,
  multipla boolean DEFAULT false CONSTRAINT respostas_questionario_multipla_not_null NOT NULL,
  conteudo_legado jsonb
);

CREATE TABLE submissoes_projeto (
  id text CONSTRAINT submissoes_projeto_id_not_null NOT NULL,
  id_utilizador text CONSTRAINT submissoes_projeto_id_utilizador_not_null NOT NULL,
  id_aula text CONSTRAINT submissoes_projeto_id_aula_not_null NOT NULL,
  url text CONSTRAINT submissoes_projeto_url_not_null NOT NULL,
  estado text DEFAULT 'SUBMITTED'::text CONSTRAINT submissoes_projeto_estado_not_null NOT NULL,
  parecer text DEFAULT ''::text CONSTRAINT submissoes_projeto_parecer_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT submissoes_projeto_criado_em_not_null NOT NULL,
  revisto_por text,
  revisto_em timestamp with time zone
);

CREATE TABLE submissoes_questionario (
  id text CONSTRAINT submissoes_questionario_id_not_null NOT NULL,
  id_utilizador text CONSTRAINT submissoes_questionario_id_utilizador_not_null NOT NULL,
  id_aula text CONSTRAINT submissoes_questionario_id_aula_not_null NOT NULL,
  resultado jsonb CONSTRAINT submissoes_questionario_resultado_not_null NOT NULL,
  nota smallint CONSTRAINT submissoes_questionario_nota_not_null NOT NULL,
  aprovado boolean DEFAULT false CONSTRAINT submissoes_questionario_aprovado_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT submissoes_questionario_criado_em_not_null NOT NULL,
  revisto_por text,
  revisto_em timestamp with time zone,
  numero_pendente smallint DEFAULT 0 CONSTRAINT submissoes_questionario_numero_pendente_not_null NOT NULL
);

ALTER TABLE notas ADD CONSTRAINT notas_pkey PRIMARY KEY (id);

ALTER TABLE notas ADD CONSTRAINT notas_utilizador_aula_uq UNIQUE (id_utilizador, id_aula);

ALTER TABLE pergunta_opcoes ADD CONSTRAINT pergunta_opcoes_id_questionario_chave_pergunta_ordem_key UNIQUE (id_questionario, chave_pergunta, ordem);

ALTER TABLE pergunta_opcoes ADD CONSTRAINT pergunta_opcoes_ordem_check CHECK ((ordem > 0));

ALTER TABLE pergunta_opcoes ADD CONSTRAINT pergunta_opcoes_pkey PRIMARY KEY (id_questionario, chave_pergunta, chave);

ALTER TABLE pergunta_palavras_chave ADD CONSTRAINT pergunta_palavras_chave_ordem_check CHECK ((ordem > 0));

ALTER TABLE pergunta_palavras_chave ADD CONSTRAINT pergunta_palavras_chave_pkey PRIMARY KEY (id_questionario, chave_pergunta, ordem);

ALTER TABLE perguntas_quiz ADD CONSTRAINT perguntas_quiz_id_questionario_ordem_key UNIQUE (id_questionario, ordem);

ALTER TABLE perguntas_quiz ADD CONSTRAINT perguntas_quiz_minimo_palavras_check CHECK ((minimo_palavras >= 0));

ALTER TABLE perguntas_quiz ADD CONSTRAINT perguntas_quiz_modo_correcao_check CHECK ((modo_correcao = ANY (ARRAY['auto'::text, 'teacher'::text])));

ALTER TABLE perguntas_quiz ADD CONSTRAINT perguntas_quiz_ordem_check CHECK ((ordem > 0));

ALTER TABLE perguntas_quiz ADD CONSTRAINT perguntas_quiz_pkey PRIMARY KEY (id_questionario, chave);

ALTER TABLE perguntas_quiz ADD CONSTRAINT perguntas_quiz_pontos_check CHECK (((pontos >= 1) AND (pontos <= 100)));

ALTER TABLE perguntas_quiz ADD CONSTRAINT perguntas_quiz_tipo_check CHECK ((tipo = ANY (ARRAY['single'::text, 'multiple'::text, 'open-ended'::text, 'true-false'::text])));

ALTER TABLE questionarios ADD CONSTRAINT questionarios_id_aula_key UNIQUE (id_aula);

ALTER TABLE questionarios ADD CONSTRAINT questionarios_pkey PRIMARY KEY (id);

ALTER TABLE questionarios ADD CONSTRAINT questionarios_pontuacao_valida CHECK (((pontuacao_aprovacao >= 0) AND (pontuacao_aprovacao <= 100)));

ALTER TABLE resposta_opcoes ADD CONSTRAINT resposta_opcoes_ordem_check CHECK ((ordem > 0));

ALTER TABLE resposta_opcoes ADD CONSTRAINT resposta_opcoes_pkey PRIMARY KEY (id_submissao, chave_pergunta, ordem);

ALTER TABLE respostas_questionario ADD CONSTRAINT respostas_questionario_pkey PRIMARY KEY (id_submissao, chave_pergunta);

ALTER TABLE respostas_questionario ADD CONSTRAINT respostas_representacao_valida CHECK (((num_nonnulls(texto, conteudo_legado) + (multipla)::integer) = 1));

ALTER TABLE submissoes_projeto ADD CONSTRAINT submissoes_projeto_estado_valido CHECK ((estado = ANY (ARRAY['SUBMITTED'::text, 'APPROVED'::text, 'CHANGES_REQUESTED'::text])));

ALTER TABLE submissoes_projeto ADD CONSTRAINT submissoes_projeto_pkey PRIMARY KEY (id);

ALTER TABLE submissoes_questionario ADD CONSTRAINT submissoes_aprovacao_final CHECK (((NOT aprovado) OR (numero_pendente = 0)));

ALTER TABLE submissoes_questionario ADD CONSTRAINT submissoes_questionario_nota_valida CHECK (((nota >= 0) AND (nota <= 100)));

ALTER TABLE submissoes_questionario ADD CONSTRAINT submissoes_questionario_numero_pendente_check CHECK ((numero_pendente >= 0));

ALTER TABLE submissoes_questionario ADD CONSTRAINT submissoes_questionario_pkey PRIMARY KEY (id);

ALTER TABLE submissoes_questionario ADD CONSTRAINT submissoes_resultado_objeto CHECK ((jsonb_typeof(resultado) = 'object'::text));

ALTER TABLE notas ADD CONSTRAINT notas_id_aula_fkey FOREIGN KEY (id_aula) REFERENCES aulas(id) ON DELETE CASCADE;

ALTER TABLE notas ADD CONSTRAINT notas_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE pergunta_opcoes ADD CONSTRAINT pergunta_opcoes_id_questionario_chave_pergunta_fkey FOREIGN KEY (id_questionario, chave_pergunta) REFERENCES perguntas_quiz(id_questionario, chave) ON DELETE CASCADE;

ALTER TABLE pergunta_palavras_chave ADD CONSTRAINT pergunta_palavras_chave_id_questionario_chave_pergunta_fkey FOREIGN KEY (id_questionario, chave_pergunta) REFERENCES perguntas_quiz(id_questionario, chave) ON DELETE CASCADE;

ALTER TABLE perguntas_quiz ADD CONSTRAINT perguntas_quiz_id_questionario_fkey FOREIGN KEY (id_questionario) REFERENCES questionarios(id) ON DELETE CASCADE;

ALTER TABLE questionarios ADD CONSTRAINT questionarios_id_aula_fkey FOREIGN KEY (id_aula) REFERENCES aulas(id) ON DELETE CASCADE;

ALTER TABLE resposta_opcoes ADD CONSTRAINT resposta_opcoes_id_submissao_chave_pergunta_fkey FOREIGN KEY (id_submissao, chave_pergunta) REFERENCES respostas_questionario(id_submissao, chave_pergunta) ON DELETE CASCADE;

ALTER TABLE respostas_questionario ADD CONSTRAINT respostas_questionario_id_submissao_fkey FOREIGN KEY (id_submissao) REFERENCES submissoes_questionario(id) ON DELETE CASCADE;

ALTER TABLE submissoes_projeto ADD CONSTRAINT submissoes_projeto_id_aula_fkey FOREIGN KEY (id_aula) REFERENCES aulas(id) ON DELETE CASCADE;

ALTER TABLE submissoes_projeto ADD CONSTRAINT submissoes_projeto_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE submissoes_projeto ADD CONSTRAINT submissoes_projeto_revisto_por_fkey FOREIGN KEY (revisto_por) REFERENCES utilizadores(id);

ALTER TABLE submissoes_questionario ADD CONSTRAINT submissoes_questionario_id_aula_fkey FOREIGN KEY (id_aula) REFERENCES aulas(id) ON DELETE CASCADE;

ALTER TABLE submissoes_questionario ADD CONSTRAINT submissoes_questionario_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE submissoes_questionario ADD CONSTRAINT submissoes_questionario_revisto_por_fkey FOREIGN KEY (revisto_por) REFERENCES utilizadores(id);

CREATE INDEX idx_projetos_aluno_aula ON submissoes_projeto USING btree (id_utilizador, id_aula, criado_em);

CREATE INDEX idx_submissoes_aluno_aula ON submissoes_questionario USING btree (id_utilizador, id_aula, criado_em);

CREATE INDEX submissoes_questionario_pendentes_idx ON submissoes_questionario USING btree (criado_em, id) WHERE (numero_pendente > 0);

CREATE OR REPLACE FUNCTION nexo_guardar_questionario(aula text, definicao jsonb)
 RETURNS void
 LANGUAGE plpgsql
 SET search_path FROM CURRENT
AS $function$
DECLARE
  questionario text;
  pergunta record;
  chave_pergunta text;
BEGIN
  INSERT INTO questionarios (id, id_aula, titulo, descricao, pontuacao_aprovacao)
  SELECT 'quiz-' || aula, aula, COALESCE(NULLIF(definicao->>'title', ''), a.titulo),
    definicao->>'description',
    GREATEST(1, LEAST(100, COALESCE(NULLIF(COALESCE(definicao->>'pontuacaoAprovacao', definicao->>'passingScore'), '')::integer, q.pontuacao_aprovacao, 70)))
  FROM aulas a LEFT JOIN questionarios q ON q.id_aula = a.id
  WHERE a.id = aula
  ON CONFLICT (id_aula) DO UPDATE SET titulo = excluded.titulo, descricao = excluded.descricao,
    pontuacao_aprovacao = excluded.pontuacao_aprovacao
  RETURNING id INTO STRICT questionario;

  DELETE FROM perguntas_quiz WHERE id_questionario = questionario;
  FOR pergunta IN
    SELECT p.item, p.ordem
    FROM jsonb_array_elements(CASE WHEN jsonb_typeof(definicao->'questions') = 'array'
      THEN definicao->'questions' ELSE '[]'::jsonb END) WITH ORDINALITY p(item, ordem)
  LOOP
    chave_pergunta := COALESCE(NULLIF(pergunta.item->>'id', ''), 'q-' || (pergunta.ordem - 1));
    INSERT INTO perguntas_quiz
      (id_questionario, chave, ordem, tipo, pergunta, pontos, explicacao, resposta_esperada, modo_correcao, minimo_palavras)
    VALUES (questionario, chave_pergunta, pergunta.ordem, COALESCE(pergunta.item->>'type', 'single'),
      COALESCE(pergunta.item->>'question', 'Questão ' || pergunta.ordem),
      GREATEST(1, LEAST(100, COALESCE(NULLIF(pergunta.item->>'points', '')::integer, 10))),
      pergunta.item->>'explanation', pergunta.item->>'expectedAnswer',
      pergunta.item->>'gradingMode', NULLIF(pergunta.item->>'minWords', '')::integer);

    INSERT INTO pergunta_opcoes (id_questionario, chave_pergunta, chave, ordem, texto, correta)
    SELECT questionario, chave_pergunta,
      COALESCE(NULLIF(opcao.item->>'id', ''), 'opt-' || (pergunta.ordem - 1) || '-' || (opcao.ordem - 1)),
      opcao.ordem, COALESCE(opcao.item->>'text', opcao.item #>> '{}'),
      CASE WHEN jsonb_typeof(opcao.item) = 'string'
        THEN opcao.ordem - 1 = COALESCE((pergunta.item->>'indiceOpcaoCorreta')::integer, -1)
        ELSE COALESCE(opcao.item->'isCorrect' = 'true'::jsonb, false)
      END
    FROM jsonb_array_elements(CASE WHEN jsonb_typeof(pergunta.item->'options') = 'array'
      THEN pergunta.item->'options' ELSE '[]'::jsonb END) WITH ORDINALITY opcao(item, ordem);

    INSERT INTO pergunta_palavras_chave (id_questionario, chave_pergunta, ordem, palavra)
    SELECT questionario, chave_pergunta, chave.ordem, chave.item
    FROM jsonb_array_elements_text(CASE WHEN jsonb_typeof(pergunta.item->'keywords') = 'array'
      THEN pergunta.item->'keywords' ELSE '[]'::jsonb END) WITH ORDINALITY chave(item, ordem);
  END LOOP;
END;
$function$;

CREATE OR REPLACE FUNCTION nexo_guardar_respostas(submissao text, respostas jsonb)
 RETURNS void
 LANGUAGE plpgsql
 SET search_path FROM CURRENT
AS $function$
BEGIN
  INSERT INTO respostas_questionario (id_submissao, chave_pergunta, texto, multipla)
  SELECT submissao, r.key, CASE WHEN jsonb_typeof(r.value) = 'string' THEN r.value #>> '{}' END,
    jsonb_typeof(r.value) = 'array'
  FROM jsonb_each(respostas) r;

  INSERT INTO resposta_opcoes (id_submissao, chave_pergunta, ordem, chave_opcao)
  SELECT submissao, r.key, o.ordem, o.chave
  FROM jsonb_each(respostas) r
  CROSS JOIN LATERAL jsonb_array_elements_text(CASE WHEN jsonb_typeof(r.value) = 'array'
    THEN r.value ELSE '[]'::jsonb END) WITH ORDINALITY o(chave, ordem);
END;
$function$;

CREATE OR REPLACE FUNCTION nexo_questionario_aula(aula text)
 RETURNS jsonb
 LANGUAGE sql
 STABLE
 SET search_path FROM CURRENT
AS $function$
  SELECT jsonb_strip_nulls(jsonb_build_object(
    'id', q.id, 'title', q.titulo, 'description', q.descricao,
    'pontuacaoAprovacao', q.pontuacao_aprovacao,
    'questions', COALESCE((
      SELECT jsonb_agg(jsonb_strip_nulls(jsonb_build_object(
        'id', p.chave, 'type', p.tipo, 'question', p.pergunta, 'points', p.pontos,
        'explanation', p.explicacao, 'expectedAnswer', p.resposta_esperada, 'gradingMode', p.modo_correcao,
        'minWords', p.minimo_palavras,
        'options', COALESCE((SELECT jsonb_agg(jsonb_build_object('id', o.chave, 'text', o.texto, 'isCorrect', o.correta) ORDER BY o.ordem)
          FROM pergunta_opcoes o WHERE (o.id_questionario, o.chave_pergunta) = (p.id_questionario, p.chave)), '[]'::jsonb),
        'keywords', (SELECT jsonb_agg(k.palavra ORDER BY k.ordem) FROM pergunta_palavras_chave k
          WHERE (k.id_questionario, k.chave_pergunta) = (p.id_questionario, p.chave))
      )) ORDER BY p.ordem)
      FROM perguntas_quiz p WHERE p.id_questionario = q.id
    ), '[]'::jsonb)
  )) FROM questionarios q WHERE q.id_aula = aula;
$function$;

CREATE VIEW consulta_submissoes_questionario AS
 SELECT id,
    id_utilizador,
    id_aula,
    resultado,
    nota,
    aprovado,
    criado_em,
    revisto_por,
    revisto_em,
    numero_pendente,
    COALESCE(( SELECT jsonb_object_agg(r.chave_pergunta,
                CASE
                    WHEN r.multipla THEN COALESCE(( SELECT jsonb_agg(o.chave_opcao ORDER BY o.ordem) AS jsonb_agg
                       FROM resposta_opcoes o
                      WHERE o.id_submissao = r.id_submissao AND o.chave_pergunta = r.chave_pergunta), '[]'::jsonb)
                    ELSE COALESCE(to_jsonb(r.texto), r.conteudo_legado)
                END) AS jsonb_object_agg
           FROM respostas_questionario r
          WHERE r.id_submissao = s.id), '{}'::jsonb)::text AS respostas,
    (resultado || jsonb_build_object('score', nota, 'passed', aprovado, 'pendingTeacherReviewCount', numero_pendente))::text AS resultado_completo
   FROM submissoes_questionario s;

CREATE OR REPLACE VIEW lessons AS
 SELECT id,
    id_modulo AS "moduleId",
    titulo AS title,
    tipo AS type,
        CASE
            WHEN tipo = 'quiz'::text THEN nexo_questionario_aula(id)::text
            ELSE conteudo
        END AS content,
    url_video AS "videoUrl",
    duracao_minutos AS "durationMin",
    indice_ordem AS "orderIndex"
   FROM aulas;

CREATE VIEW notes AS
 SELECT id,
    id_utilizador AS "userId",
    id_aula AS "lessonId",
    conteudo AS content,
    criado_em AS "createdAt",
    atualizado_em AS "updatedAt"
   FROM notas;

CREATE VIEW quiz_questions AS
 SELECT chave AS id,
    id_questionario AS "quizId",
    pergunta AS question,
    COALESCE(( SELECT jsonb_agg(o.texto ORDER BY o.ordem)::text AS jsonb_agg
           FROM pergunta_opcoes o
          WHERE o.id_questionario = p.id_questionario AND o.chave_pergunta = p.chave), '[]'::text) AS options,
    COALESCE(( SELECT min(o.ordem) - 1
           FROM pergunta_opcoes o
          WHERE o.id_questionario = p.id_questionario AND o.chave_pergunta = p.chave AND o.correta), '-1'::integer) AS "correctOptionIndex",
    explicacao AS explanation,
    ordem - 1 AS "orderIndex"
   FROM perguntas_quiz p;

CREATE VIEW quizzes AS
 SELECT id,
    id_aula AS "lessonId",
    titulo AS title,
    descricao AS description,
    pontuacao_aprovacao AS "passingScore"
   FROM questionarios;

CREATE VIEW consulta_notas AS
 SELECT id,
    "userId" AS "idUtilizador",
    "lessonId" AS "idAula",
    content,
    "createdAt" AS "criadoEm",
    "updatedAt" AS "atualizadoEm"
   FROM notes;

CREATE VIEW consulta_perguntas_questionario AS
 SELECT id,
    "quizId" AS "idQuestionario",
    question,
    options,
    "correctOptionIndex" AS "indiceOpcaoCorreta",
    explanation,
    "orderIndex" AS "indiceOrdem"
   FROM quiz_questions;

CREATE VIEW consulta_questionarios AS
 SELECT id,
    "lessonId" AS "idAula",
    title,
    description,
    "passingScore" AS "pontuacaoAprovacao"
   FROM quizzes;
