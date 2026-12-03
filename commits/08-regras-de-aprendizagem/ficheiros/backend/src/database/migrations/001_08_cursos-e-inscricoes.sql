CREATE TABLE aulas (
  id text CONSTRAINT aulas_id_not_null NOT NULL,
  id_modulo text CONSTRAINT aulas_id_modulo_not_null NOT NULL,
  titulo text CONSTRAINT aulas_titulo_not_null NOT NULL,
  tipo text DEFAULT 'video'::text CONSTRAINT aulas_tipo_not_null NOT NULL,
  conteudo text,
  url_video text,
  duracao_minutos integer DEFAULT 15 CONSTRAINT aulas_duracao_minutos_not_null NOT NULL,
  indice_ordem integer DEFAULT 0 CONSTRAINT aulas_indice_ordem_not_null NOT NULL
);

CREATE TABLE categorias (
  id text CONSTRAINT categorias_id_not_null NOT NULL,
  nome text CONSTRAINT categorias_nome_not_null NOT NULL,
  slug text CONSTRAINT categorias_slug_not_null NOT NULL
);

CREATE TABLE curso_documentos (
  id_curso text CONSTRAINT curso_documentos_id_curso_not_null NOT NULL,
  ordem integer CONSTRAINT curso_documentos_ordem_not_null NOT NULL,
  referencia text,
  titulo text,
  nome_ficheiro text,
  tipo text,
  tamanho_bytes integer,
  chave_localizador text CONSTRAINT curso_documentos_chave_localizador_not_null NOT NULL,
  url text,
  tipo_mime text,
  dados bytea,
  metadados jsonb DEFAULT '{}'::jsonb CONSTRAINT curso_documentos_metadados_not_null NOT NULL
);

CREATE TABLE curso_textos (
  id_curso text CONSTRAINT curso_textos_id_curso_not_null NOT NULL,
  tipo text CONSTRAINT curso_textos_tipo_not_null NOT NULL,
  ordem integer CONSTRAINT curso_textos_ordem_not_null NOT NULL,
  texto text CONSTRAINT curso_textos_texto_not_null NOT NULL
);

CREATE TABLE cursos (
  id text CONSTRAINT cursos_id_not_null NOT NULL,
  titulo text CONSTRAINT cursos_titulo_not_null NOT NULL,
  slug text CONSTRAINT cursos_slug_not_null NOT NULL,
  descricao text CONSTRAINT cursos_descricao_not_null NOT NULL,
  categoria text CONSTRAINT cursos_categoria_not_null NOT NULL,
  dificuldade text DEFAULT 'Intermédio'::text CONSTRAINT cursos_dificuldade_not_null NOT NULL,
  url_miniatura text,
  posicao_miniatura text DEFAULT '50% 50%'::text,
  url_banner text,
  posicao_banner text DEFAULT '50% 50%'::text,
  preco numeric(12,2) DEFAULT 0.0 CONSTRAINT cursos_preco_not_null NOT NULL,
  e_publicado boolean DEFAULT true CONSTRAINT cursos_e_publicado_not_null NOT NULL,
  estado_aprovacao text DEFAULT 'APPROVED'::text CONSTRAINT cursos_estado_aprovacao_not_null NOT NULL,
  notas_admin text,
  submetido_para_revisao_em timestamp with time zone,
  revisto_em timestamp with time zone,
  duracao_horas numeric DEFAULT 10.0 CONSTRAINT cursos_duracao_horas_not_null NOT NULL,
  idioma text DEFAULT 'Português'::text CONSTRAINT cursos_idioma_not_null NOT NULL,
  id_criador text CONSTRAINT cursos_id_criador_not_null NOT NULL,
  id_espaco text,
  modo_chamada_padrao text DEFAULT 'open'::text,
  permitir_partilha_ecra_aluno boolean DEFAULT true,
  permitir_camara_aluno boolean DEFAULT true,
  criado_em timestamp with time zone CONSTRAINT cursos_criado_em_not_null NOT NULL,
  atualizado_em timestamp with time zone CONSTRAINT cursos_atualizado_em_not_null NOT NULL,
  preco_referencia numeric(12,2),
  modo_progressao text DEFAULT 'instant'::text CONSTRAINT cursos_modo_progressao_not_null NOT NULL
);

CREATE TABLE inscricao_progresso_importado (
  id_inscricao text CONSTRAINT inscricao_progresso_importado_id_inscricao_not_null NOT NULL,
  percentagem numeric CONSTRAINT inscricao_progresso_importado_percentagem_not_null NOT NULL
);

CREATE TABLE inscricoes (
  id text CONSTRAINT inscricoes_id_not_null NOT NULL,
  id_utilizador text CONSTRAINT inscricoes_id_utilizador_not_null NOT NULL,
  id_curso text CONSTRAINT inscricoes_id_curso_not_null NOT NULL,
  inscrito_em timestamp with time zone CONSTRAINT inscricoes_inscrito_em_not_null NOT NULL,
  concluido_em timestamp with time zone,
  id_ultima_aula text,
  esta_oculto boolean DEFAULT false CONSTRAINT inscricoes_esta_oculto_not_null NOT NULL
);

CREATE TABLE modulos_curso (
  id text CONSTRAINT modulos_curso_id_not_null NOT NULL,
  id_curso text CONSTRAINT modulos_curso_id_curso_not_null NOT NULL,
  titulo text CONSTRAINT modulos_curso_titulo_not_null NOT NULL,
  descricao text,
  indice_ordem integer DEFAULT 0 CONSTRAINT modulos_curso_indice_ordem_not_null NOT NULL,
  modo_desbloqueio text DEFAULT 'instant'::text CONSTRAINT modulos_curso_modo_desbloqueio_not_null NOT NULL
);

CREATE TABLE progresso_aulas (
  id text CONSTRAINT progresso_aulas_id_not_null NOT NULL,
  id_inscricao text CONSTRAINT progresso_aulas_id_inscricao_not_null NOT NULL,
  id_aula text CONSTRAINT progresso_aulas_id_aula_not_null NOT NULL,
  concluido boolean DEFAULT false CONSTRAINT progresso_aulas_concluido_not_null NOT NULL,
  concluido_em timestamp with time zone
);

ALTER TABLE aulas ADD CONSTRAINT aulas_medidas_validas CHECK (((duracao_minutos >= 0) AND (indice_ordem >= 0)));

ALTER TABLE aulas ADD CONSTRAINT aulas_pkey PRIMARY KEY (id);

ALTER TABLE aulas ADD CONSTRAINT aulas_questionario_sem_copia CHECK (((tipo <> 'quiz'::text) OR (conteudo IS NULL)));

ALTER TABLE aulas ADD CONSTRAINT aulas_tipo_valido CHECK ((tipo = ANY (ARRAY['video'::text, 'text'::text, 'article'::text, 'resource'::text, 'quiz'::text, 'project'::text])));

ALTER TABLE categorias ADD CONSTRAINT categorias_nome_key UNIQUE (nome);

ALTER TABLE categorias ADD CONSTRAINT categorias_pkey PRIMARY KEY (id);

ALTER TABLE categorias ADD CONSTRAINT categorias_slug_key UNIQUE (slug);

ALTER TABLE curso_documentos ADD CONSTRAINT curso_documentos_chave_localizador_check CHECK ((chave_localizador = ANY (ARRAY['url'::text, 'data'::text])));

ALTER TABLE curso_documentos ADD CONSTRAINT curso_documentos_localizador_valido CHECK ((((url IS NOT NULL) AND (btrim(url) <> ''::text) AND (dados IS NULL) AND (tipo_mime IS NULL)) OR ((url IS NULL) AND (dados IS NOT NULL) AND (tipo_mime IS NOT NULL) AND (octet_length(dados) = tamanho_bytes))));

ALTER TABLE curso_documentos ADD CONSTRAINT curso_documentos_metadados_check CHECK ((jsonb_typeof(metadados) = 'object'::text));

ALTER TABLE curso_documentos ADD CONSTRAINT curso_documentos_ordem_check CHECK ((ordem > 0));

ALTER TABLE curso_documentos ADD CONSTRAINT curso_documentos_pkey PRIMARY KEY (id_curso, ordem);

ALTER TABLE curso_documentos ADD CONSTRAINT curso_documentos_tamanho_bytes_check CHECK ((tamanho_bytes >= 0));

ALTER TABLE curso_textos ADD CONSTRAINT curso_textos_ordem_check CHECK ((ordem > 0));

ALTER TABLE curso_textos ADD CONSTRAINT curso_textos_pkey PRIMARY KEY (id_curso, tipo, ordem);

ALTER TABLE curso_textos ADD CONSTRAINT curso_textos_tipo_check CHECK ((tipo = ANY (ARRAY['objetivo'::text, 'requisito'::text])));

ALTER TABLE cursos ADD CONSTRAINT cursos_duracao_valida CHECK (((duracao_horas >= (0)::numeric) AND (duracao_horas <= (10000)::numeric)));

ALTER TABLE cursos ADD CONSTRAINT cursos_estado_valido CHECK ((estado_aprovacao = ANY (ARRAY['DRAFT'::text, 'PENDING'::text, 'APPROVED'::text, 'REJECTED'::text])));

ALTER TABLE cursos ADD CONSTRAINT cursos_modo_progressao_check CHECK ((modo_progressao = ANY (ARRAY['instant'::text, 'modules'::text, 'sequential'::text])));

ALTER TABLE cursos ADD CONSTRAINT cursos_pkey PRIMARY KEY (id);

ALTER TABLE cursos ADD CONSTRAINT cursos_preco_referencia_valido CHECK (((preco_referencia IS NULL) OR (preco_referencia > preco)));

ALTER TABLE cursos ADD CONSTRAINT cursos_preco_valido CHECK (((preco >= (0)::numeric) AND (preco <= 9999999999.99)));

ALTER TABLE cursos ADD CONSTRAINT cursos_slug_key UNIQUE (slug);

ALTER TABLE inscricao_progresso_importado ADD CONSTRAINT inscricao_progresso_importado_percentagem_check CHECK (((percentagem >= (0)::numeric) AND (percentagem <= (100)::numeric)));

ALTER TABLE inscricao_progresso_importado ADD CONSTRAINT inscricao_progresso_importado_pkey PRIMARY KEY (id_inscricao);

ALTER TABLE inscricoes ADD CONSTRAINT inscricoes_id_utilizador_id_curso_key UNIQUE (id_utilizador, id_curso);

ALTER TABLE inscricoes ADD CONSTRAINT inscricoes_pkey PRIMARY KEY (id);

ALTER TABLE modulos_curso ADD CONSTRAINT modulos_curso_pkey PRIMARY KEY (id);

ALTER TABLE modulos_curso ADD CONSTRAINT modulos_desbloqueio_valido CHECK ((modo_desbloqueio = ANY (ARRAY['instant'::text, 'sequential'::text])));

ALTER TABLE modulos_curso ADD CONSTRAINT modulos_ordem_valida CHECK ((indice_ordem >= 0));

ALTER TABLE progresso_aulas ADD CONSTRAINT progresso_aulas_id_inscricao_id_aula_key UNIQUE (id_inscricao, id_aula);

ALTER TABLE progresso_aulas ADD CONSTRAINT progresso_aulas_pkey PRIMARY KEY (id);

ALTER TABLE aulas ADD CONSTRAINT aulas_id_modulo_fkey FOREIGN KEY (id_modulo) REFERENCES modulos_curso(id) ON DELETE CASCADE;

ALTER TABLE curso_documentos ADD CONSTRAINT curso_documentos_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE;

ALTER TABLE curso_textos ADD CONSTRAINT curso_textos_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE;

ALTER TABLE cursos ADD CONSTRAINT cursos_categoria_fk FOREIGN KEY (categoria) REFERENCES categorias(slug);

ALTER TABLE cursos ADD CONSTRAINT cursos_id_criador_fkey FOREIGN KEY (id_criador) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE inscricao_progresso_importado ADD CONSTRAINT inscricao_progresso_importado_id_inscricao_fkey FOREIGN KEY (id_inscricao) REFERENCES inscricoes(id) ON DELETE CASCADE;

ALTER TABLE inscricoes ADD CONSTRAINT inscricoes_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE;

ALTER TABLE inscricoes ADD CONSTRAINT inscricoes_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE inscricoes ADD CONSTRAINT inscricoes_ultima_aula_fk FOREIGN KEY (id_ultima_aula) REFERENCES aulas(id) ON DELETE SET NULL;

ALTER TABLE modulos_curso ADD CONSTRAINT modulos_curso_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE;

ALTER TABLE progresso_aulas ADD CONSTRAINT progresso_aulas_id_aula_fkey FOREIGN KEY (id_aula) REFERENCES aulas(id) ON DELETE CASCADE;

ALTER TABLE progresso_aulas ADD CONSTRAINT progresso_aulas_id_inscricao_fkey FOREIGN KEY (id_inscricao) REFERENCES inscricoes(id) ON DELETE CASCADE;

CREATE INDEX idx_aulas_modulo ON aulas USING btree (id_modulo);

CREATE INDEX cursos_espaco_idx ON cursos USING btree (id_espaco) WHERE (id_espaco IS NOT NULL);

CREATE INDEX idx_cursos_aprovacao ON cursos USING btree (estado_aprovacao);

CREATE INDEX idx_cursos_categoria ON cursos USING btree (categoria);

CREATE INDEX idx_cursos_criador ON cursos USING btree (id_criador);

CREATE INDEX idx_inscricoes_curso ON inscricoes USING btree (id_curso);

CREATE INDEX idx_inscricoes_utilizador ON inscricoes USING btree (id_utilizador);

CREATE INDEX idx_modulos_curso ON modulos_curso USING btree (id_curso);

CREATE OR REPLACE FUNCTION nexo_associar_categoria()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path FROM CURRENT
AS $function$
BEGIN
  NEW.categoria := nexo_garantir_categoria(NEW.categoria);
  RETURN NEW;
END;
$function$;

CREATE OR REPLACE FUNCTION nexo_documentos_curso(curso text)
 RETURNS text
 LANGUAGE sql
 STABLE
 SET search_path FROM CURRENT
AS $function$
  SELECT jsonb_agg(metadados || jsonb_strip_nulls(jsonb_build_object(
    'id', referencia, 'title', titulo, 'fileName', nome_ficheiro, 'type', tipo, 'sizeBytes', tamanho_bytes,
    chave_localizador, COALESCE(url, 'data:' || tipo_mime || ';base64,' || replace(encode(dados, 'base64'), chr(10), ''))
  )) ORDER BY ordem)::text
  FROM curso_documentos WHERE id_curso = curso;
$function$;

CREATE OR REPLACE FUNCTION nexo_extrair_documento(objeto jsonb)
 RETURNS TABLE(referencia text, titulo text, nome_ficheiro text, tipo text, tamanho_bytes integer, chave_localizador text, url text, tipo_mime text, dados bytea, metadados jsonb)
 LANGUAGE sql
 IMMUTABLE STRICT
AS $function$
  WITH entrada AS (
    SELECT CASE WHEN NULLIF(objeto->>'url', '') IS NOT NULL THEN 'url' ELSE 'data' END AS chave,
      COALESCE(NULLIF(objeto->>'url', ''), objeto->>'data') AS localizador
  ), extraido AS (
    SELECT chave, localizador,
      CASE WHEN localizador ~* '^data:[^;,]+;base64,'
        THEN substring(split_part(localizador, ';', 1) FROM 6) END AS mime,
      CASE WHEN localizador ~* '^data:[^;,]+;base64,'
        THEN decode(substr(localizador, strpos(localizador, ',') + 1), 'base64') END AS ficheiro
    FROM entrada
  )
  SELECT objeto->>'id', objeto->>'title', objeto->>'fileName', objeto->>'type',
    COALESCE(octet_length(ficheiro), CASE WHEN objeto->>'sizeBytes' ~ '^[0-9]{1,9}$'
      THEN (objeto->>'sizeBytes')::integer END),
    chave, CASE WHEN ficheiro IS NULL THEN localizador END, mime, ficheiro,
    objeto - ARRAY['id', 'title', 'fileName', 'type', 'sizeBytes', chave]
  FROM extraido;
$function$;

CREATE OR REPLACE FUNCTION nexo_garantir_categoria(chave text)
 RETURNS text
 LANGUAGE plpgsql
 SET search_path FROM CURRENT
AS $function$
DECLARE
  categoria text := COALESCE(NULLIF(btrim(chave), ''), 'other');
BEGIN
  IF NOT EXISTS (SELECT 1 FROM categorias WHERE slug = categoria) THEN
    INSERT INTO categorias (id, nome, slug)
    VALUES ('categoria-' || md5(categoria), categoria, categoria)
    ON CONFLICT DO NOTHING;
    IF NOT EXISTS (SELECT 1 FROM categorias WHERE slug = categoria) THEN
      INSERT INTO categorias (id, nome, slug)
      VALUES ('categoria-' || md5(categoria), 'Categoria ' || md5(categoria), categoria)
      ON CONFLICT (slug) DO NOTHING;
    END IF;
  END IF;
  RETURN categoria;
END;
$function$;

CREATE OR REPLACE FUNCTION nexo_guardar_materiais_curso(curso text, objetivos text, requisitos text, documentos text)
 RETURNS void
 LANGUAGE plpgsql
 SET search_path FROM CURRENT
AS $function$
BEGIN
  IF objetivos IS NOT NULL THEN
    DELETE FROM curso_textos WHERE id_curso = curso AND tipo = 'objetivo';
    INSERT INTO curso_textos (id_curso, tipo, ordem, texto)
    SELECT curso, 'objetivo', item.ordem, item.texto
    FROM jsonb_array_elements_text(nexo_lista_textos(objetivos)) WITH ORDINALITY AS item(texto, ordem);
  END IF;
  IF requisitos IS NOT NULL THEN
    DELETE FROM curso_textos WHERE id_curso = curso AND tipo = 'requisito';
    INSERT INTO curso_textos (id_curso, tipo, ordem, texto)
    SELECT curso, 'requisito', item.ordem, item.texto
    FROM jsonb_array_elements_text(nexo_lista_textos(requisitos)) WITH ORDINALITY AS item(texto, ordem);
  END IF;
  IF documentos IS NOT NULL THEN
    DELETE FROM curso_documentos WHERE id_curso = curso;
    INSERT INTO curso_documentos (id_curso, ordem, referencia, titulo, nome_ficheiro, tipo,
      tamanho_bytes, chave_localizador, url, tipo_mime, dados, metadados)
    SELECT curso, item.ordem, x.*
    FROM jsonb_array_elements(documentos::jsonb) WITH ORDINALITY AS item(documento, ordem)
    CROSS JOIN LATERAL nexo_extrair_documento(item.documento) x;
  END IF;
END;
$function$;

CREATE OR REPLACE FUNCTION nexo_lista_textos(entrada text)
 RETURNS jsonb
 LANGUAGE plpgsql
 IMMUTABLE STRICT
AS $function$
DECLARE
  dados jsonb;
BEGIN
  IF btrim(entrada) = '' THEN
    RETURN '[]'::jsonb;
  END IF;
  BEGIN
    dados := entrada::jsonb;
  EXCEPTION WHEN invalid_text_representation THEN
    RETURN jsonb_build_array(entrada);
  END;
  RETURN CASE WHEN jsonb_typeof(dados) = 'array' THEN dados ELSE jsonb_build_array(entrada) END;
END;
$function$;

CREATE OR REPLACE FUNCTION nexo_percentagem_calculada(inscricao text, curso text)
 RETURNS numeric
 LANGUAGE sql
 STABLE
 SET search_path FROM CURRENT
AS $function$
  SELECT CASE WHEN count(*) = 0 THEN 0
    WHEN count(p.id) = count(*) THEN 100
    ELSE LEAST(99, round(100.0 * count(p.id) / count(*)))
  END
  FROM modulos_curso m JOIN aulas a ON a.id_modulo = m.id
  LEFT JOIN progresso_aulas p ON p.id_aula = a.id AND p.id_inscricao = inscricao AND p.concluido
  WHERE m.id_curso = curso;
$function$;

CREATE OR REPLACE FUNCTION nexo_textos_curso(curso text, tipo_texto text)
 RETURNS text
 LANGUAGE sql
 STABLE
 SET search_path FROM CURRENT
AS $function$
  SELECT jsonb_agg(texto ORDER BY ordem)::text
  FROM curso_textos WHERE id_curso = curso AND tipo = tipo_texto;
$function$;

CREATE OR REPLACE FUNCTION nexo_verificar_curso_da_aula()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path FROM CURRENT
AS $function$
DECLARE
  curso text;
  aula text;
BEGIN
  IF TG_TABLE_NAME = 'inscricoes' THEN
    curso := NEW.id_curso;
    aula := NEW.id_ultima_aula;
  ELSE
    SELECT id_curso INTO curso FROM inscricoes WHERE id = NEW.id_inscricao;
    aula := NEW.id_aula;
  END IF;
  IF aula IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM aulas a JOIN modulos_curso m ON m.id = a.id_modulo
    WHERE a.id = aula AND m.id_curso = curso
  ) THEN
    RAISE EXCEPTION 'A aula não pertence ao curso da inscrição.' USING ERRCODE = '23514';
  END IF;
  RETURN NEW;
END;
$function$;

CREATE TRIGGER cursos_categoria_valida BEFORE INSERT OR UPDATE OF categoria ON cursos FOR EACH ROW EXECUTE FUNCTION nexo_associar_categoria();

CREATE TRIGGER inscricao_ultima_aula_no_curso BEFORE INSERT OR UPDATE OF id_curso, id_ultima_aula ON inscricoes FOR EACH ROW EXECUTE FUNCTION nexo_verificar_curso_da_aula();

CREATE TRIGGER progresso_aula_no_curso BEFORE INSERT OR UPDATE OF id_inscricao, id_aula ON progresso_aulas FOR EACH ROW EXECUTE FUNCTION nexo_verificar_curso_da_aula();

CREATE VIEW lessons AS
 SELECT id,
    id_modulo AS "moduleId",
    titulo AS title,
    tipo AS type,
        conteudo AS content,
    url_video AS "videoUrl",
    duracao_minutos AS "durationMin",
    indice_ordem AS "orderIndex"
   FROM aulas;

CREATE VIEW categories AS
 SELECT id,
    nome AS name,
    slug
   FROM categorias;

CREATE VIEW consulta_aulas AS
 SELECT id,
    "moduleId" AS "idModulo",
    title,
    type,
    content,
    "videoUrl" AS "urlVideo",
    "durationMin" AS "duracaoMinutos",
    "orderIndex" AS "indiceOrdem"
   FROM lessons;

CREATE VIEW consulta_cursos AS
 SELECT id,
    titulo AS title,
    slug,
    descricao AS description,
    categoria AS category,
    dificuldade AS difficulty,
    url_miniatura AS "urlMiniatura",
    posicao_miniatura AS "thumbnailPosition",
    url_banner AS "urlCapa",
    posicao_banner AS "posicaoCapa",
    preco AS price,
    (preco = 0::numeric)::integer AS "eGratuito",
    e_publicado::integer AS "estaPublicado",
    estado_aprovacao AS "estadoAprovacao",
    notas_admin AS "notasAdministracao",
    submetido_para_revisao_em AS "submetidoParaRevisaoEm",
    revisto_em AS "revistoEm",
    duracao_horas AS "duracaoHoras",
    idioma AS language,
    id_criador AS "idFormador",
    id_espaco AS "idEspaco",
    modo_chamada_padrao AS "modoChamadaPredefinido",
    permitir_partilha_ecra_aluno::integer AS "permitirPartilhaEcraAluno",
    permitir_camara_aluno::integer AS "permitirCamaraAluno",
    nexo_textos_curso(id, 'objetivo'::text) AS "learningOutcomes",
    nexo_textos_curso(id, 'requisito'::text) AS requirements,
    nexo_documentos_curso(id) AS documents,
    criado_em AS "criadoEm",
    atualizado_em AS "atualizadoEm",
    modo_progressao AS "modoProgressao"
   FROM cursos;

CREATE VIEW course_modules AS
 SELECT id,
    id_curso AS "courseId",
    titulo AS title,
    descricao AS description,
    indice_ordem AS "orderIndex",
    COALESCE(modo_desbloqueio, 'instant'::text) AS "dripMode"
   FROM modulos_curso;

CREATE VIEW courses AS
 SELECT id,
    titulo AS title,
    slug,
    descricao AS description,
    categoria AS category,
    dificuldade AS difficulty,
    url_miniatura AS "thumbnailUrl",
    posicao_miniatura AS "thumbnailPosition",
    url_banner AS "bannerUrl",
    posicao_banner AS "bannerPosition",
    preco AS price,
    (preco = 0::numeric)::integer AS "isFree",
    e_publicado::integer AS "isPublished",
    estado_aprovacao AS "approvalStatus",
    notas_admin AS "adminNotes",
    submetido_para_revisao_em AS "submittedForReviewAt",
    revisto_em AS "reviewedAt",
    duracao_horas AS "durationHours",
    idioma AS language,
    id_criador AS "creatorId",
    id_espaco AS "spaceId",
    modo_chamada_padrao AS "defaultCallMode",
    permitir_partilha_ecra_aluno::integer AS "allowStudentScreenShare",
    permitir_camara_aluno::integer AS "allowStudentCamera",
    nexo_textos_curso(id, 'objetivo'::text) AS "learningOutcomes",
    nexo_textos_curso(id, 'requisito'::text) AS requirements,
    nexo_documentos_curso(id) AS documents,
    criado_em AS "createdAt",
    atualizado_em AS "updatedAt"
   FROM cursos;

CREATE VIEW enrollments AS
 SELECT id,
    id_utilizador AS "userId",
    id_curso AS "courseId",
    inscrito_em AS "enrolledAt",
    concluido_em AS "completedAt",
    COALESCE(( SELECT importado.percentagem
           FROM inscricao_progresso_importado importado
          WHERE importado.id_inscricao = inscricoes.id), nexo_percentagem_calculada(id, id_curso)) AS "progressPercent",
    id_ultima_aula AS "lastLessonId",
    esta_oculto::integer AS "isHidden"
   FROM inscricoes;

CREATE VIEW lesson_progress AS
 SELECT id,
    id_inscricao AS "enrollmentId",
    id_aula AS "lessonId",
    concluido::integer AS completed,
    concluido_em AS "completedAt"
   FROM progresso_aulas;

CREATE VIEW consulta_categorias AS
 SELECT id,
    name,
    slug
   FROM categories;

CREATE VIEW consulta_inscricoes AS
 SELECT id,
    "userId" AS "idUtilizador",
    "courseId" AS "idCurso",
    "enrolledAt" AS "inscritoEm",
    "completedAt" AS "concluidoEm",
    "progressPercent" AS "percentagemProgresso",
    "lastLessonId" AS "idUltimaAula",
    "isHidden" AS "estaOculto"
   FROM enrollments;

CREATE VIEW consulta_modulos_curso AS
 SELECT id,
    "courseId" AS "idCurso",
    title,
    description,
    "orderIndex" AS "indiceOrdem",
    "dripMode" AS "modoDesbloqueio"
   FROM course_modules;

CREATE VIEW consulta_progresso_aulas AS
 SELECT id,
    "enrollmentId" AS "idInscricao",
    "lessonId" AS "idAula",
    completed,
    "completedAt" AS "concluidoEm"
   FROM lesson_progress;

INSERT INTO categorias (id, nome, slug)
VALUES ('categoria-other', 'Outras áreas', 'other'),
       ('categoria-programming', 'Programação', 'programming'),
       ('categoria-design', 'Design', 'design'),
       ('categoria-data', 'Dados e bases de dados', 'data'),
       ('categoria-ai', 'Inteligência artificial', 'ai')
ON CONFLICT DO NOTHING;
