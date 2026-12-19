require('dotenv').config({ quiet: true });

const required = ['DB_HOST', 'DB_USER', 'DB_NAME', 'JWT_SECRET'];
const missing = required.filter((key) => !process.env[key]);
if (missing.length) {
  throw new Error(`Eksik ortam değişkenleri: ${missing.join(', ')} (.env.example dosyasına bakın)`);
}

// .env.example dosyalarındaki örnek anahtarlar herkese açıktır: onlarla imzalanan token'ı herkes üretebilir
if (/^buraya/i.test(process.env.JWT_SECRET)) {
  throw new Error("JWT_SECRET hâlâ .env.example'daki örnek değer. Rastgele bir değer üretin: "
    + "node -e \"console.log(require('crypto').randomBytes(48).toString('hex'))\"");
}
if (process.env.NODE_ENV === 'production' && process.env.JWT_SECRET.length < 32) {
  throw new Error('Canlı ortamda JWT_SECRET en az 32 karakter olmalıdır');
}

// Yalnızca backend gerçekten bir ters proxy (Nginx vb.) arkasındaysa açılmalı; aksi halde istemci
// X-Forwarded-For başlığını kendisi yazıp IP'sini değiştirerek giriş deneme sınırını aşabilir.
function parseTrustProxy(value) {
  if (value === undefined || value === '' || value === 'false') return false;
  if (value === 'true') return true; // Express'e metin olarak 'true' giderse IP adresi sanıp hata verir
  if (/^\d+$/.test(value)) return Number(value);
  return value; // ör. 'loopback' veya alt ağ listesi
}

module.exports = {
  nodeEnv: process.env.NODE_ENV || 'development',
  port: Number(process.env.PORT) || 3000,
  db: {
    host: process.env.DB_HOST,
    port: Number(process.env.DB_PORT) || 3306,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME,
    connectionLimit: Number(process.env.DB_CONNECTION_LIMIT) || 10,
    // MySQL 8 varsayılanı caching_sha2_password için gerekli. db.js havuzu zaten kullanıyordu;
    // buraya alınınca db-setup.js ve import-team-data.js bağlantıları da aynı ayarı alır.
    allowPublicKeyRetrieval: true,
    // Bulut veritabanları (TiDB Cloud vb.) yalnızca şifreli bağlantı kabul eder; sertifika doğrulanır.
    // Yerel MariaDB ve Docker'daki MySQL için kapalı kalır.
    ...(process.env.DB_SSL === 'true' && { ssl: { minVersion: 'TLSv1.2', rejectUnauthorized: true } }),
  },
  jwt: {
    secret: process.env.JWT_SECRET,
    expiresIn: process.env.JWT_EXPIRES_IN || '1d',
  },
  corsOrigin: process.env.CORS_ORIGIN || '*',
  trustProxy: parseTrustProxy(process.env.TRUST_PROXY),
  apiRateLimit: Number(process.env.API_RATE_LIMIT) || 300,
};
