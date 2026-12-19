import { api } from '../api-service.js';
import { h, heading, loading, notice, link, splitList } from '../ui-components.js';
import { cardGrid, favoriteSet } from '../recipe-card.js';
import { errorState } from '../error-handler.js';

const tips = [
  { words: ['pilav','pirinç'], text: 'Pirinci durulayıp süzün. Kısa süre kavurun, tarifteki su oranını ekleyin ve kapağı kapalı şekilde kısık ateşte pişirin.' },
  { words: ['yumurta','omlet'], text: 'Yumurtayı bir kasede çırpın. Tavayı orta ateşte ısıtın; karışımı ekleyip tamamen pişene kadar bekleyin.' },
  { words: ['soğan','doğra'], text: 'Soğanın kökünü tutarak ikiye bölün, kabuğunu soyun ve düz yüzeyi tahtaya gelecek şekilde ince dilimleyin.' },
  { words: ['çorba','kıvam'], text: 'Çorba çok koyuysa azar azar sıcak su ekleyin. Pürüzsüz kıvam için ocaktan alıp dikkatlice blender kullanabilirsiniz.' }
];
export function render(root) {
  const log = h('div', { class: 'chat-log', 'aria-live': 'polite' },
    h('div', { class: 'bubble' }, 'Merhaba! Bir yemek sorusu sorabilir veya malzemelerini virgülle ayırarak tarif isteyebilirsin.'));
  const input = h('input', { type: 'text', required: true, maxlength: 300, placeholder: 'Örn. domates, yumurta, soğan', 'aria-label': 'Mutfak sorusu veya malzemeler' });
  const submit = h('button', { type: 'submit', class: 'btn primary' }, 'Gönder');
  const form = h('form', { class: 'inline-form' }, input, submit);
  const results = h('div', { class: 'stack' });
  const add = (text, user = false) => log.append(h('div', { class: 'bubble' + (user ? ' user' : '') }, text));
  form.addEventListener('submit', async e => {
    e.preventDefault(); const text = input.value.trim(); if (!text) return;
    add(text, true); input.value = '';
    const lower = text.toLocaleLowerCase('tr-TR');
    const tip = tips.find(t => t.words.some(w => lower.includes(w))) ;
    const asking = /nasıl|neden|neden|kıvam|doğra|pişir|süre/.test(lower);
    if (asking && tip) { add(tip.text); return; }
    if (asking && !lower.includes('tarif')) { add('Bu soru için hazır bir mutfak notum yok. Malzemelerini yazarsan uygun tarifleri bulabilirim.'); return; }
    const ingredients = splitList(text.replace(/^(evde|malzemelerim|tarif öner)\s*:?\s*/i,''));
    if (!ingredients.length) { add('Lütfen malzemelerini yaz.'); return; }
    submit.disabled = true; results.replaceChildren(loading());
    try {
      const [res, fav] = await Promise.all([api('/recommendations', { method: 'POST', body: { availableIngredients: ingredients, limit: 6 } }), favoriteSet().catch(() => new Set())]);
      add(res.data.recipes.length ? 'Malzemelerine uygun tarifler aşağıda.' : 'Bu malzemelerle eşleşen tarif bulunamadı.');
      results.replaceChildren(res.data.recipes.length ? cardGrid(res.data.recipes, fav) : link('preferences','Filtreleri düzenle','btn secondary'));
    } catch (err) { results.replaceChildren(errorState(err)); }
    finally { submit.disabled = false; }
  });
  root.replaceChildren(heading('Mutfak yardımcısı','Hazır mutfak notlarına bak veya malzemelerinle tarif ara.'),
    h('section', { class: 'panel stack' }, log, form), h('section', { class: 'section' }, results));
}

