// API adresi ortama göre seçilir:
//  - Geliştirme (Live Server :5500, python -m http.server :5173): ayrı çalışan backend -> <aynı makine>:3000/api
//  - Canlı / Docker: sitenin kendi adresi üzerinden /api (Nginx isteği backend'e iletir, CORS gerekmez)
// Frontend ve API farklı alan adlarında yayınlanacaksa PRODUCTION_API_BASE'i tam adresle değiştirin
// (ör. 'https://api.alanadiniz.com/api') ve backend'de CORS_ORIGIN'e sitenin adresini ekleyin.
const PRODUCTION_API_BASE = '/api';
const DEV_PORTS = new Set(['5500', '5173']);

export const API_BASE = DEV_PORTS.has(window.location.port)
  ? `http://${window.location.hostname}:3000/api`
  : PRODUCTION_API_BASE;
