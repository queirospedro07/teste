CREATE TABLE candidaturas_criador (
  id text CONSTRAINT candidaturas_criador_id_not_null NOT NULL,
  id_utilizador text CONSTRAINT candidaturas_criador_id_utilizador_not_null NOT NULL,
  nome_completo text CONSTRAINT candidaturas_criador_nome_completo_not_null NOT NULL,
  biografia text,
  especialidade text CONSTRAINT candidaturas_criador_especialidade_not_null NOT NULL,
  anos_experiencia integer DEFAULT 0 CONSTRAINT candidaturas_criador_anos_experiencia_not_null NOT NULL,
  url_portfolio text,
  motivacao text CONSTRAINT candidaturas_criador_motivacao_not_null NOT NULL,
  cursos_propostos text CONSTRAINT candidaturas_criador_cursos_propostos_not_null NOT NULL,
  url_video_amostra text,
  estado text DEFAULT 'PENDING'::text CONSTRAINT candidaturas_criador_estado_not_null NOT NULL,
  parecer_admin text,
  revisto_por text,
  revisto_em timestamp with time zone,
  criado_em timestamp with time zone CONSTRAINT candidaturas_criador_criado_em_not_null NOT NULL,
  atualizado_em timestamp with time zone CONSTRAINT candidaturas_criador_atualizado_em_not_null NOT NULL
);

ALTER TABLE candidaturas_criador ADD CONSTRAINT candidaturas_criador_pkey PRIMARY KEY (id);

ALTER TABLE candidaturas_criador ADD CONSTRAINT candidaturas_experiencia_valida CHECK ((anos_experiencia >= 0));

ALTER TABLE candidaturas_criador ADD CONSTRAINT candidaturas_criador_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE candidaturas_criador ADD CONSTRAINT candidaturas_revisor_fk FOREIGN KEY (revisto_por) REFERENCES utilizadores(id) ON DELETE SET NULL;

CREATE INDEX idx_candidaturas_criador_estado ON candidaturas_criador USING btree (estado);

CREATE INDEX idx_candidaturas_criador_utilizador ON candidaturas_criador USING btree (id_utilizador);

CREATE VIEW creator_applications AS
 SELECT id,
    id_utilizador AS "userId",
    nome_completo AS "fullName",
    biografia AS bio,
    especialidade AS expertise,
    anos_experiencia AS "experienceYears",
    url_portfolio AS "portfolioUrl",
    motivacao AS motivation,
    cursos_propostos AS "proposedCourses",
    url_video_amostra AS "sampleVideoUrl",
    estado AS status,
    parecer_admin AS "adminFeedback",
    revisto_por AS "reviewedBy",
    revisto_em AS "reviewedAt",
    criado_em AS "createdAt",
    atualizado_em AS "updatedAt"
   FROM candidaturas_criador;

CREATE VIEW consulta_candidaturas_formador AS
 SELECT id,
    "userId" AS "idUtilizador",
    "fullName" AS "nomeCompleto",
    bio,
    expertise,
    "experienceYears" AS "anosExperiencia",
    "portfolioUrl" AS "urlPortefolio",
    motivation,
    "proposedCourses" AS "cursosPropostos",
    "sampleVideoUrl" AS "urlVideoExemplo",
    status,
    "adminFeedback" AS "parecerAdministracao",
    "reviewedBy" AS "revistoPor",
    "reviewedAt" AS "revistoEm",
    "createdAt" AS "criadoEm",
    "updatedAt" AS "atualizadoEm"
   FROM creator_applications;
