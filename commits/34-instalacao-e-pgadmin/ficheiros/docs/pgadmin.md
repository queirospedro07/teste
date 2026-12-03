# PostgreSQL no pgAdmin

## Abrir a base de demonstração

1. Na raiz do projeto, executa `start.bat` e deixa a janela aberta.
2. Noutro terminal, executa `start.bat --seed` para carregar os cursos e as contas de demonstração. Podes repetir o comando.
3. Abre o pgAdmin Desktop neste computador. Em **Servers**, escolhe **Register → Server**. Em **General**, dá-lhe o nome `NEXO local`.
4. No separador **Connection**, preenche os campos abaixo e clica em **Save**.

| Campo | Valor |
| --- | --- |
| Host name/address | `127.0.0.1` |
| Port | Porta do PostgreSQL mostrada na janela do NEXO |
| Maintenance database | `postgres` |
| Username | `nexo` |
| Password | Conteúdo de `backend/data/.local-postgres-password` |

A porta da base é distinta da porta da interface e pode mudar quando reinicias o NEXO. Se precisares de a confirmar com a base em execução, usa este comando na raiz do projeto:

```powershell
(Get-Content -LiteralPath 'backend/data/local-postgres/postmaster.pid')[3]
```

Consulta a palavra-passe apenas no teu computador. A pasta `backend/data` fica fora do Git.

## Confirmar os dados

Abre **Databases → postgres → Query Tool** e executa:

```sql
SELECT current_database(), current_user;

SELECT
  (SELECT count(*) FROM cursos) AS cursos,
  (SELECT count(*) FROM modulos_curso) AS modulos,
  (SELECT count(*) FROM aulas) AS aulas;
```

Num arranque com uma base nova e a seed aplicada, o resultado é 5 cursos, 30 módulos e 80 aulas. Para veres as tabelas, expande **Schemas → public → Tables**.

[Documentação oficial do pgAdmin](https://www.pgadmin.org/docs/pgadmin4/latest/server_dialog.html)
