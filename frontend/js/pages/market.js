import { market, saveMarket, addMarket } from '../local-lists.js';
import { h, heading, button, state, notice } from '../ui-components.js';
export function render(root) {
  let items = market();
  const list = h('div', { class: 'panel' });
  const input = h('input', { type: 'text', placeholder: 'Malzeme adı', maxlength: 100, required: true, 'aria-label': 'Alışveriş malzemesi' });
  const form = h('form', { class: 'panel inline-form' }, input, h('button', { type: 'submit', class: 'btn primary' }, 'Ekle'));
  function draw() {
    list.replaceChildren(items.length ? h('ul', { class: 'list-clean' }, items.map((item, i) =>
      h('li', { class: 'list-row' },
        h('label', { class: 'check-label' }, h('input', { type: 'checkbox', checked: item.done, onchange: e => { items[i].done = e.target.checked; saveMarket(items); draw(); } }),
          h('span', { class: item.done ? 'done' : '' }, item.name)),
        button('Sil', () => { items.splice(i,1); saveMarket(items); draw(); }, 'btn ghost small'))))
      : state('Market listesi boş','Buraya malzeme ekleyebilir veya tarif detayından eksikleri aktarabilirsin.','basket'));
  }
  form.addEventListener('submit', e => {
    e.preventDefault(); const name = input.value.trim(); if (!name) return;
    items = addMarket([name]); input.value = ''; draw(); notice('Liste güncellendi.');
  });
  root.replaceChildren(heading('Market listesi','Eksik malzemeleri bir arada tut, aldıklarını işaretle.'), h('div', { class: 'stack form-panel' }, form, list));
  draw();
}

