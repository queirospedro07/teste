CREATE TABLE simulacoes_pagamento (
  id text CONSTRAINT simulacoes_pagamento_id_not_null NOT NULL,
  id_utilizador text CONSTRAINT simulacoes_pagamento_id_utilizador_not_null NOT NULL,
  id_curso text CONSTRAINT simulacoes_pagamento_id_curso_not_null NOT NULL,
  montante_centimos integer CONSTRAINT simulacoes_pagamento_montante_centimos_not_null NOT NULL,
  moeda character varying(3) DEFAULT 'EUR'::text CONSTRAINT simulacoes_pagamento_moeda_not_null NOT NULL,
  metodo text CONSTRAINT simulacoes_pagamento_metodo_not_null NOT NULL,
  estado text CONSTRAINT simulacoes_pagamento_estado_not_null NOT NULL,
  criado_em timestamp with time zone CONSTRAINT simulacoes_pagamento_criado_em_not_null NOT NULL
);

ALTER TABLE simulacoes_pagamento ADD CONSTRAINT simulacoes_pagamento_estado_check CHECK ((estado = ANY (ARRAY['approved'::text, 'declined'::text])));

ALTER TABLE simulacoes_pagamento ADD CONSTRAINT simulacoes_pagamento_metodo_check CHECK ((metodo = ANY (ARRAY['card'::text, 'mbway'::text, 'multibanco'::text])));

ALTER TABLE simulacoes_pagamento ADD CONSTRAINT simulacoes_pagamento_moeda_valida CHECK (((moeda)::text ~ '^[A-Z]{3}$'::text));

ALTER TABLE simulacoes_pagamento ADD CONSTRAINT simulacoes_pagamento_montante_centimos_check CHECK ((montante_centimos > 0));

ALTER TABLE simulacoes_pagamento ADD CONSTRAINT simulacoes_pagamento_pkey PRIMARY KEY (id);

ALTER TABLE simulacoes_pagamento ADD CONSTRAINT simulacoes_pagamento_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE;

ALTER TABLE simulacoes_pagamento ADD CONSTRAINT simulacoes_pagamento_id_utilizador_fkey FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE;

CREATE INDEX idx_simulacoes_utilizador ON simulacoes_pagamento USING btree (id_utilizador, criado_em);

CREATE UNIQUE INDEX idx_simulacoes_aprovadas_utilizador_curso ON simulacoes_pagamento USING btree (id_utilizador, id_curso) WHERE (estado = 'approved'::text);
