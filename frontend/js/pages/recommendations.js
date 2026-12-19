import { api } from '../api-service.js';
import { h, field, heading, loading, state, bindForm, submitButton, splitList, link } from '../ui-components.js';
import { ingredientInput } from '../ingredient-input.js';
import { favoriteSet, cardGrid } from '../recipe-card.js';
import { params } from '../navigation.js';
import { errorState } from '../error-handler.js';

const diets = [['','Profilden / tümü'],['hepsi','Tümü'],['vegan','Vegan'],['vejetaryen','Vejetaryen'],['etli','Etli'],['pesketaryen','Pesketaryen']];
const allergens = [['gluten','Gluten'],['sut','Süt'],['yumurta','Yumurta'],['kuruyemis','Kabuklu yemiş'],['susam','Susam'],['deniz_urunu','Deniz ürünü'],['soya','Soya'],['hardal','Hardal']];
export function render(root) {
  const ingredients = ingredientInput();
  const form = h('form', { class: 'panel form-stack' },
    h('div', {}, h('h2', {}, 'Tercihlerini belirle'), h('p', {}, 'Malzemeler isteğe bağlıdır; eklersen eşleşen tarifler önce gelir.')),
    ingredients.element,
    field('Beslenme türü','dietType',{ choices: diets }),
    h('fieldset', {}, h('legend', {}, 'Alerjiler'), h('div', { class: 'form-grid' }, allergens.map(([v,label]) =>
      h('label', { class: 'check-label' }, h('input', { type: 'checkbox', name: 'allergy', value: v }), label)))),
    field('İstenmeyen malzemeler','excludedIngredients',{ placeholder: 'Virgülle ayırın' }),
    h('div', { class: 'form-grid' },
      field('En az kcal','minCalories',{ type: 'number', min: 0, max: 5000 }),
      field('En çok kcal','maxCalories',{ type: 'number', min: 0, max: 5000 })),
    field('En fazla hazırlık süresi (dk)','maxPrepTime',{ type: 'number', min: 0, max: 1440 }),
    field('Öğün','mealType',{ choices: [['','Tümü'],['kahvalti','Kahvaltı'],['ogle_aksam','Öğle / akşam'],['ara_ogun','Ara öğün']] }),
    h('div', { class: 'form-message' }), submitButton('Önerileri getir'));
  const output = h('div', { class: 'stack' }, state('Öneriler burada görünecek','Soldaki tercihleri doldurup önerileri getir.','search'));
  root.replaceChildren(heading('Tarif önerileri','Malzeme, alerji ve kalori sınırı ver; uyan tarifler eşleşme oranıyla listelensin.'),
    h('div', { class: 'layout-aside' }, form, output));
  if (params().pantry === '1') form.scrollIntoView({ block: 'start' });
  bindForm(form, async data => {
    ingredients.commit();
    const body = { availableIngredients: ingredients.values(), allergies: new FormData(form).getAll('allergy'),
      excludedIngredients: split(data.excludedIngredients) };
    ['dietType','mealType','minCalories','maxCalories','maxPrepTime'].forEach(k => { if (data[k] !== '') body[k] = k.includes('Calories') || k === 'maxPrepTime' ? Number(data[k]) : data[k]; });
    output.replaceChildren(loading());
    try {
      const [res, fav] = await Promise.all([api('/recommendations', { method: 'POST', body }), favoriteSet().catch(() => new Set())]);
      output.replaceChildren(res.data.recipes.length
        ? h('div', { class: 'stack' }, h('h2', {}, 'Önerilen tarifler'), cardGrid(res.data.recipes, fav))
        : state('Uygun tarif bulunamadı','Alerji tercihlerini koruyarak diğer filtreleri değiştirebilirsin.','search'));
    } catch (e) { output.replaceChildren(errorState(e)); throw e; }
  });
}
function split(v) { return String(v || '').split(/[,;\n]/).map(s => s.trim()).filter(Boolean); }

