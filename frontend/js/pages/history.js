import { api } from '../api-service.js';
import { h, field, heading, loading, requireLogin, bindForm, submitButton, button } from '../ui-components.js';
import { mealList } from '../meal-list.js';
import { localDate } from './tracker.js';
import { errorState } from '../error-handler.js';
export function render(root) {
  if (!requireLogin(root)) return;
  const today = localDate();
  const start = new Date(); start.setDate(start.getDate()-29);
  const from = start.getFullYear() + '-' + String(start.getMonth()+1).padStart(2,'0') + '-' + String(start.getDate()).padStart(2,'0');
  const form = h('form', { class: 'panel toolbar' },
    field('Başlangıç','from',{ type: 'date', value: from, required: true }),
    field('Bitiş','to',{ type: 'date', value: today, required: true }), submitButton('Listele'),
    h('div', { class: 'form-message' }));
  const content = h('div', { class: 'panel stack' }, loading());
  let page = 1, range = { from, to: today };
  async function load() {
    content.replaceChildren(loading());
    try {
      const res = await api('/meals', { query: { ...range, page, limit: 20 } });
      content.replaceChildren(mealList(res.data, load),
        h('div', { class: 'pagination' },
          h('button', { type: 'button', class: 'btn secondary', disabled: page <= 1, onclick: () => { page--; load(); } }, 'Önceki'),
          h('span', {}, page + ' / ' + (res.meta.totalPages || 1)),
          h('button', { type: 'button', class: 'btn secondary', disabled: page >= res.meta.totalPages, onclick: () => { page++; load(); } }, 'Sonraki')));
    } catch (e) { content.replaceChildren(errorState(e, load)); }
  }
  bindForm(form, data => { range = data; page = 1; return load(); });
  root.replaceChildren(heading('Öğün geçmişi','Tarih aralığına göre kayıtlarını görüntüle ve düzenle.'), h('div', { class: 'stack' }, form, content));
  load();
}

