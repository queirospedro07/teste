CREATE TABLE amizades (
  id text CONSTRAINT amizades_id_not_null NOT NULL,
  id_solicitante text CONSTRAINT amizades_id_solicitante_not_null NOT NULL,
  id_destinatario text CONSTRAINT amizades_id_destinatario_not_null NOT NULL,
  estado text DEFAULT 'PENDING'::text CONSTRAINT amizades_estado_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT amizades_criado_em_not_null NOT NULL,
  atualizado_em timestamp with time zone CONSTRAINT amizades_atualizado_em_not_null NOT NULL
);

CREATE TABLE mensagens_diretas (
  id text CONSTRAINT mensagens_diretas_id_not_null NOT NULL,
  id_remetente text CONSTRAINT mensagens_diretas_id_remetente_not_null NOT NULL,
  id_destinatario text CONSTRAINT mensagens_diretas_id_destinatario_not_null NOT NULL,
  conteudo text CONSTRAINT mensagens_diretas_conteudo_not_null NOT NULL,
  esta_lida boolean DEFAULT false CONSTRAINT mensagens_diretas_esta_lida_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT mensagens_diretas_criado_em_not_null NOT NULL
);

CREATE TABLE seguidores (
  id text CONSTRAINT seguidores_id_not_null NOT NULL,
  id_seguidor text CONSTRAINT seguidores_id_seguidor_not_null NOT NULL,
  id_a_seguir text CONSTRAINT seguidores_id_a_seguir_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT seguidores_criado_em_not_null NOT NULL
);

ALTER TABLE amizades ADD CONSTRAINT amizades_id_solicitante_id_destinatario_key UNIQUE (id_solicitante, id_destinatario);

ALTER TABLE amizades ADD CONSTRAINT amizades_pkey PRIMARY KEY (id);

ALTER TABLE amizades ADD CONSTRAINT amizades_utilizadores_distintos CHECK ((id_solicitante <> id_destinatario));

ALTER TABLE mensagens_diretas ADD CONSTRAINT mensagens_diretas_pkey PRIMARY KEY (id);

ALTER TABLE seguidores ADD CONSTRAINT seguidores_id_seguidor_id_a_seguir_key UNIQUE (id_seguidor, id_a_seguir);

ALTER TABLE seguidores ADD CONSTRAINT seguidores_pkey PRIMARY KEY (id);

ALTER TABLE seguidores ADD CONSTRAINT seguidores_utilizadores_distintos CHECK ((id_seguidor <> id_a_seguir));

ALTER TABLE amizades ADD CONSTRAINT amizades_id_destinatario_fkey FOREIGN KEY (id_destinatario) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE amizades ADD CONSTRAINT amizades_id_solicitante_fkey FOREIGN KEY (id_solicitante) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE mensagens_diretas ADD CONSTRAINT mensagens_diretas_id_destinatario_fkey FOREIGN KEY (id_destinatario) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE mensagens_diretas ADD CONSTRAINT mensagens_diretas_id_remetente_fkey FOREIGN KEY (id_remetente) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE seguidores ADD CONSTRAINT seguidores_id_a_seguir_fkey FOREIGN KEY (id_a_seguir) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE seguidores ADD CONSTRAINT seguidores_id_seguidor_fkey FOREIGN KEY (id_seguidor) REFERENCES utilizadores(id) ON DELETE CASCADE;

CREATE INDEX mensagens_diretas_conversa_idx ON mensagens_diretas USING btree (id_remetente, id_destinatario, criado_em, id);

CREATE INDEX seguidores_destino_idx ON seguidores USING btree (id_a_seguir, id_seguidor);

CREATE VIEW direct_messages AS
 SELECT id,
    id_remetente AS "senderId",
    id_destinatario AS "receiverId",
    conteudo AS content,
    esta_lida::integer AS "isRead",
    criado_em AS "createdAt"
   FROM mensagens_diretas;

CREATE VIEW follows AS
 SELECT id,
    id_seguidor AS "followerId",
    id_a_seguir AS "followingId",
    criado_em AS "createdAt"
   FROM seguidores;

CREATE VIEW friendships AS
 SELECT id,
    id_solicitante AS "requesterId",
    id_destinatario AS "addresseeId",
    estado AS status,
    criado_em AS "createdAt",
    atualizado_em AS "updatedAt"
   FROM amizades;

CREATE VIEW consulta_amizades AS
 SELECT id,
    "requesterId" AS "idSolicitante",
    "addresseeId" AS "idDestinatario",
    status,
    "createdAt" AS "criadoEm",
    "updatedAt" AS "atualizadoEm"
   FROM friendships;

CREATE VIEW consulta_mensagens_diretas AS
 SELECT id,
    "senderId" AS "idRemetente",
    "receiverId" AS "idDestinatarioMensagem",
    content,
    "isRead" AS "estaLida",
    "createdAt" AS "criadoEm"
   FROM direct_messages;

CREATE VIEW consulta_seguidores AS
 SELECT id,
    "followerId" AS "idSeguidor",
    "followingId" AS "idSeguido",
    "createdAt" AS "criadoEm"
   FROM follows;
