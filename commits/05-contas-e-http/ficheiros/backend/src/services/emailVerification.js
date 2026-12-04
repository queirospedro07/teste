const { createHmac, randomInt, randomUUID, timingSafeEqual } = require('node:crypto');
const { consultarUm, executar, transacao } = require('../database/connection.js');
const { obterSegredoSessao } = require('../config/sessionSecret.js');
const { enviarCodigoRegisto } = require('../config/email.js');

function resumirCodigo(id, codigo) {
  return createHmac('sha256', obterSegredoSessao())
    .update(`nexo:registo:${id}:${codigo}`)
    .digest();
}

async function pedirCodigo(email) {
  const id = randomUUID();
  const codigo = String(randomInt(100_000_000)).padStart(8, '0');
  await executar('DELETE FROM confirmacoes_email WHERE expira_em <= now()');
  const pedido = await consultarUm(
    `INSERT INTO confirmacoes_email (email, id, codigo_resumo, enviado_em, expira_em)
     VALUES ($1, $2, $3, now(), now() + interval '15 minutes')
     ON CONFLICT (email) DO UPDATE SET
       id = excluded.id, codigo_resumo = excluded.codigo_resumo,
       enviado_em = excluded.enviado_em, expira_em = excluded.expira_em, tentativas = 0
     WHERE confirmacoes_email.enviado_em <= now() - interval '1 minute'
     RETURNING id`,
    [email, id, resumirCodigo(id, codigo)],
  );
  if (!pedido) return null;

  try {
    await enviarCodigoRegisto(email, codigo);
  } catch (erro) {
    await executar('DELETE FROM confirmacoes_email WHERE id = $1', [id]);
    throw erro;
  }
  return id;
}

async function confirmarCodigo(email, id, codigo, criarConta) {
  return transacao(async () => {
    const pedido = await consultarUm(
      `SELECT codigo_resumo FROM confirmacoes_email
       WHERE email = $1 AND id = $2 AND expira_em > now() AND tentativas < 5
       FOR UPDATE`,
      [email, id],
    );
    if (!pedido) return null;
    if (!timingSafeEqual(pedido.codigo_resumo, resumirCodigo(id, codigo))) {
      await executar('UPDATE confirmacoes_email SET tentativas = tentativas + 1 WHERE id = $1', [id]);
      return null;
    }

    const conta = await criarConta();
    await executar('DELETE FROM confirmacoes_email WHERE id = $1', [id]);
    return conta;
  });
}

module.exports = { pedirCodigo, confirmarCodigo };
