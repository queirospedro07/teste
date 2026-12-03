CREATE TABLE notificacoes (
  id text CONSTRAINT notificacoes_id_not_null NOT NULL,
  id_utilizador text CONSTRAINT notificacoes_id_utilizador_not_null NOT NULL,
  tipo text CONSTRAINT notificacoes_tipo_not_null NOT NULL,
  titulo text CONSTRAINT notificacoes_titulo_not_null NOT NULL,
  conteudo text CONSTRAINT notificacoes_conteudo_not_null NOT NULL,
  ligacao text,
  esta_lida boolean DEFAULT false CONSTRAINT notificacoes_esta_lida_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT notificacoes_criado_em_not_null NOT NULL
);

ALTER TABLE notificacoes ADD CONSTRAINT notificacoes_pkey PRIMARY KEY (id);

ALTER TABLE notificacoes ADD CONSTRAINT notificacoes_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

CREATE INDEX idx_notificacoes_utilizador ON notificacoes USING btree (id_utilizador);

CREATE VIEW notifications AS
 SELECT id,
    id_utilizador AS "userId",
    tipo AS type,
    titulo AS title,
    conteudo AS content,
    ligacao AS link,
    esta_lida::integer AS "isRead",
    criado_em AS "createdAt"
   FROM notificacoes;

CREATE VIEW consulta_notificacoes AS
 SELECT id,
    "userId" AS "idUtilizador",
    type,
    title,
    content,
    link,
    "isRead" AS "estaLida",
    "createdAt" AS "criadoEm"
   FROM notifications;
