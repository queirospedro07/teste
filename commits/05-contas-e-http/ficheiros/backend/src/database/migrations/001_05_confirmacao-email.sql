CREATE TABLE confirmacoes_email (
  email text CONSTRAINT confirmacoes_email_email_not_null NOT NULL,
  id uuid CONSTRAINT confirmacoes_email_id_not_null NOT NULL,
  codigo_resumo bytea CONSTRAINT confirmacoes_email_codigo_resumo_not_null NOT NULL,
  enviado_em timestamp with time zone CONSTRAINT confirmacoes_email_enviado_em_not_null NOT NULL,
  expira_em timestamp with time zone CONSTRAINT confirmacoes_email_expira_em_not_null NOT NULL,
  tentativas smallint DEFAULT 0 CONSTRAINT confirmacoes_email_tentativas_not_null NOT NULL
);

ALTER TABLE confirmacoes_email ADD CONSTRAINT confirmacoes_email_check CHECK ((expira_em > enviado_em));

ALTER TABLE confirmacoes_email ADD CONSTRAINT confirmacoes_email_codigo_resumo_check CHECK ((octet_length(codigo_resumo) = 32));

ALTER TABLE confirmacoes_email ADD CONSTRAINT confirmacoes_email_id_key UNIQUE (id);

ALTER TABLE confirmacoes_email ADD CONSTRAINT confirmacoes_email_pkey PRIMARY KEY (email);

ALTER TABLE confirmacoes_email ADD CONSTRAINT confirmacoes_email_tentativas_check CHECK (((tentativas >= 0) AND (tentativas <= 5)));

CREATE INDEX confirmacoes_email_expiracao_idx ON confirmacoes_email USING btree (expira_em);
