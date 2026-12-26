const http = require('http');
const { Client } = require('pg');

http.createServer(async (req, res) => {
  let db = 'tidak dikonfigurasi';
  if (process.env.DATABASE_URL) {
    const c = new Client({ connectionString: process.env.DATABASE_URL });
    try {
      await c.connect();
      const r = await c.query('select now()');
      db = 'OK ' + r.rows[0].now;
    } catch (e) {
      db = 'ERROR ' + e.message;
    } finally {
      await c.end().catch(() => {});
    }
  }
  res.end(`Halo dari Shirolabs. M6-PRODUCTION-VERSION-K. DB: ${db}\n`);
}).listen(3000);
