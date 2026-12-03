const { randomBytes } = require('node:crypto');
const { existsSync, mkdirSync, readFileSync, writeFileSync } = require('node:fs');
const { createRequire } = require('node:module');
const { createServer } = require('node:net');
const { join, resolve } = require('node:path');
const { pathToFileURL } = require('node:url');

async function obterPorta() {
  const reserva = createServer();
  return new Promise((resolver, rejeitar) => {
    reserva.once('error', rejeitar);
    reserva.listen(0, '127.0.0.1', () => {
      const { port } = reserva.address();
      reserva.close((erro) => erro ? rejeitar(erro) : resolver(port));
    });
  });
}

async function iniciar() {
  const backend = resolve(process.argv[2] || '.', 'backend');
  const importarDependencia = createRequire(join(backend, 'package.json'));
  const modulo = importarDependencia.resolve('embedded-postgres');
  const { default: Postgres } = await import(pathToFileURL(modulo).href);
  const dados = join(backend, 'data', 'evolucao');
  const base = join(dados, 'postgres');
  const ficheiroSegredo = join(dados, 'credencial');
  mkdirSync(dados, { recursive: true });

  try {
    writeFileSync(ficheiroSegredo, randomBytes(32).toString('hex'), { flag: 'wx', mode: 0o600 });
  } catch (erro) {
    if (erro.code !== 'EEXIST') throw erro;
  }
  const password = readFileSync(ficheiroSegredo, 'utf8').trim();
  if (!/^[a-f0-9]{64}$/.test(password)) throw new Error('Credencial local inválida.');
  const port = await obterPorta();
  const pg = new Postgres({
    databaseDir: base,
    user: 'nexo',
    password,
    port,
    authMethod: 'scram-sha-256',
    autoRehydrateSymlinks: true,
    initdbFlags: ['--locale=C', '--encoding=UTF8'],
    postgresFlags: ['-c', 'listen_addresses=127.0.0.1'],
  });

  if (!existsSync(join(base, 'PG_VERSION'))) await pg.initialise();
  await pg.start();

  let aParar = false;
  const parar = async () => {
    if (aParar) return;
    aParar = true;
    try {
      await pg.stop();
    } catch (erro) {
      console.error(erro.message);
      process.exitCode = 1;
    }
  };
  process.once('SIGINT', parar);
  process.once('SIGTERM', parar);
  if (process.connected) process.once('disconnect', parar);

  try {
    writeFileSync(join(dados, 'porta'), String(port));
  } catch (erro) {
    await parar();
    throw erro;
  }
  console.log(`PostgreSQL da evolução pronto em 127.0.0.1:${port}. Mantém este terminal aberto.`);
}

iniciar().catch((erro) => {
  if (erro.code === 'MODULE_NOT_FOUND') {
    console.error('Instala primeiro as dependências do backend da tua cópia com npm.cmd --prefix backend ci.');
  } else {
    console.error(erro.message);
  }
  process.exitCode = 1;
});
