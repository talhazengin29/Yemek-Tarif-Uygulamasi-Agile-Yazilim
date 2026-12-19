import { state, button, notice, link, h } from './ui-components.js';
export function errorState(error, retry) {
  const actions = h('div', { class: 'actions' },
    error.status === 401 && link('login', 'Giriş yap', 'btn primary'),
    retry && button('Tekrar dene', retry, 'btn secondary'));
  return state('Bir sorun oluştu', error.message || 'İşlem tamamlanamadı.', 'close', actions);
}
export function report(error) { notice(error.message || 'İşlem tamamlanamadı.', 'error'); }

