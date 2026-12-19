import { api } from '../api-service.js';
import { h, field, heading, loading, state, bindForm, submitButton, fmt } from '../ui-components.js';
import { favoriteSet, cardGrid } from '../recipe-card.js';
import { errorState } from '../error-handler.js';
import { params } from '../navigation.js';

export function render(root) {
  const initial = params();
  let page = 1, filters = {}, sort = 'default', rows = [], meta = {};
  const category = field('Kategori', 'category', { choices: [['','Tümü']], value: '' });
  const categorySelect = category.querySelector('select');
  const form = h('form', { class: 'panel form-stack' },
    field('Tarif ara', 'search', { value: initial.search || '', placeholder: 'Örn. mercimek çorbası' }),
    category,
    field('Beslenme türü', 'dietType', { choices: [['','Tümü'],['vegan','Vegan'],['vejetaryen','Vejetaryen'],['etli','Etli'],['pesketaryen','Pesketaryen']] }),
    field('En az kalori', 'minCalories', { type: 'number', min: 0, placeholder: '0' }),
    field('En çok kalori', 'maxCalories', { type: 'number', min: 0, placeholder: 'Örn. 500' }),
    submitButton('Filtreleri uygula'));
  const output = h('div', { class: 'stack' });
  const sortSelect = h('label', { class: 'sort-field' }, h('span', { class: 'muted' }, 'Bu sayfayı sırala'),
    h('select', { name: 'sort' }, [['default','Varsayılan'],['time','Süre: kısa önce'],['calories','Kalori: düşük önce']].map(([v, t]) => h('option', { value: v }, t))));
  sortSelect.querySelector('select').addEventListener('change', e => { sort = e.target.value; draw(); });
  const count = h('strong', { class: 'list-count' });
  root.replaceChildren(heading('Tarifler','Ada, kategoriye, beslenme türüne ve kaloriye göre süz.'),
    h('div', { class: 'layout-aside' }, form, h('div', {}, h('div', { class: 'section-head' }, count, sortSelect), output)));
  function draw() {
    let list = rows.slice();
    if (sort === 'time') list.sort((a,b) => (a.prepTimeMinutes+a.cookTimeMinutes)-(b.prepTimeMinutes+b.cookTimeMinutes));
    if (sort === 'calories') list.sort((a,b) => a.calories-b.calories);
    count.textContent = fmt(meta.total || 0) + ' tarif';
    if (!list.length) { output.replaceChildren(state('Tarif bulunamadı','Filtreleri değiştirerek yeniden deneyin.','search')); return; }
    output.replaceChildren(
      cardGrid(list, favorites),
      h('div', { class: 'pagination' },
        h('button', { type: 'button', class: 'btn secondary', disabled: page <= 1, onclick: () => { page--; load(); } }, 'Önceki'),
        h('span', {}, 'Sayfa ' + fmt(page) + ' / ' + fmt(meta.totalPages || 1)),
        h('button', { type: 'button', class: 'btn secondary', disabled: page >= meta.totalPages, onclick: () => { page++; load(); } }, 'Sonraki')));
  }
  let favorites = new Set();
  async function load() {
    output.replaceChildren(loading());
    try {
      const [res, fav] = await Promise.all([api('/recipes', { query: { ...filters, page, limit: 12 } }), favoriteSet().catch(() => new Set())]);
      rows = res.data; meta = res.meta; favorites = fav; draw();
    } catch (e) { output.replaceChildren(errorState(e, load)); }
  }
  bindForm(form, data => { filters = data; page = 1; return load(); });
  filters = { search: initial.search || '' };
  api('/recipes/categories').then(res => res.data.forEach(c => categorySelect.append(h('option', { value: c.category }, c.category + ' (' + c.count + ')')))).catch(() => {});
  load();
}

