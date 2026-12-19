import { API_BASE } from './config.js';

const TOKEN_KEY = 'lezzetai.session';
const USER_KEY = 'lezzetai.user';
export function session() {
  try { return { token: sessionStorage.getItem(TOKEN_KEY), user: JSON.parse(sessionStorage.getItem(USER_KEY) || 'null') }; }
  catch { return { token: null, user: null }; }
}
export function saveSession(data) {
  sessionStorage.setItem(TOKEN_KEY, data.token);
  sessionStorage.setItem(USER_KEY, JSON.stringify(data.user));
  window.dispatchEvent(new Event('sessionchange'));
}
export function clearSession() {
  sessionStorage.removeItem(TOKEN_KEY);
  sessionStorage.removeItem(USER_KEY);
  window.dispatchEvent(new Event('sessionchange'));
}
export class ApiError extends Error {
  constructor(message, status, details) { super(message); this.status = status; this.details = details || {}; }
}
export async function api(path, { method = 'GET', body, query } = {}) {
  // Göreli API_BASE ('/api') için sayfanın adresi temel alınır; tam adreslerde temel yok sayılır
  const url = new URL(API_BASE.replace(/\/$/, '') + path, window.location.origin);
  Object.entries(query || {}).forEach(([key, value]) => {
    if (value !== '' && value !== null && value !== undefined) url.searchParams.set(key, value);
  });
  const headers = { Accept: 'application/json' };
  const { token } = session();
  if (token) headers.Authorization = 'Bearer ' + token;
  if (body !== undefined) headers['Content-Type'] = 'application/json';
  let response;
  try { response = await fetch(url, { method, headers, body: body === undefined ? undefined : JSON.stringify(body) }); }
  catch { throw new ApiError('Sunucuya ulaşılamadı. API’nin çalıştığını kontrol edip tekrar deneyin.', 0); }
  let payload;
  try { payload = await response.json(); }
  catch { throw new ApiError('Sunucudan beklenen yanıt alınamadı.', response.status); }
  if (!response.ok || payload.success === false) {
    if (response.status === 401 && token && path !== '/auth/login' && path !== '/auth/register') clearSession();
    throw new ApiError(payload.error?.message || payload.message || 'İşlem tamamlanamadı.', response.status, payload.error?.details);
  }
  return payload;
}

