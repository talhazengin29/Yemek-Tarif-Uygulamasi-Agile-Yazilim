import { api } from './api-service.js';
import { h, field, fmt, loading } from './ui-components.js';
import { errorState } from './error-handler.js';
export function portionControl(id) {
  const input = field('Porsiyon','portion',{ type: 'number', min: 0.1, max: 10, step: 0.1, value: 1 });
  const control = input.querySelector('input');
  const output = h('div', { class: 'stat-grid', 'aria-live': 'polite' });
  let sequence = 0, timer;
  async function update() {
    if (!control.checkValidity() || !control.value) return;
    const current = ++sequence;
    output.replaceChildren(loading());
    try {
      const { data } = await api('/calories/recipes/' + id, { query: { portion: control.value } });
      if (current !== sequence) return;
      output.replaceChildren(...[['Kalori',fmt(data.totalCalories) + ' kcal'],['Protein',fmt(data.proteinG) + ' g'],['Karbonhidrat',fmt(data.carbsG) + ' g'],['Yağ',fmt(data.fatG) + ' g']].map(([k,v]) =>
        h('div', { class: 'stat' }, h('span', {}, k), h('strong', {}, v))));
    } catch (e) { if (current === sequence) output.replaceChildren(errorState(e, update)); }
  }
  control.addEventListener('input', () => { clearTimeout(timer); timer = setTimeout(update, 250); });
  update();
  return h('div', { class: 'stack' }, input, output);
}

