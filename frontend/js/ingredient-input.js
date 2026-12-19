import { h, button, notice, splitList } from './ui-components.js';
import { icon } from './icons.js';
import { pantry, savePantry } from './local-lists.js';
export function ingredientInput() {
  let items = pantry();
  const chips = h('div', { class: 'chips', 'aria-live': 'polite' });
  const input = h('input', { type: 'text', placeholder: 'Örn. domates, yumurta', 'aria-label': 'Malzeme ekle', maxlength: 250 });
  function draw() {
    chips.replaceChildren(...items.map((name, index) => h('span', { class: 'chip' }, name,
      h('button', { type: 'button', 'aria-label': name + ' kaldır', onclick: () => { items.splice(index,1); savePantry(items); draw(); } }, icon('close',15)))));
  }
  function add() {
    const values = splitList(input.value);
    values.forEach(name => {
      if (items.length < 50 && !items.some(x => x.toLocaleLowerCase('tr-TR') === name.toLocaleLowerCase('tr-TR'))) items.push(name);
    });
    if (items.length >= 50) notice('En fazla 50 malzeme eklenebilir.', 'error');
    input.value = ''; savePantry(items); draw();
  }
  input.addEventListener('keydown', e => { if (e.key === 'Enter') { e.preventDefault(); add(); } });
  draw();
  return {
    element: h('div', { class: 'stack' }, h('div', { class: 'inline-form' }, input, button('Ekle', add, 'btn secondary')), chips),
    values: () => items.slice(),
    commit: add
  };
}

