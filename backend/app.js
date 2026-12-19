const express = require('express');
const helmet = require('helmet');
const cors = require('cors');
const { rateLimit } = require('express-rate-limit');
const { sendError } = require('./src/utils/response');
const config = require('./src/config/env');
const { pool, checkConnection } = require('./src/config/db');
const routes = require('./src/routes');
const requestLogger = require('./src/middlewares/requestLogger');
const { notFoundHandler, errorHandler } = require('./src/middlewares/errorHandler');
const logger = require('./src/utils/logger');

const app = express();

app.disable('x-powered-by');
app.set('trust proxy', config.trustProxy);
app.use(helmet());
app.use(cors({ origin: config.corsOrigin === '*' ? '*' : config.corsOrigin.split(',').map((s) => s.trim()) }));
app.use(express.json({ limit: '100kb' }));
app.use(requestLogger);

// Tüm API için genel sınır (öneri gibi ağır sorguların tek IP'den yağdırılmasına karşı).
// Giriş/kayıt uçlarında ayrıca daha sıkı authLimiter vardır.
const apiLimiter = rateLimit({
  windowMs: 60 * 1000,
  limit: config.apiRateLimit,
  standardHeaders: 'draft-7',
  legacyHeaders: false,
  skip: (req) => req.path === '/health',
  handler: (req, res) => sendError(res, { status: 429, code: 'TOO_MANY_REQUESTS', message: 'Çok fazla istek gönderildi, lütfen biraz sonra tekrar deneyin' }),
});

app.use('/api', apiLimiter, routes);
app.use(notFoundHandler);
app.use(errorHandler);

async function start() {
  try {
    await checkConnection();
    logger.info('MySQL bağlantısı kuruldu', { host: config.db.host, database: config.db.database });
  } catch (err) {
    logger.error('MySQL bağlantısı kurulamadı', { error: err.message });
    process.exit(1);
  }
  const server = app.listen(config.port, () => logger.info(`Backend ${config.port} portunda çalışıyor`, { env: config.nodeEnv }));

  const shutdown = (signal) => {
    logger.info('Kapatılıyor', { signal });
    server.close(() => pool.end().finally(() => process.exit(0)));
    setTimeout(() => process.exit(1), 10000).unref();
  };
  process.on('SIGTERM', shutdown);
  process.on('SIGINT', shutdown);
}

if (require.main === module) start();

module.exports = app;
