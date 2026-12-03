CREATE TABLE consentimentos_utilizador (
  id_utilizador text CONSTRAINT consentimentos_utilizador_id_utilizador_not_null NOT NULL,
  termos_aceites_em timestamp with time zone CONSTRAINT consentimentos_utilizador_termos_aceites_em_not_null NOT NULL,
  versao_termos text CONSTRAINT consentimentos_utilizador_versao_termos_not_null NOT NULL
);

CREATE TABLE perfis (
  id text CONSTRAINT perfis_id_not_null NOT NULL,
  id_utilizador text CONSTRAINT perfis_id_utilizador_not_null NOT NULL,
  titulo_perfil text,
  url_banner text,
  e_publico boolean DEFAULT true CONSTRAINT perfis_e_publico_not_null NOT NULL,
  mostrar_biografia boolean DEFAULT true CONSTRAINT perfis_mostrar_biografia_not_null NOT NULL,
  mostrar_localizacao boolean DEFAULT true CONSTRAINT perfis_mostrar_localizacao_not_null NOT NULL,
  mostrar_redes_sociais boolean DEFAULT true CONSTRAINT perfis_mostrar_redes_sociais_not_null NOT NULL,
  mostrar_cursos boolean DEFAULT true CONSTRAINT perfis_mostrar_cursos_not_null NOT NULL,
  preferencia_tema text DEFAULT 'light'::text CONSTRAINT perfis_preferencia_tema_not_null NOT NULL
);

CREATE TABLE utilizadores (
  id text CONSTRAINT utilizadores_id_not_null NOT NULL,
  email text CONSTRAINT utilizadores_email_not_null NOT NULL,
  nome_utilizador text CONSTRAINT utilizadores_nome_utilizador_not_null NOT NULL,
  hash_palavra_passe text CONSTRAINT utilizadores_hash_palavra_passe_not_null NOT NULL,
  nome text CONSTRAINT utilizadores_nome_not_null NOT NULL,
  papel text DEFAULT 'STUDENT'::text CONSTRAINT utilizadores_papel_not_null NOT NULL,
  url_avatar text,
  biografia text,
  localizacao text,
  esta_suspenso boolean DEFAULT false CONSTRAINT utilizadores_esta_suspenso_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT utilizadores_criado_em_not_null NOT NULL,
  atualizado_em timestamp with time zone CONSTRAINT utilizadores_atualizado_em_not_null NOT NULL,
  versao_sessao integer DEFAULT 0 CONSTRAINT utilizadores_versao_sessao_not_null NOT NULL,
  admin_formador boolean DEFAULT true CONSTRAINT utilizadores_admin_formador_not_null NOT NULL
);

ALTER TABLE consentimentos_utilizador ADD CONSTRAINT consentimentos_utilizador_pkey PRIMARY KEY (id_utilizador);

ALTER TABLE perfis ADD CONSTRAINT perfis_id_utilizador_key UNIQUE (id_utilizador);

ALTER TABLE perfis ADD CONSTRAINT perfis_pkey PRIMARY KEY (id);

ALTER TABLE utilizadores ADD CONSTRAINT utilizadores_email_key UNIQUE (email);

ALTER TABLE utilizadores ADD CONSTRAINT utilizadores_nome_utilizador_key UNIQUE (nome_utilizador);

ALTER TABLE utilizadores ADD CONSTRAINT utilizadores_papel_valido CHECK ((papel = ANY (ARRAY['STUDENT'::text, 'CREATOR'::text, 'ADMIN'::text])));

ALTER TABLE utilizadores ADD CONSTRAINT utilizadores_pkey PRIMARY KEY (id);

ALTER TABLE consentimentos_utilizador ADD CONSTRAINT consentimentos_utilizador_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE perfis ADD CONSTRAINT perfis_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

CREATE INDEX idx_utilizadores_email ON utilizadores USING btree (email);

CREATE INDEX idx_utilizadores_nome_utilizador ON utilizadores USING btree (nome_utilizador);

CREATE UNIQUE INDEX utilizadores_email_normalizado_uq ON utilizadores USING btree (lower(email));

CREATE UNIQUE INDEX utilizadores_username_normalizado_uq ON utilizadores USING btree (lower(nome_utilizador));

CREATE VIEW users AS
 SELECT id,
    email,
    nome_utilizador AS username,
    hash_palavra_passe AS "passwordHash",
    nome AS name,
    papel AS role,
    url_avatar AS "avatarUrl",
    biografia AS bio,
    localizacao AS location,
    esta_suspenso::integer AS "isSuspended",
    criado_em AS "createdAt",
    atualizado_em AS "updatedAt",
    papel = 'CREATOR'::text OR papel = 'ADMIN'::text AND admin_formador AS "isTeacher"
   FROM utilizadores;

CREATE VIEW consulta_utilizadores AS
 SELECT id,
    email,
    username,
    "passwordHash" AS "hashPalavraPasse",
    name,
    role,
    "avatarUrl" AS "urlAvatar",
    bio,
    location,
    "isSuspended" AS "estaSuspenso",
    "createdAt" AS "criadoEm",
    "updatedAt" AS "atualizadoEm",
    "isTeacher" AS "eFormador"
   FROM users;
