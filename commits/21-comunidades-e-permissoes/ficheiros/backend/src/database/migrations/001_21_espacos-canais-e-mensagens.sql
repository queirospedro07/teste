CREATE TABLE canais (
  id text CONSTRAINT canais_id_not_null NOT NULL,
  id_espaco text CONSTRAINT canais_id_espaco_not_null NOT NULL,
  nome text CONSTRAINT canais_nome_not_null NOT NULL,
  tipo text DEFAULT 'text'::text CONSTRAINT canais_tipo_not_null NOT NULL,
  topico text,
  indice_ordem integer DEFAULT 0 CONSTRAINT canais_indice_ordem_not_null NOT NULL,
  esta_bloqueado boolean DEFAULT false CONSTRAINT canais_esta_bloqueado_not_null NOT NULL,
  modo_acesso text DEFAULT 'discussion'::text,
  modo_voz text DEFAULT 'open'::text,
  questao_orientadora text,
  diretrizes text
);

CREATE TABLE espacos (
  id text CONSTRAINT espacos_id_not_null NOT NULL,
  nome text CONSTRAINT espacos_nome_not_null NOT NULL,
  slug text CONSTRAINT espacos_slug_not_null NOT NULL,
  descricao text,
  url_icone text,
  url_banner text,
  e_privado boolean DEFAULT false CONSTRAINT espacos_e_privado_not_null NOT NULL,
  categoria text CONSTRAINT espacos_categoria_not_null NOT NULL,
  id_proprietario text CONSTRAINT espacos_id_proprietario_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT espacos_criado_em_not_null NOT NULL
);

CREATE TABLE membros_espacos (
  id text CONSTRAINT membros_espacos_id_not_null NOT NULL,
  id_utilizador text CONSTRAINT membros_espacos_id_utilizador_not_null NOT NULL,
  id_espaco text CONSTRAINT membros_espacos_id_espaco_not_null NOT NULL,
  papel text DEFAULT 'MEMBER'::text CONSTRAINT membros_espacos_papel_not_null NOT NULL,
  aderiu_em timestamp with time zone CONSTRAINT membros_espacos_aderiu_em_not_null NOT NULL
);

CREATE TABLE mensagem_anexos (
  id_mensagem text CONSTRAINT mensagem_anexos_id_mensagem_not_null NOT NULL,
  ordem integer CONSTRAINT mensagem_anexos_ordem_not_null NOT NULL,
  anexo jsonb CONSTRAINT mensagem_anexos_anexo_not_null NOT NULL
);

CREATE TABLE mensagens (
  id text CONSTRAINT mensagens_id_not_null NOT NULL,
  id_canal text CONSTRAINT mensagens_id_canal_not_null NOT NULL,
  id_utilizador text CONSTRAINT mensagens_id_utilizador_not_null NOT NULL,
  conteudo text CONSTRAINT mensagens_conteudo_not_null NOT NULL,
  id_pai text,
  esta_afixado boolean DEFAULT false CONSTRAINT mensagens_esta_afixado_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT mensagens_criado_em_not_null NOT NULL,
  atualizado_em timestamp with time zone CONSTRAINT mensagens_atualizado_em_not_null NOT NULL
);

CREATE TABLE resolucoes_mensagens (
  id_mensagem text CONSTRAINT resolucoes_mensagens_id_mensagem_not_null NOT NULL,
  id_utilizador text CONSTRAINT resolucoes_mensagens_id_utilizador_not_null NOT NULL,
  resolvido_em timestamp with time zone CONSTRAINT resolucoes_mensagens_resolvido_em_not_null NOT NULL
);

ALTER TABLE canais ADD CONSTRAINT canais_ordem_valida CHECK ((indice_ordem >= 0));

ALTER TABLE canais ADD CONSTRAINT canais_pkey PRIMARY KEY (id);

ALTER TABLE canais ADD CONSTRAINT canais_tipo_valido CHECK ((tipo = ANY (ARRAY['text'::text, 'voice'::text, 'announcement'::text, 'qa'::text, 'project'::text, 'showcase'::text])));

ALTER TABLE espacos ADD CONSTRAINT espacos_pkey PRIMARY KEY (id);

ALTER TABLE espacos ADD CONSTRAINT espacos_slug_key UNIQUE (slug);

ALTER TABLE membros_espacos ADD CONSTRAINT membros_espacos_id_utilizador_id_espaco_key UNIQUE (id_utilizador, id_espaco);

ALTER TABLE membros_espacos ADD CONSTRAINT membros_espacos_pkey PRIMARY KEY (id);

ALTER TABLE mensagem_anexos ADD CONSTRAINT mensagem_anexos_ordem_check CHECK ((ordem > 0));

ALTER TABLE mensagem_anexos ADD CONSTRAINT mensagem_anexos_pkey PRIMARY KEY (id_mensagem, ordem);

ALTER TABLE mensagens ADD CONSTRAINT mensagens_canal_id_uq UNIQUE (id_canal, id);

ALTER TABLE mensagens ADD CONSTRAINT mensagens_pai_distinto CHECK ((id_pai IS DISTINCT FROM id));

ALTER TABLE mensagens ADD CONSTRAINT mensagens_pkey PRIMARY KEY (id);

ALTER TABLE resolucoes_mensagens ADD CONSTRAINT resolucoes_mensagens_pkey PRIMARY KEY (id_mensagem);

ALTER TABLE canais ADD CONSTRAINT canais_id_espaco_fkey FOREIGN KEY (id_espaco) REFERENCES espacos(id) ON DELETE CASCADE;

ALTER TABLE cursos ADD CONSTRAINT cursos_espaco_fk FOREIGN KEY (id_espaco) REFERENCES espacos(id) ON DELETE SET NULL;

ALTER TABLE espacos ADD CONSTRAINT espacos_categoria_fk FOREIGN KEY (categoria) REFERENCES categorias(slug);

ALTER TABLE espacos ADD CONSTRAINT espacos_id_proprietario_fkey FOREIGN KEY (id_proprietario) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE membros_espacos ADD CONSTRAINT membros_espacos_id_espaco_fkey FOREIGN KEY (id_espaco) REFERENCES espacos(id) ON DELETE CASCADE;

ALTER TABLE membros_espacos ADD CONSTRAINT membros_espacos_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE mensagem_anexos ADD CONSTRAINT mensagem_anexos_id_mensagem_fkey FOREIGN KEY (id_mensagem) REFERENCES mensagens(id) ON DELETE CASCADE;

ALTER TABLE mensagens ADD CONSTRAINT mensagens_id_canal_fkey FOREIGN KEY (id_canal) REFERENCES canais(id) ON DELETE CASCADE;

ALTER TABLE mensagens ADD CONSTRAINT mensagens_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

ALTER TABLE mensagens ADD CONSTRAINT mensagens_pai_no_canal_fk FOREIGN KEY (id_canal, id_pai) REFERENCES mensagens(id_canal, id) ON DELETE SET NULL (id_pai);

ALTER TABLE resolucoes_mensagens ADD CONSTRAINT resolucoes_mensagens_id_mensagem_fkey FOREIGN KEY (id_mensagem) REFERENCES mensagens(id) ON DELETE CASCADE;

ALTER TABLE resolucoes_mensagens ADD CONSTRAINT resolucoes_mensagens_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id);

CREATE INDEX membros_espacos_curso_idx ON membros_espacos USING btree (id_espaco, id_utilizador);

CREATE INDEX idx_mensagens_canal ON mensagens USING btree (id_canal);

CREATE INDEX mensagens_canal_data_idx ON mensagens USING btree (id_canal, criado_em, id);

CREATE TRIGGER espacos_categoria_valida BEFORE INSERT OR UPDATE OF categoria ON espacos FOR EACH ROW EXECUTE FUNCTION nexo_associar_categoria();

CREATE VIEW channels AS
 SELECT id,
    id_espaco AS "spaceId",
    nome AS name,
    tipo AS type,
    topico AS topic,
    indice_ordem AS "orderIndex",
    (tipo = 'voice'::text)::integer AS "isVoice",
    esta_bloqueado::integer AS "isLocked",
    modo_acesso AS "accessMode",
    modo_voz AS "voiceMode",
    questao_orientadora AS "guidingQuestion",
    diretrizes AS guidelines
   FROM canais;

CREATE VIEW memberships AS
 SELECT id,
    id_utilizador AS "userId",
    id_espaco AS "spaceId",
    papel AS role,
    aderiu_em AS "joinedAt"
   FROM membros_espacos;

CREATE VIEW messages AS
 SELECT id,
    id_canal AS "channelId",
    id_utilizador AS "userId",
    conteudo AS content,
    id_pai AS "parentId",
    ( SELECT jsonb_agg(a.anexo ORDER BY a.ordem)::text AS jsonb_agg
           FROM mensagem_anexos a
          WHERE a.id_mensagem = mensagens.id) AS attachments,
    esta_afixado::integer AS "isPinned",
    criado_em AS "createdAt",
    atualizado_em AS "updatedAt"
   FROM mensagens;

CREATE VIEW spaces AS
 SELECT id,
    nome AS name,
    slug,
    descricao AS description,
    url_icone AS "iconUrl",
    url_banner AS "bannerUrl",
    e_privado::integer AS "isPrivate",
    categoria AS category,
    id_proprietario AS "ownerId",
    ( SELECT count(*)::integer AS count
           FROM membros_espacos membro
          WHERE membro.id_espaco = espacos.id) AS "memberCount",
    criado_em AS "createdAt"
   FROM espacos;

CREATE VIEW consulta_canais AS
 SELECT id,
    "spaceId" AS "idEspaco",
    name,
    type,
    topic,
    "orderIndex" AS "indiceOrdem",
    "isVoice" AS "eVoz",
    "isLocked" AS "estaBloqueado",
    "accessMode" AS "modoAcesso",
    "voiceMode" AS "modoVoz",
    "guidingQuestion" AS "perguntaOrientadora",
    guidelines
   FROM channels;

CREATE VIEW consulta_espacos AS
 SELECT id,
    name,
    slug,
    description,
    "iconUrl" AS "urlIcone",
    "bannerUrl" AS "urlCapa",
    "isPrivate" AS "ePrivado",
    category,
    "ownerId" AS "idProprietario",
    "memberCount" AS "totalMembros",
    "createdAt" AS "criadoEm"
   FROM spaces;

CREATE VIEW consulta_membros_espacos AS
 SELECT id,
    "userId" AS "idUtilizador",
    "spaceId" AS "idEspaco",
    role,
    "joinedAt" AS "aderiuEm"
   FROM memberships;

CREATE VIEW consulta_mensagens AS
 SELECT id,
    "channelId" AS "idCanal",
    "userId" AS "idUtilizador",
    content,
    "parentId" AS "idPai",
    attachments,
    "isPinned" AS "estaAfixada",
    "createdAt" AS "criadoEm",
    "updatedAt" AS "atualizadoEm"
   FROM messages;
