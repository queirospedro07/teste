CREATE TABLE colaboradores_curso (
  id text CONSTRAINT colaboradores_curso_id_not_null NOT NULL,
  id_curso text CONSTRAINT colaboradores_curso_id_curso_not_null NOT NULL,
  id_utilizador text CONSTRAINT colaboradores_curso_id_utilizador_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT colaboradores_curso_criado_em_not_null NOT NULL
);

ALTER TABLE colaboradores_curso ADD CONSTRAINT colaboradores_curso_id_curso_id_utilizador_key UNIQUE (id_curso, id_utilizador);

ALTER TABLE colaboradores_curso ADD CONSTRAINT colaboradores_curso_pkey PRIMARY KEY (id);

ALTER TABLE colaboradores_curso ADD CONSTRAINT colaboradores_curso_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE;

ALTER TABLE colaboradores_curso ADD CONSTRAINT colaboradores_curso_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

CREATE INDEX idx_colaboradores_curso_curso ON colaboradores_curso USING btree (id_curso);

CREATE INDEX idx_colaboradores_curso_utilizador ON colaboradores_curso USING btree (id_utilizador);

CREATE VIEW course_collaborators AS
 SELECT cc.id,
    cc.id_curso AS "courseId",
    cc.id_utilizador AS "userId",
    cc.criado_em AS "createdAt",
    u.nome AS name,
    u.email,
    u.nome_utilizador AS username,
    u.url_avatar AS "avatarUrl",
    u.papel AS role
   FROM colaboradores_curso cc
     JOIN utilizadores u ON cc.id_utilizador = u.id;

CREATE VIEW consulta_colaboradores_curso AS
 SELECT id,
    "courseId" AS "idCurso",
    "userId" AS "idUtilizador",
    "createdAt" AS "criadoEm",
    name,
    email,
    username,
    "avatarUrl" AS "urlAvatar",
    role
   FROM course_collaborators;
