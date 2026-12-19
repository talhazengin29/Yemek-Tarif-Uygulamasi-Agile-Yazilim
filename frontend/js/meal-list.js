import { api } from './api-service.js';
import { h, field, button, bindForm, submitButton, notice, fmt, state } from './ui-components.js';

export const mealTypes = [['kahvalti','Kahvaltı'],['ogle','Öğle'],['aksam','Akşam'],['ara_ogun','Ara öğün']];
export function mealLabel(type) { return mealTypes.find(([v]) => v === type)?.[1] || type; }
function editMeal(meal, refresh) {
  const dialog = h('dialog', { class: 'edit-dialog' });
  const form = h('form', { class: 'form-stack' },
    h('h2', {}, 'Öğünü düzenle'),
    field('Öğün türü','mealType',{ choices: mealTypes, value: meal.mealType }),
    field('Porsiyon','portion',{ type: 'number', min: 0.1, max: 10, step: 0.1, required: true, value: meal.portion }),
    h('div', { class: 'form-message' }), submitButton('Kaydet'), button('Vazgeç', () => dialog.close(), 'btn ghost'));
  dialog.append(form); document.body.append(dialog);
  dialog.addEventListener('close', () => dialog.remove(), { once: true });
  bindForm(form, async data => {
    await api('/meals/' + meal.id, { method: 'PATCH', body: { mealType: data.mealType, portion: Number(data.portion) } });
    dialog.close(); notice('Öğün güncellendi.'); refresh();
  });
  dialog.showModal();
}
export function mealList(meals, refresh) {
  if (!meals.length) return state('Öğün kaydı yok','Seçili tarihte henüz öğün kaydı bulunmuyor.','clock');
  return h('ul', { class: 'list-clean' }, meals.map(meal => {
    const remove = button('Sil', async () => {
      if (!confirm('Bu öğün kaydını silmek istiyor musunuz?')) return;
      remove.disabled = true;
      try { await api('/meals/' + meal.id, { method: 'DELETE' }); notice('Öğün silindi.'); refresh(); }
      catch (e) { notice(e.message, 'error'); } finally { remove.disabled = false; }
    }, 'btn ghost small');
    return h('li', { class: 'list-row meal-row' },
      h('div', {}, h('strong', {}, meal.name || 'Öğün'), h('p', {}, mealLabel(meal.mealType) + ' · ' + fmt(meal.portion) + ' porsiyon · ' + fmt(meal.calories) + ' kcal' + (meal.mealDate ? ' · ' + String(meal.mealDate).slice(0,10) : ''))),
      h('div', { class: 'actions' }, button('Düzenle', () => editMeal(meal, refresh), 'btn secondary small'), remove));
  }));
}

