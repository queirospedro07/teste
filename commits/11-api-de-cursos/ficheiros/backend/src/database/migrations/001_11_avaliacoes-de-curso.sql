CREATE TABLE avaliacoes (
  id text CONSTRAINT avaliacoes_id_not_null NOT NULL,
  id_curso text CONSTRAINT avaliacoes_id_curso_not_null NOT NULL,
  id_utilizador text CONSTRAINT avaliacoes_id_utilizador_not_null NOT NULL,
  classificacao smallint CONSTRAINT avaliacoes_classificacao_not_null NOT NULL,
  comentario text CONSTRAINT avaliacoes_comentario_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT avaliacoes_criado_em_not_null NOT NULL
);

ALTER TABLE avaliacoes ADD CONSTRAINT avaliacoes_classificacao_valida CHECK (((classificacao >= 1) AND (classificacao <= 5)));

ALTER TABLE avaliacoes ADD CONSTRAINT avaliacoes_pkey PRIMARY KEY (id);

ALTER TABLE avaliacoes ADD CONSTRAINT avaliacoes_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE;

ALTER TABLE avaliacoes ADD CONSTRAINT avaliacoes_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

CREATE UNIQUE INDEX avaliacoes_aluno_curso_uq ON avaliacoes USING btree (id_curso, id_utilizador);

CREATE VIEW reviews AS
 SELECT id,
    id_curso AS "courseId",
    id_utilizador AS "userId",
    classificacao AS rating,
    comentario AS comment,
    criado_em AS "createdAt"
   FROM avaliacoes;

CREATE VIEW consulta_avaliacoes AS
 SELECT id,
    "courseId" AS "idCurso",
    "userId" AS "idUtilizador",
    rating,
    comment,
    "createdAt" AS "criadoEm"
   FROM reviews;
