import { icon } from './icons.js';
import { href } from './navigation.js';

export function h(tag, attrs = {}, ...children) {
  const el = document.createElement(tag);
  Object.entries(attrs).forEach(([key, value]) => {
    if (value === undefined || value === null || value === false) return;
    if (key.startsWith('on') && typeof value === 'function') el.addEventListener(key.slice(2).toLowerCase(), value);
    else if (key === 'class') el.className = value;
    // style özniteliği yerine CSSOM: sıkı Content-Security-Policy (style-src 'self') altında da çalışır
    else if (key === 'style') el.style.cssText = value;
    else if (key === 'value') el.value = value;
    else if (key === 'checked') el.checked = value;
    else if (key === 'disabled') el.disabled = value;
    else el.setAttribute(key, value === true ? '' : String(value));
  });
  children.flat(Infinity).forEach(child => {
    if (child !== null && child !== undefined && child !== false) el.append(child instanceof Node ? child : document.createTextNode(String(child)));
  });
  return el;
}
export function link(page, label, cls = 'btn', params = {}, glyph) {
  return h('a', { href: href(page, params), class: cls }, glyph && icon(glyph), label);
}
export function button(label, onClick, cls = 'btn', glyph) {
  return h('button', { type: 'button', class: cls, onclick: onClick }, glyph && icon(glyph), label);
}
export function field(label, name, opts = {}) {
  const { type = 'text', hint, choices, value = '', ...rest } = opts;
  let control;
  if (choices) {
    control = h('select', { name, ...rest }, choices.map(([v, text]) => h('option', { value: v }, text)));
    // Listede olmayan değer verilirse (ör. varsayılan '') seçim boş kalmasın, ilk seçenek görünsün
    if (choices.some(([v]) => v === String(value))) control.value = value;
  } else if (type === 'textarea') control = h('textarea', { name, ...rest, value });
  else control = h('input', { name, type, ...rest, value });
  return h('label', { class: 'field' }, h('span', {}, label), control, hint && h('small', {}, hint), h('span', { class: 'field-error', 'data-error': name }));
}
export function heading(title, subtitle) {
  return h('div', { class: 'page-heading' }, h('h1', {}, title), subtitle && h('p', {}, subtitle));
}
export function state(title, text, glyph = 'book', action) {
  return h('div', { class: 'state' }, h('div', { class: 'state-icon' }, icon(glyph, 28)), h('h3', {}, title), h('p', {}, text), action);
}
export function loading() {
  return h('div', { class: 'loading', role: 'status' }, h('span', { class: 'spinner' }), 'Yükleniyor…');
}
export function notice(message, kind = 'success') {
  const box = document.getElementById('notifications');
  if (!box) return;
  const item = h('div', { class: 'toast ' + kind, role: kind === 'error' ? 'alert' : 'status' }, message);
  box.append(item); setTimeout(() => item.remove(), 5000);
}
export function formError(form, error) {
  form.querySelectorAll('[data-error]').forEach(el => { el.textContent = error.details?.[el.dataset.error] || ''; });
  const general = form.querySelector('.form-message');
  if (general) { general.textContent = error.message; general.className = 'form-message error'; general.setAttribute('role', 'alert'); }
  else notice(error.message, 'error');
}
export function clearErrors(form) {
  form.querySelectorAll('[data-error], .form-message').forEach(el => { el.textContent = ''; if (el.classList.contains('form-message')) el.className = 'form-message'; });
}
export function submitButton(label) { return h('button', { type: 'submit', class: 'btn primary' }, label); }
export function bindForm(form, action) {
  form.addEventListener('submit', async event => {
    event.preventDefault(); clearErrors(form);
    const submit = form.querySelector('[type=submit]');
    if (submit) submit.disabled = true;
    try { await action(Object.fromEntries(new FormData(form))); }
    catch (error) { formError(form, error); }
    finally { if (submit) submit.disabled = false; }
  });
}
export function requireLogin(root) {
  if (sessionUser()) return true;
  root.replaceChildren(state('Önce giriş yapın', 'Bu bölümü kullanmak için hesabınıza giriş yapın.', 'user', link('login', 'Giriş yap', 'btn primary')));
  return false;
}
import { session } from './api-service.js';
function sessionUser() { return Boolean(session().token); }
export function splitList(value) { return String(value || '').split(/[,;\n]/).map(s => s.trim()).filter(Boolean); }
export function fmt(n) { return Number(n || 0).toLocaleString('tr-TR', { maximumFractionDigits: 1 }); }

