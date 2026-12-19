import { api, session } from '../api-service.js';
import { params, go } from '../navigation.js';
import { h, button, link, loading, state, notice, fmt } from '../ui-components.js';
import { portionControl } from '../portion-control.js';
import { addMarket, pantry } from '../local-lists.js';
import { errorState } from '../error-handler.js';
import { icon } from '../icons.js';

export function render(root) {
  const id = params().id;
  if (!/^\d+$/.test(id || '')) { root.replaceChildren(state('Tarif bulunamadı','Geçerli bir tarif seçin.','book',link('recipes','Tariflere dön','btn primary'))); return; }
  async function load() {
    root.replaceChildren(loading());
    try {
      const { data: r } = await api('/recipes/' + id);
      let saved = Boolean(r.isFavorite);
      const fav = button(saved ? 'Favoriden çıkar' : 'Favoriye ekle', async () => {
        if (!session().token) { go('login'); return; }
        fav.disabled = true;
        try {
          await api('/favorites/' + id, { method: saved ? 'DELETE' : 'POST' });
          saved = !saved; fav.replaceChildren(icon('heart'), document.createTextNode(saved ? 'Favoriden çıkar' : 'Favoriye ekle'));
          notice(saved ? 'Favorilere eklendi.' : 'Favorilerden çıkarıldı.');
        } catch (e) { notice(e.message, 'error'); } finally { fav.disabled = false; }
      }, 'btn secondary', 'heart');
      const ingredients = r.ingredients || [];
      const owned = new Set(pantry().map(n => n.toLocaleLowerCase('tr-TR')));
      const missing = ingredients.filter(i => !owned.has(String(i.name).toLocaleLowerCase('tr-TR'))).map(i => i.name);
      const steps = Array.isArray(r.instructions) ? r.instructions : String(r.instructions || '').split(/\n+/).map(x => x.replace(/^\s*\d+[.)-]?\s*/, '').trim()).filter(Boolean);
      const share = button('Bağlantıyı kopyala', async () => {
        try { await navigator.clipboard.writeText(location.href); notice('Tarif bağlantısı kopyalandı.'); }
        catch { notice('Bağlantı kopyalanamadı; adres çubuğunu kullanın.', 'error'); }
      }, 'btn ghost','copy');
      const facts = [
        ['Hazırlık', fmt(r.prepTimeMinutes) + ' dk'], ['Pişirme', fmt(r.cookTimeMinutes) + ' dk'],
        ['Porsiyon başı', fmt(r.calories) + ' kcal'], ['Zorluk', r.difficulty || '—'], ['Miktar', r.servings]
      ].filter(([, v]) => v);
      root.replaceChildren(
        link('recipes','← Tarifler','back-link'),
        h('h1', {}, r.title),
        r.category ? h('p', { class: 'rr-meta' }, r.category + (r.allergens?.length ? ' · alerjen: ' + r.allergens.join(', ') : '')) : null,
        h('dl', { class: 'facts' }, facts.map(([k, v]) => h('div', {}, h('dt', {}, k), h('dd', {}, v)))),
        h('div', { class: 'two-col' },
          h('div', { class: 'stack' },
            h('div', { class: 'actions' }, fav, share),
            h('section', { class: 'stack' }, h('h2', {}, 'Malzemeler'),
              ingredients.length ? h('ul', { class: 'list-clean' }, ingredients.map(i => h('li', { class: 'list-row' }, h('strong', {}, i.name), h('span', { class: 'muted' }, i.amount || '')))) : h('p', {}, 'Malzeme bilgisi yok.'),
              missing.length ? h('div', {}, button('Eksikleri market listesine ekle', () => { addMarket(missing); notice('Malzemeler market listesine eklendi.'); }, 'btn secondary')) : null),
            h('section', { class: 'stack section' }, h('h2', {}, 'Hazırlanışı'),
              steps.length ? h('ol', { class: 'step-list' }, steps.map(s => h('li', {}, s))) : h('p', {}, 'Hazırlama adımı bulunamadı.'))),
          h('aside', { class: 'panel stack detail-aside' }, h('h2', {}, 'Porsiyon ve besin'), portionControl(id),
            link('tracker','Öğün olarak ekle','btn primary',{ recipeId: id, title: r.title }))));
    } catch (e) { root.replaceChildren(errorState(e, load)); }
  }
  load();
}

