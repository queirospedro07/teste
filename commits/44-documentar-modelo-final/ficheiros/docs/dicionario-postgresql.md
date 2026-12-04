# Dicionário PostgreSQL do NEXO

[Regras de normalização e atualização](modelo-de-dados.md)

Inventário das tabelas físicas depois de aplicar a migração 018. Os tipos, valores predefinidos, chaves e índices foram obtidos diretamente do catálogo PostgreSQL. As vistas de leitura mantêm os formatos de compatibilidade da aplicação.

## Tabelas

- [amizades](#amizades)
- [aulas](#aulas)
- [avaliacoes](#avaliacoes)
- [canais](#canais)
- [candidaturas_criador](#candidaturas_criador)
- [categorias](#categorias)
- [certificados](#certificados)
- [colaboradores_curso](#colaboradores_curso)
- [confirmacoes_email](#confirmacoes_email)
- [consentimentos_utilizador](#consentimentos_utilizador)
- [curso_documentos](#curso_documentos)
- [curso_textos](#curso_textos)
- [cursos](#cursos)
- [espacos](#espacos)
- [inscricao_progresso_importado](#inscricao_progresso_importado)
- [inscricoes](#inscricoes)
- [membros_espacos](#membros_espacos)
- [mensagem_anexos](#mensagem_anexos)
- [mensagens](#mensagens)
- [mensagens_diretas](#mensagens_diretas)
- [modulos_curso](#modulos_curso)
- [nexo_migrations](#nexo_migrations)
- [notas](#notas)
- [notificacoes](#notificacoes)
- [perfil_ligacoes](#perfil_ligacoes)
- [perfis](#perfis)
- [pergunta_opcoes](#pergunta_opcoes)
- [pergunta_palavras_chave](#pergunta_palavras_chave)
- [perguntas_quiz](#perguntas_quiz)
- [progresso_aulas](#progresso_aulas)
- [questionarios](#questionarios)
- [resolucoes_mensagens](#resolucoes_mensagens)
- [resposta_opcoes](#resposta_opcoes)
- [respostas_questionario](#respostas_questionario)
- [seguidores](#seguidores)
- [simulacoes_pagamento](#simulacoes_pagamento)
- [submissoes_projeto](#submissoes_projeto)
- [submissoes_questionario](#submissoes_questionario)
- [utilizadores](#utilizadores)

## amizades

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_solicitante` | `text` | Sim | — |
| `id_destinatario` | `text` | Sim | — |
| `estado` | `text` | Sim | `'PENDING'::text` |
| `criado_em` | `timestamp with time zone` | Sim | — |
| `atualizado_em` | `timestamp with time zone` | Sim | — |

- `amizades_id_destinatario_fkey` · `FOREIGN KEY (id_destinatario) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `amizades_id_solicitante_fkey` · `FOREIGN KEY (id_solicitante) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `amizades_id_solicitante_id_destinatario_key` · `UNIQUE (id_solicitante, id_destinatario)`
- `amizades_pkey` · `PRIMARY KEY (id)`
- `amizades_utilizadores_distintos` · `CHECK (id_solicitante <> id_destinatario)`

## aulas

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_modulo` | `text` | Sim | — |
| `titulo` | `text` | Sim | — |
| `tipo` | `text` | Sim | `'video'::text` |
| `conteudo` | `text` | Não | — |
| `url_video` | `text` | Não | — |
| `duracao_minutos` | `integer` | Sim | `15` |
| `indice_ordem` | `integer` | Sim | `0` |

- `aulas_id_modulo_fkey` · `FOREIGN KEY (id_modulo) REFERENCES modulos_curso(id) ON DELETE CASCADE`
- `aulas_medidas_validas` · `CHECK (duracao_minutos >= 0 AND indice_ordem >= 0)`
- `aulas_pkey` · `PRIMARY KEY (id)`
- `aulas_questionario_sem_copia` · `CHECK (tipo <> 'quiz'::text OR conteudo IS NULL)`
- `aulas_tipo_valido` · `CHECK (tipo = ANY (ARRAY['video'::text, 'text'::text, 'article'::text, 'resource'::text, 'quiz'::text, 'project'::text]))`
- `idx_aulas_modulo` · `CREATE INDEX idx_aulas_modulo ON public.aulas USING btree (id_modulo)`

## avaliacoes

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_curso` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `classificacao` | `smallint` | Sim | — |
| `comentario` | `text` | Sim | — |
| `criado_em` | `timestamp with time zone` | Sim | — |

- `avaliacoes_classificacao_valida` · `CHECK (classificacao >= 1 AND classificacao <= 5)`
- `avaliacoes_id_curso_fkey` · `FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE`
- `avaliacoes_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `avaliacoes_pkey` · `PRIMARY KEY (id)`
- `avaliacoes_aluno_curso_uq` · `CREATE UNIQUE INDEX avaliacoes_aluno_curso_uq ON public.avaliacoes USING btree (id_curso, id_utilizador)`

## canais

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_espaco` | `text` | Sim | — |
| `nome` | `text` | Sim | — |
| `tipo` | `text` | Sim | `'text'::text` |
| `topico` | `text` | Não | — |
| `indice_ordem` | `integer` | Sim | `0` |
| `esta_bloqueado` | `boolean` | Sim | `false` |
| `modo_acesso` | `text` | Não | `'discussion'::text` |
| `modo_voz` | `text` | Não | `'open'::text` |
| `questao_orientadora` | `text` | Não | — |
| `diretrizes` | `text` | Não | — |

- `canais_id_espaco_fkey` · `FOREIGN KEY (id_espaco) REFERENCES espacos(id) ON DELETE CASCADE`
- `canais_ordem_valida` · `CHECK (indice_ordem >= 0)`
- `canais_pkey` · `PRIMARY KEY (id)`
- `canais_tipo_valido` · `CHECK (tipo = ANY (ARRAY['text'::text, 'voice'::text, 'announcement'::text, 'qa'::text, 'project'::text, 'showcase'::text]))`

## candidaturas_criador

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `nome_completo` | `text` | Sim | — |
| `biografia` | `text` | Não | — |
| `especialidade` | `text` | Sim | — |
| `anos_experiencia` | `integer` | Sim | `0` |
| `url_portfolio` | `text` | Não | — |
| `motivacao` | `text` | Sim | — |
| `cursos_propostos` | `text` | Sim | — |
| `url_video_amostra` | `text` | Não | — |
| `estado` | `text` | Sim | `'PENDING'::text` |
| `parecer_admin` | `text` | Não | — |
| `revisto_por` | `text` | Não | — |
| `revisto_em` | `timestamp with time zone` | Não | — |
| `criado_em` | `timestamp with time zone` | Sim | — |
| `atualizado_em` | `timestamp with time zone` | Sim | — |

- `candidaturas_criador_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `candidaturas_criador_pkey` · `PRIMARY KEY (id)`
- `candidaturas_experiencia_valida` · `CHECK (anos_experiencia >= 0)`
- `candidaturas_revisor_fk` · `FOREIGN KEY (revisto_por) REFERENCES utilizadores(id) ON DELETE SET NULL`
- `idx_candidaturas_criador_estado` · `CREATE INDEX idx_candidaturas_criador_estado ON public.candidaturas_criador USING btree (estado)`
- `idx_candidaturas_criador_utilizador` · `CREATE INDEX idx_candidaturas_criador_utilizador ON public.candidaturas_criador USING btree (id_utilizador)`

## categorias

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `nome` | `text` | Sim | — |
| `slug` | `text` | Sim | — |

- `categorias_nome_key` · `UNIQUE (nome)`
- `categorias_pkey` · `PRIMARY KEY (id)`
- `categorias_slug_key` · `UNIQUE (slug)`

## certificados

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `id_curso` | `text` | Sim | — |
| `nome_destinatario` | `text` | Sim | — |
| `titulo_curso` | `text` | Sim | — |
| `id_credencial` | `text` | Sim | — |
| `emitido_em` | `timestamp with time zone` | Sim | — |

- `certificados_id_credencial_key` · `UNIQUE (id_credencial)`
- `certificados_id_curso_fkey` · `FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE`
- `certificados_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `certificados_pkey` · `PRIMARY KEY (id)`
- `idx_certificados_utilizador_curso` · `CREATE UNIQUE INDEX idx_certificados_utilizador_curso ON public.certificados USING btree (id_utilizador, id_curso)`

## colaboradores_curso

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_curso` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `criado_em` | `timestamp with time zone` | Sim | — |

- `colaboradores_curso_id_curso_fkey` · `FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE`
- `colaboradores_curso_id_curso_id_utilizador_key` · `UNIQUE (id_curso, id_utilizador)`
- `colaboradores_curso_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `colaboradores_curso_pkey` · `PRIMARY KEY (id)`
- `idx_colaboradores_curso_curso` · `CREATE INDEX idx_colaboradores_curso_curso ON public.colaboradores_curso USING btree (id_curso)`
- `idx_colaboradores_curso_utilizador` · `CREATE INDEX idx_colaboradores_curso_utilizador ON public.colaboradores_curso USING btree (id_utilizador)`

## confirmacoes_email

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `email` | `text` | Sim | — |
| `id` | `uuid` | Sim | — |
| `codigo_resumo` | `bytea` | Sim | — |
| `enviado_em` | `timestamp with time zone` | Sim | — |
| `expira_em` | `timestamp with time zone` | Sim | — |
| `tentativas` | `smallint` | Sim | `0` |

- Chave primária por endereço e identificador UUID único.
- Resumo de 32 bytes, validade posterior ao envio e entre 0 e 5 tentativas.
- Índice em `expira_em` para apagar pedidos expirados.

## consentimentos_utilizador

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_utilizador` | `text` | Sim | — |
| `termos_aceites_em` | `timestamp with time zone` | Sim | — |
| `versao_termos` | `text` | Sim | — |

- `consentimentos_utilizador_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `consentimentos_utilizador_pkey` · `PRIMARY KEY (id_utilizador)`

## curso_documentos

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_curso` | `text` | Sim | — |
| `ordem` | `integer` | Sim | — |
| `referencia` | `text` | Não | — |
| `titulo` | `text` | Não | — |
| `nome_ficheiro` | `text` | Não | — |
| `tipo` | `text` | Não | — |
| `tamanho_bytes` | `integer` | Não | — |
| `chave_localizador` | `text` | Sim | — |
| `url` | `text` | Não | — |
| `tipo_mime` | `text` | Não | — |
| `dados` | `bytea` | Não | — |
| `metadados` | `jsonb` | Sim | `'{}'::jsonb` |

- `curso_documentos_chave_localizador_check` · `CHECK (chave_localizador = ANY (ARRAY['url'::text, 'data'::text]))`
- `curso_documentos_id_curso_fkey` · `FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE`
- `curso_documentos_localizador_valido` · `CHECK (url IS NOT NULL AND btrim(url) <> ''::text AND dados IS NULL AND tipo_mime IS NULL OR url IS NULL AND dados IS NOT NULL AND tipo_mime IS NOT NULL AND octet_length(dados) = tamanho_bytes)`
- `curso_documentos_metadados_check` · `CHECK (jsonb_typeof(metadados) = 'object'::text)`
- `curso_documentos_ordem_check` · `CHECK (ordem > 0)`
- `curso_documentos_pkey` · `PRIMARY KEY (id_curso, ordem)`
- `curso_documentos_tamanho_bytes_check` · `CHECK (tamanho_bytes >= 0)`

## curso_textos

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_curso` | `text` | Sim | — |
| `tipo` | `text` | Sim | — |
| `ordem` | `integer` | Sim | — |
| `texto` | `text` | Sim | — |

- `curso_textos_id_curso_fkey` · `FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE`
- `curso_textos_ordem_check` · `CHECK (ordem > 0)`
- `curso_textos_pkey` · `PRIMARY KEY (id_curso, tipo, ordem)`
- `curso_textos_tipo_check` · `CHECK (tipo = ANY (ARRAY['objetivo'::text, 'requisito'::text]))`

## cursos

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `titulo` | `text` | Sim | — |
| `slug` | `text` | Sim | — |
| `descricao` | `text` | Sim | — |
| `categoria` | `text` | Sim | — |
| `dificuldade` | `text` | Sim | `'Intermédio'::text` |
| `url_miniatura` | `text` | Não | — |
| `posicao_miniatura` | `text` | Não | `'50% 50%'::text` |
| `url_banner` | `text` | Não | — |
| `posicao_banner` | `text` | Não | `'50% 50%'::text` |
| `preco` | `numeric(12,2)` | Sim | `0.0` |
| `e_publicado` | `boolean` | Sim | `true` |
| `estado_aprovacao` | `text` | Sim | `'APPROVED'::text` |
| `notas_admin` | `text` | Não | — |
| `submetido_para_revisao_em` | `timestamp with time zone` | Não | — |
| `revisto_em` | `timestamp with time zone` | Não | — |
| `duracao_horas` | `numeric` | Sim | `10.0` |
| `idioma` | `text` | Sim | `'Português'::text` |
| `id_criador` | `text` | Sim | — |
| `id_espaco` | `text` | Não | — |
| `modo_chamada_padrao` | `text` | Não | `'open'::text` |
| `permitir_partilha_ecra_aluno` | `boolean` | Não | `true` |
| `permitir_camara_aluno` | `boolean` | Não | `true` |
| `criado_em` | `timestamp with time zone` | Sim | — |
| `atualizado_em` | `timestamp with time zone` | Sim | — |
| `preco_referencia` | `numeric(12,2)` | Não | — |
| `modo_progressao` | `text` | Sim | `'instant'::text` |

- `cursos_categoria_fk` · `FOREIGN KEY (categoria) REFERENCES categorias(slug)`
- `cursos_duracao_valida` · `CHECK (duracao_horas >= 0::numeric AND duracao_horas <= 10000::numeric)`
- `cursos_espaco_fk` · `FOREIGN KEY (id_espaco) REFERENCES espacos(id) ON DELETE SET NULL`
- `cursos_estado_valido` · `CHECK (estado_aprovacao = ANY (ARRAY['DRAFT'::text, 'PENDING'::text, 'APPROVED'::text, 'REJECTED'::text]))`
- `cursos_id_criador_fkey` · `FOREIGN KEY (id_criador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `cursos_modo_progressao_check` · `CHECK (modo_progressao = ANY (ARRAY['instant'::text, 'modules'::text, 'sequential'::text]))`
- `cursos_pkey` · `PRIMARY KEY (id)`
- `cursos_preco_referencia_valido` · `CHECK (preco_referencia IS NULL OR preco_referencia > preco)`
- `cursos_preco_valido` · `CHECK (preco >= 0::numeric AND preco <= 9999999999.99)`
- `cursos_slug_key` · `UNIQUE (slug)`
- `cursos_espaco_idx` · `CREATE INDEX cursos_espaco_idx ON public.cursos USING btree (id_espaco) WHERE (id_espaco IS NOT NULL)`
- `idx_cursos_aprovacao` · `CREATE INDEX idx_cursos_aprovacao ON public.cursos USING btree (estado_aprovacao)`
- `idx_cursos_categoria` · `CREATE INDEX idx_cursos_categoria ON public.cursos USING btree (categoria)`
- `idx_cursos_criador` · `CREATE INDEX idx_cursos_criador ON public.cursos USING btree (id_criador)`

## espacos

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `nome` | `text` | Sim | — |
| `slug` | `text` | Sim | — |
| `descricao` | `text` | Não | — |
| `url_icone` | `text` | Não | — |
| `url_banner` | `text` | Não | — |
| `e_privado` | `boolean` | Sim | `false` |
| `categoria` | `text` | Sim | — |
| `id_proprietario` | `text` | Sim | — |
| `criado_em` | `timestamp with time zone` | Sim | — |

- `espacos_categoria_fk` · `FOREIGN KEY (categoria) REFERENCES categorias(slug)`
- `espacos_id_proprietario_fkey` · `FOREIGN KEY (id_proprietario) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `espacos_pkey` · `PRIMARY KEY (id)`
- `espacos_slug_key` · `UNIQUE (slug)`

## inscricao_progresso_importado

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_inscricao` | `text` | Sim | — |
| `percentagem` | `numeric` | Sim | — |

- `inscricao_progresso_importado_id_inscricao_fkey` · `FOREIGN KEY (id_inscricao) REFERENCES inscricoes(id) ON DELETE CASCADE`
- `inscricao_progresso_importado_percentagem_check` · `CHECK (percentagem >= 0::numeric AND percentagem <= 100::numeric)`
- `inscricao_progresso_importado_pkey` · `PRIMARY KEY (id_inscricao)`

## inscricoes

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `id_curso` | `text` | Sim | — |
| `inscrito_em` | `timestamp with time zone` | Sim | — |
| `concluido_em` | `timestamp with time zone` | Não | — |
| `id_ultima_aula` | `text` | Não | — |
| `esta_oculto` | `boolean` | Sim | `false` |

- `inscricoes_id_curso_fkey` · `FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE`
- `inscricoes_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `inscricoes_id_utilizador_id_curso_key` · `UNIQUE (id_utilizador, id_curso)`
- `inscricoes_pkey` · `PRIMARY KEY (id)`
- `inscricoes_ultima_aula_fk` · `FOREIGN KEY (id_ultima_aula) REFERENCES aulas(id) ON DELETE SET NULL`
- `idx_inscricoes_curso` · `CREATE INDEX idx_inscricoes_curso ON public.inscricoes USING btree (id_curso)`
- `idx_inscricoes_utilizador` · `CREATE INDEX idx_inscricoes_utilizador ON public.inscricoes USING btree (id_utilizador)`

## membros_espacos

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `id_espaco` | `text` | Sim | — |
| `papel` | `text` | Sim | `'MEMBER'::text` |
| `aderiu_em` | `timestamp with time zone` | Sim | — |

- `membros_espacos_id_espaco_fkey` · `FOREIGN KEY (id_espaco) REFERENCES espacos(id) ON DELETE CASCADE`
- `membros_espacos_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `membros_espacos_id_utilizador_id_espaco_key` · `UNIQUE (id_utilizador, id_espaco)`
- `membros_espacos_pkey` · `PRIMARY KEY (id)`
- `membros_espacos_curso_idx` · `CREATE INDEX membros_espacos_curso_idx ON public.membros_espacos USING btree (id_espaco, id_utilizador)`

## mensagem_anexos

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_mensagem` | `text` | Sim | — |
| `ordem` | `integer` | Sim | — |
| `anexo` | `jsonb` | Sim | — |

- `mensagem_anexos_id_mensagem_fkey` · `FOREIGN KEY (id_mensagem) REFERENCES mensagens(id) ON DELETE CASCADE`
- `mensagem_anexos_ordem_check` · `CHECK (ordem > 0)`
- `mensagem_anexos_pkey` · `PRIMARY KEY (id_mensagem, ordem)`

## mensagens

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_canal` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `conteudo` | `text` | Sim | — |
| `id_pai` | `text` | Não | — |
| `esta_afixado` | `boolean` | Sim | `false` |
| `criado_em` | `timestamp with time zone` | Sim | — |
| `atualizado_em` | `timestamp with time zone` | Sim | — |

- `mensagens_canal_id_uq` · `UNIQUE (id_canal, id)`
- `mensagens_id_canal_fkey` · `FOREIGN KEY (id_canal) REFERENCES canais(id) ON DELETE CASCADE`
- `mensagens_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `mensagens_pai_distinto` · `CHECK (id_pai IS DISTINCT FROM id)`
- `mensagens_pai_no_canal_fk` · `FOREIGN KEY (id_canal, id_pai) REFERENCES mensagens(id_canal, id) ON DELETE SET NULL (id_pai)`
- `mensagens_pkey` · `PRIMARY KEY (id)`
- `idx_mensagens_canal` · `CREATE INDEX idx_mensagens_canal ON public.mensagens USING btree (id_canal)`
- `mensagens_canal_data_idx` · `CREATE INDEX mensagens_canal_data_idx ON public.mensagens USING btree (id_canal, criado_em, id)`

## mensagens_diretas

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_remetente` | `text` | Sim | — |
| `id_destinatario` | `text` | Sim | — |
| `conteudo` | `text` | Sim | — |
| `esta_lida` | `boolean` | Sim | `false` |
| `criado_em` | `timestamp with time zone` | Sim | — |

- `mensagens_diretas_id_destinatario_fkey` · `FOREIGN KEY (id_destinatario) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `mensagens_diretas_id_remetente_fkey` · `FOREIGN KEY (id_remetente) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `mensagens_diretas_pkey` · `PRIMARY KEY (id)`
- `mensagens_diretas_conversa_idx` · `CREATE INDEX mensagens_diretas_conversa_idx ON public.mensagens_diretas USING btree (id_remetente, id_destinatario, criado_em, id)`

## modulos_curso

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_curso` | `text` | Sim | — |
| `titulo` | `text` | Sim | — |
| `descricao` | `text` | Não | — |
| `indice_ordem` | `integer` | Sim | `0` |
| `modo_desbloqueio` | `text` | Sim | `'instant'::text` |

- `modulos_curso_id_curso_fkey` · `FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE`
- `modulos_curso_pkey` · `PRIMARY KEY (id)`
- `modulos_desbloqueio_valido` · `CHECK (modo_desbloqueio = ANY (ARRAY['instant'::text, 'sequential'::text]))`
- `modulos_ordem_valida` · `CHECK (indice_ordem >= 0)`
- `idx_modulos_curso` · `CREATE INDEX idx_modulos_curso ON public.modulos_curso USING btree (id_curso)`

## nexo_migrations

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `name` | `text` | Sim | — |
| `checksum` | `text` | Sim | — |
| `applied_at` | `timestamp with time zone` | Sim | `now()` |

- `nexo_migrations_pkey` · `PRIMARY KEY (name)`

## notas

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `id_aula` | `text` | Sim | — |
| `conteudo` | `text` | Sim | — |
| `criado_em` | `timestamp with time zone` | Sim | — |
| `atualizado_em` | `timestamp with time zone` | Sim | — |

- `notas_id_aula_fkey` · `FOREIGN KEY (id_aula) REFERENCES aulas(id) ON DELETE CASCADE`
- `notas_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `notas_pkey` · `PRIMARY KEY (id)`
- `notas_utilizador_aula_uq` · `UNIQUE (id_utilizador, id_aula)`

## notificacoes

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `tipo` | `text` | Sim | — |
| `titulo` | `text` | Sim | — |
| `conteudo` | `text` | Sim | — |
| `ligacao` | `text` | Não | — |
| `esta_lida` | `boolean` | Sim | `false` |
| `criado_em` | `timestamp with time zone` | Sim | — |

- `notificacoes_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `notificacoes_pkey` · `PRIMARY KEY (id)`
- `idx_notificacoes_utilizador` · `CREATE INDEX idx_notificacoes_utilizador ON public.notificacoes USING btree (id_utilizador)`

## perfil_ligacoes

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_utilizador` | `text` | Sim | — |
| `rede` | `text` | Sim | — |
| `url` | `text` | Sim | — |

- `perfil_ligacoes_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `perfil_ligacoes_pkey` · `PRIMARY KEY (id_utilizador, rede)`
- `perfil_ligacoes_rede_check` · `CHECK (rede = ANY (ARRAY['website'::text, 'github'::text, 'linkedin'::text, 'instagram'::text, 'twitter'::text, 'youtube'::text, 'tiktok'::text, 'twitch'::text, 'discord'::text, 'facebook'::text]))`
- `perfil_ligacoes_url_check` · `CHECK (char_length(btrim(url)) > 0)`

## perfis

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `titulo_perfil` | `text` | Não | — |
| `url_banner` | `text` | Não | — |
| `e_publico` | `boolean` | Sim | `true` |
| `mostrar_biografia` | `boolean` | Sim | `true` |
| `mostrar_localizacao` | `boolean` | Sim | `true` |
| `mostrar_redes_sociais` | `boolean` | Sim | `true` |
| `mostrar_cursos` | `boolean` | Sim | `true` |
| `preferencia_tema` | `text` | Sim | `'light'::text` |

- `perfis_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `perfis_id_utilizador_key` · `UNIQUE (id_utilizador)`
- `perfis_pkey` · `PRIMARY KEY (id)`

## pergunta_opcoes

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_questionario` | `text` | Sim | — |
| `chave_pergunta` | `text` | Sim | — |
| `chave` | `text` | Sim | — |
| `ordem` | `integer` | Sim | — |
| `texto` | `text` | Sim | — |
| `correta` | `boolean` | Sim | `false` |

- `pergunta_opcoes_id_questionario_chave_pergunta_fkey` · `FOREIGN KEY (id_questionario, chave_pergunta) REFERENCES perguntas_quiz(id_questionario, chave) ON DELETE CASCADE`
- `pergunta_opcoes_id_questionario_chave_pergunta_ordem_key` · `UNIQUE (id_questionario, chave_pergunta, ordem)`
- `pergunta_opcoes_ordem_check` · `CHECK (ordem > 0)`
- `pergunta_opcoes_pkey` · `PRIMARY KEY (id_questionario, chave_pergunta, chave)`

## pergunta_palavras_chave

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_questionario` | `text` | Sim | — |
| `chave_pergunta` | `text` | Sim | — |
| `ordem` | `integer` | Sim | — |
| `palavra` | `text` | Sim | — |

- `pergunta_palavras_chave_id_questionario_chave_pergunta_fkey` · `FOREIGN KEY (id_questionario, chave_pergunta) REFERENCES perguntas_quiz(id_questionario, chave) ON DELETE CASCADE`
- `pergunta_palavras_chave_ordem_check` · `CHECK (ordem > 0)`
- `pergunta_palavras_chave_pkey` · `PRIMARY KEY (id_questionario, chave_pergunta, ordem)`

## perguntas_quiz

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_questionario` | `text` | Sim | — |
| `chave` | `text` | Sim | — |
| `ordem` | `integer` | Sim | — |
| `tipo` | `text` | Sim | — |
| `pergunta` | `text` | Sim | — |
| `pontos` | `smallint` | Sim | — |
| `explicacao` | `text` | Não | — |
| `resposta_esperada` | `text` | Não | — |
| `modo_correcao` | `text` | Não | — |
| `minimo_palavras` | `integer` | Não | — |

- `perguntas_quiz_id_questionario_fkey` · `FOREIGN KEY (id_questionario) REFERENCES questionarios(id) ON DELETE CASCADE`
- `perguntas_quiz_id_questionario_ordem_key` · `UNIQUE (id_questionario, ordem)`
- `perguntas_quiz_minimo_palavras_check` · `CHECK (minimo_palavras >= 0)`
- `perguntas_quiz_modo_correcao_check` · `CHECK (modo_correcao = ANY (ARRAY['auto'::text, 'teacher'::text]))`
- `perguntas_quiz_ordem_check` · `CHECK (ordem > 0)`
- `perguntas_quiz_pkey` · `PRIMARY KEY (id_questionario, chave)`
- `perguntas_quiz_pontos_check` · `CHECK (pontos >= 1 AND pontos <= 100)`
- `perguntas_quiz_tipo_check` · `CHECK (tipo = ANY (ARRAY['single'::text, 'multiple'::text, 'open-ended'::text, 'true-false'::text]))`

## progresso_aulas

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_inscricao` | `text` | Sim | — |
| `id_aula` | `text` | Sim | — |
| `concluido` | `boolean` | Sim | `false` |
| `concluido_em` | `timestamp with time zone` | Não | — |

- `progresso_aulas_id_aula_fkey` · `FOREIGN KEY (id_aula) REFERENCES aulas(id) ON DELETE CASCADE`
- `progresso_aulas_id_inscricao_fkey` · `FOREIGN KEY (id_inscricao) REFERENCES inscricoes(id) ON DELETE CASCADE`
- `progresso_aulas_id_inscricao_id_aula_key` · `UNIQUE (id_inscricao, id_aula)`
- `progresso_aulas_pkey` · `PRIMARY KEY (id)`

## questionarios

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_aula` | `text` | Sim | — |
| `titulo` | `text` | Sim | — |
| `descricao` | `text` | Não | — |
| `pontuacao_aprovacao` | `smallint` | Sim | `70` |

- `questionarios_id_aula_fkey` · `FOREIGN KEY (id_aula) REFERENCES aulas(id) ON DELETE CASCADE`
- `questionarios_id_aula_key` · `UNIQUE (id_aula)`
- `questionarios_pkey` · `PRIMARY KEY (id)`
- `questionarios_pontuacao_valida` · `CHECK (pontuacao_aprovacao >= 0 AND pontuacao_aprovacao <= 100)`

## resolucoes_mensagens

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_mensagem` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `resolvido_em` | `timestamp with time zone` | Sim | — |

- `resolucoes_mensagens_id_mensagem_fkey` · `FOREIGN KEY (id_mensagem) REFERENCES mensagens(id) ON DELETE CASCADE`
- `resolucoes_mensagens_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id)`
- `resolucoes_mensagens_pkey` · `PRIMARY KEY (id_mensagem)`

## resposta_opcoes

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_submissao` | `text` | Sim | — |
| `chave_pergunta` | `text` | Sim | — |
| `ordem` | `integer` | Sim | — |
| `chave_opcao` | `text` | Sim | — |

- `resposta_opcoes_id_submissao_chave_pergunta_fkey` · `FOREIGN KEY (id_submissao, chave_pergunta) REFERENCES respostas_questionario(id_submissao, chave_pergunta) ON DELETE CASCADE`
- `resposta_opcoes_ordem_check` · `CHECK (ordem > 0)`
- `resposta_opcoes_pkey` · `PRIMARY KEY (id_submissao, chave_pergunta, ordem)`

## respostas_questionario

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id_submissao` | `text` | Sim | — |
| `chave_pergunta` | `text` | Sim | — |
| `texto` | `text` | Não | — |
| `multipla` | `boolean` | Sim | `false` |
| `conteudo_legado` | `jsonb` | Não | — |

- `respostas_questionario_id_submissao_fkey` · `FOREIGN KEY (id_submissao) REFERENCES submissoes_questionario(id) ON DELETE CASCADE`
- `respostas_questionario_pkey` · `PRIMARY KEY (id_submissao, chave_pergunta)`
- `respostas_representacao_valida` · `CHECK ((num_nonnulls(texto, conteudo_legado) + multipla::integer) = 1)`

## seguidores

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_seguidor` | `text` | Sim | — |
| `id_a_seguir` | `text` | Sim | — |
| `criado_em` | `timestamp with time zone` | Sim | — |

- `seguidores_id_a_seguir_fkey` · `FOREIGN KEY (id_a_seguir) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `seguidores_id_seguidor_fkey` · `FOREIGN KEY (id_seguidor) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `seguidores_id_seguidor_id_a_seguir_key` · `UNIQUE (id_seguidor, id_a_seguir)`
- `seguidores_pkey` · `PRIMARY KEY (id)`
- `seguidores_utilizadores_distintos` · `CHECK (id_seguidor <> id_a_seguir)`
- `seguidores_destino_idx` · `CREATE INDEX seguidores_destino_idx ON public.seguidores USING btree (id_a_seguir, id_seguidor)`

## simulacoes_pagamento

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `id_curso` | `text` | Sim | — |
| `montante_centimos` | `integer` | Sim | — |
| `moeda` | `character varying(3)` | Sim | `'EUR'::text` |
| `metodo` | `text` | Sim | — |
| `estado` | `text` | Sim | — |
| `criado_em` | `timestamp with time zone` | Sim | — |

- `simulacoes_pagamento_estado_check` · `CHECK (estado = ANY (ARRAY['approved'::text, 'declined'::text]))`
- `simulacoes_pagamento_id_curso_fkey` · `FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE`
- `simulacoes_pagamento_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `simulacoes_pagamento_metodo_check` · `CHECK (metodo = ANY (ARRAY['card'::text, 'mbway'::text, 'multibanco'::text]))`
- `simulacoes_pagamento_moeda_valida` · `CHECK (moeda::text ~ '^[A-Z]{3}$'::text)`
- `simulacoes_pagamento_montante_centimos_check` · `CHECK (montante_centimos > 0)`
- `simulacoes_pagamento_pkey` · `PRIMARY KEY (id)`
- `idx_simulacoes_aprovadas_utilizador_curso` · `CREATE UNIQUE INDEX idx_simulacoes_aprovadas_utilizador_curso ON public.simulacoes_pagamento USING btree (id_utilizador, id_curso) WHERE (estado = 'approved'::text)`
- `idx_simulacoes_utilizador` · `CREATE INDEX idx_simulacoes_utilizador ON public.simulacoes_pagamento USING btree (id_utilizador, criado_em)`

## submissoes_projeto

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `id_aula` | `text` | Sim | — |
| `url` | `text` | Sim | — |
| `estado` | `text` | Sim | `'SUBMITTED'::text` |
| `parecer` | `text` | Sim | `''::text` |
| `criado_em` | `timestamp with time zone` | Sim | — |
| `revisto_por` | `text` | Não | — |
| `revisto_em` | `timestamp with time zone` | Não | — |

- `submissoes_projeto_estado_valido` · `CHECK (estado = ANY (ARRAY['SUBMITTED'::text, 'APPROVED'::text, 'CHANGES_REQUESTED'::text]))`
- `submissoes_projeto_id_aula_fkey` · `FOREIGN KEY (id_aula) REFERENCES aulas(id) ON DELETE CASCADE`
- `submissoes_projeto_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `submissoes_projeto_pkey` · `PRIMARY KEY (id)`
- `submissoes_projeto_revisto_por_fkey` · `FOREIGN KEY (revisto_por) REFERENCES utilizadores(id)`
- `idx_projetos_aluno_aula` · `CREATE INDEX idx_projetos_aluno_aula ON public.submissoes_projeto USING btree (id_utilizador, id_aula, criado_em)`

## submissoes_questionario

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `id_utilizador` | `text` | Sim | — |
| `id_aula` | `text` | Sim | — |
| `resultado` | `jsonb` | Sim | — |
| `nota` | `smallint` | Sim | — |
| `aprovado` | `boolean` | Sim | `false` |
| `criado_em` | `timestamp with time zone` | Sim | — |
| `revisto_por` | `text` | Não | — |
| `revisto_em` | `timestamp with time zone` | Não | — |
| `numero_pendente` | `smallint` | Sim | `0` |

- `submissoes_aprovacao_final` · `CHECK (NOT aprovado OR numero_pendente = 0)`
- `submissoes_questionario_id_aula_fkey` · `FOREIGN KEY (id_aula) REFERENCES aulas(id) ON DELETE CASCADE`
- `submissoes_questionario_id_utilizador_fkey` · `FOREIGN KEY (id_utilizador) REFERENCES utilizadores(id) ON DELETE CASCADE`
- `submissoes_questionario_nota_valida` · `CHECK (nota >= 0 AND nota <= 100)`
- `submissoes_questionario_numero_pendente_check` · `CHECK (numero_pendente >= 0)`
- `submissoes_questionario_pkey` · `PRIMARY KEY (id)`
- `submissoes_questionario_revisto_por_fkey` · `FOREIGN KEY (revisto_por) REFERENCES utilizadores(id)`
- `submissoes_resultado_objeto` · `CHECK (jsonb_typeof(resultado) = 'object'::text)`
- `idx_submissoes_aluno_aula` · `CREATE INDEX idx_submissoes_aluno_aula ON public.submissoes_questionario USING btree (id_utilizador, id_aula, criado_em)`
- `submissoes_questionario_pendentes_idx` · `CREATE INDEX submissoes_questionario_pendentes_idx ON public.submissoes_questionario USING btree (criado_em, id) WHERE (numero_pendente > 0)`

## utilizadores

| Coluna | Tipo | Obrigatória | Predefinição |
| --- | --- | --- | --- |
| `id` | `text` | Sim | — |
| `email` | `text` | Sim | — |
| `nome_utilizador` | `text` | Sim | — |
| `hash_palavra_passe` | `text` | Sim | — |
| `nome` | `text` | Sim | — |
| `papel` | `text` | Sim | `'STUDENT'::text` |
| `url_avatar` | `text` | Não | — |
| `biografia` | `text` | Não | — |
| `localizacao` | `text` | Não | — |
| `esta_suspenso` | `boolean` | Sim | `false` |
| `criado_em` | `timestamp with time zone` | Sim | — |
| `atualizado_em` | `timestamp with time zone` | Sim | — |
| `versao_sessao` | `integer` | Sim | `0` |
| `admin_formador` | `boolean` | Sim | `true` |

- `utilizadores_email_key` · `UNIQUE (email)`
- `utilizadores_nome_utilizador_key` · `UNIQUE (nome_utilizador)`
- `utilizadores_papel_valido` · `CHECK (papel = ANY (ARRAY['STUDENT'::text, 'CREATOR'::text, 'ADMIN'::text]))`
- `utilizadores_pkey` · `PRIMARY KEY (id)`
- `idx_utilizadores_email` · `CREATE INDEX idx_utilizadores_email ON public.utilizadores USING btree (email)`
- `idx_utilizadores_nome_utilizador` · `CREATE INDEX idx_utilizadores_nome_utilizador ON public.utilizadores USING btree (nome_utilizador)`
- `utilizadores_email_normalizado_uq` · `CREATE UNIQUE INDEX utilizadores_email_normalizado_uq ON public.utilizadores USING btree (lower(email))`
- `utilizadores_username_normalizado_uq` · `CREATE UNIQUE INDEX utilizadores_username_normalizado_uq ON public.utilizadores USING btree (lower(nome_utilizador))`
