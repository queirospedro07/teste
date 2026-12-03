CREATE TABLE certificados (
  id text CONSTRAINT certificados_id_not_null NOT NULL,
  id_utilizador text CONSTRAINT certificados_id_utilizador_not_null NOT NULL,
  id_curso text CONSTRAINT certificados_id_curso_not_null NOT NULL,
  nome_destinatario text CONSTRAINT certificados_nome_destinatario_not_null NOT NULL,
  titulo_curso text CONSTRAINT certificados_titulo_curso_not_null NOT NULL,
  id_credencial text CONSTRAINT certificados_id_credencial_not_null NOT NULL,
  emitido_em timestamp with time zone CONSTRAINT certificados_emitido_em_not_null NOT NULL
);

ALTER TABLE certificados ADD CONSTRAINT certificados_id_credencial_key UNIQUE (id_credencial);

ALTER TABLE certificados ADD CONSTRAINT certificados_pkey PRIMARY KEY (id);

ALTER TABLE certificados ADD CONSTRAINT certificados_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE;

ALTER TABLE certificados ADD CONSTRAINT certificados_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

CREATE UNIQUE INDEX idx_certificados_utilizador_curso ON certificados USING btree (id_utilizador, id_curso);

CREATE VIEW certificates AS
 SELECT id,
    id_utilizador AS "userId",
    id_curso AS "courseId",
    nome_destinatario AS "recipientName",
    titulo_curso AS "courseTitle",
    id_credencial AS "credentialId",
    emitido_em AS "issuedAt"
   FROM certificados;

CREATE VIEW consulta_certificados AS
 SELECT id,
    "userId" AS "idUtilizador",
    "courseId" AS "idCurso",
    "recipientName" AS "nomeDestinatario",
    "courseTitle" AS "tituloCurso",
    "credentialId" AS "idCredencial",
    "issuedAt" AS "emitidoEm"
   FROM certificates;
