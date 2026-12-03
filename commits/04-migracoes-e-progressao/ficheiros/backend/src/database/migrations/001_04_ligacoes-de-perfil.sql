CREATE TABLE perfil_ligacoes (
  id_utilizador text CONSTRAINT perfil_ligacoes_id_utilizador_not_null NOT NULL,
  rede text CONSTRAINT perfil_ligacoes_rede_not_null NOT NULL,
  url text CONSTRAINT perfil_ligacoes_url_not_null NOT NULL
);

ALTER TABLE perfil_ligacoes ADD CONSTRAINT perfil_ligacoes_pkey PRIMARY KEY (id_utilizador, rede);

ALTER TABLE perfil_ligacoes ADD CONSTRAINT perfil_ligacoes_rede_check CHECK ((rede = ANY (ARRAY['website'::text, 'github'::text, 'linkedin'::text, 'instagram'::text, 'twitter'::text, 'youtube'::text, 'tiktok'::text, 'twitch'::text, 'discord'::text, 'facebook'::text])));

ALTER TABLE perfil_ligacoes ADD CONSTRAINT perfil_ligacoes_url_check CHECK ((char_length(btrim(url)) > 0));

ALTER TABLE perfil_ligacoes ADD CONSTRAINT perfil_ligacoes_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

CREATE VIEW profiles AS
 SELECT id,
    id_utilizador AS "userId",
    titulo_perfil AS headline,
    ( SELECT link.url
           FROM perfil_ligacoes link
          WHERE link.id_utilizador = perfis.id_utilizador AND link.rede = 'website'::text) AS website,
    ( SELECT link.url
           FROM perfil_ligacoes link
          WHERE link.id_utilizador = perfis.id_utilizador AND link.rede = 'github'::text) AS github,
    ( SELECT link.url
           FROM perfil_ligacoes link
          WHERE link.id_utilizador = perfis.id_utilizador AND link.rede = 'linkedin'::text) AS linkedin,
    url_banner AS "bannerUrl",
    e_publico::integer AS "isPublic",
    mostrar_biografia::integer AS "showBio",
    mostrar_localizacao::integer AS "showLocation",
    mostrar_redes_sociais::integer AS "showSocials",
    mostrar_cursos::integer AS "showCourses",
    preferencia_tema AS "themePreference"
   FROM perfis;

CREATE VIEW consulta_perfis AS
 SELECT id,
    "userId" AS "idUtilizador",
    headline,
    website,
    github,
    linkedin,
    "bannerUrl" AS "urlCapa",
    "isPublic" AS "ePublico",
    "showBio" AS "mostrarBiografia",
    "showLocation" AS "mostrarLocalizacao",
    "showSocials" AS "mostrarRedesSociais",
    "showCourses" AS "mostrarCursos",
    "themePreference" AS "preferenciaTema"
   FROM profiles;
