import { api } from '../api-service.js';
import { h, field, heading, loading, requireLogin, bindForm, submitButton, notice, link, fmt } from '../ui-components.js';
import { params } from '../navigation.js';
import { mealTypes, mealList } from '../meal-list.js';
import { errorState } from '../error-handler.js';

export function localDate() {
  const d = new Date(); return d.getFullYear() + '-' + String(d.getMonth()+1).padStart(2,'0') + '-' + String(d.getDate()).padStart(2,'0');
}
export function render(root) {
  if (!requireLogin(root)) return;
  const q = params();
  const recipeId = /^\d+$/.test(q.recipeId || '') ? Number(q.recipeId) : null;
  const date = field('Özet tarihi','summaryDate',{ type: 'date', value: localDate(), required: true });
  const summary = h('div', { class: 'stack' }, loading());
  const form = h('form', { class: 'panel form-stack' },
    h('h2', {}, 'Öğün ekle'),
    recipeId ? h('p', {}, 'Tarif: ' + (q.title || '#' + recipeId)) : field('Yiyecek adı','customName',{ required: true, maxlength: 255 }),
    !recipeId && field('Bir porsiyonun kalorisi (kcal)','calories',{ type: 'number', min: 0, max: 10000, required: true }),
    !recipeId && h('div', { class: 'form-grid' },
      field('Protein (g)','proteinG',{ type: 'number', min: 0, max: 1000, step: 0.1 }),
      field('Karbonhidrat (g)','carbsG',{ type: 'number', min: 0, max: 1000, step: 0.1 }),
      field('Yağ (g)','fatG',{ type: 'number', min: 0, max: 1000, step: 0.1 })),
    field('Öğün türü','mealType',{ choices: mealTypes }),
    h('div', { class: 'form-grid' },
      field('Porsiyon','portion',{ type: 'number', min: 0.1, max: 10, step: 0.1, value: 1, required: true }),
      field('Tarih','mealDate',{ type: 'date', value: localDate(), required: true })),
    h('div', { class: 'form-message' }), submitButton('Öğünü kaydet'));
  root.replaceChildren(heading('Kalori takibi','Öğünlerini kaydet, günün toplamını hedefinle karşılaştır.'),
    h('div', { class: 'two-col' },
      h('section', { class: 'panel stack' }, h('h2', {}, 'Günlük özet'), date, summary, link('history','Geçmiş öğünler','btn secondary',{},'clock')), form));
  const dateInput = date.querySelector('input');
  async function load() {
    summary.replaceChildren(loading());
    try {
      const { data: d } = await api('/calories/daily', { query: { date: dateInput.value } });
      const percent = d.dailyGoal > 0 ? Math.min(100, Math.max(0, d.totalCalories / d.dailyGoal * 100)) : 0;
      summary.replaceChildren(
        h('div', { class: 'stat-grid' }, [['Toplam',fmt(d.totalCalories)],['Hedef',fmt(d.dailyGoal)],['Kalan',fmt(d.remainingCalories)]].map(([k,v]) =>
          h('div', { class: 'stat' }, h('span', {}, k), h('strong', {}, v + ' kcal')))),
        h('div', { class: 'progress', role: 'progressbar', 'aria-label': 'Günlük kayıt toplamı', 'aria-valuenow': Math.round(percent), 'aria-valuemin': 0, 'aria-valuemax': 100 },
          h('span', { style: 'width:' + percent + '%' })),
        h('h3', {}, 'Bu günün öğünleri'), mealList(d.meals || [], load));
    } catch (e) { summary.replaceChildren(errorState(e, load)); }
  }
  dateInput.addEventListener('change', load);
  bindForm(form, async data => {
    const body = { mealType: data.mealType, portion: Number(data.portion), mealDate: data.mealDate };
    if (recipeId) body.recipeId = recipeId;
    else {
      body.customName = data.customName; body.calories = Number(data.calories);
      ['proteinG','carbsG','fatG'].forEach(k => { if (data[k] !== '') body[k] = Number(data[k]); });
    }
    await api('/meals', { method: 'POST', body }); notice('Öğün kaydedildi.');
    dateInput.value = data.mealDate; load();
  });
  load();
}

