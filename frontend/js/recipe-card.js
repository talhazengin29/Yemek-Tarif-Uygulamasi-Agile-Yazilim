import { h, link, notice, fmt } from './ui-components.js';
import { icon } from './icons.js';
import { api, session } from './api-service.js';
import { go } from './navigation.js';

export async function favoriteSet() {
  if (!session().token) return new Set();
  const response = await api('/favorites');
  return new Set(response.data.map(r => Number(r.id)));
}

function favoriteButton(id, favorites, onChange) {
  const saved = () => favorites.has(id);
  const fav = h('button', { type: 'button', class: 'icon-btn' + (saved() ? ' saved' : ''), 'aria-label': 'Favorilere ekle', 'aria-pressed': String(saved()) }, icon('heart', 22));
  fav.addEventListener('click', async () => {
    if (!session().token) { go('login'); return; }
    const was = saved();
    fav.disabled = true;
    try {
      await api('/favorites/' + id, { method: was ? 'DELETE' : 'POST' });
      if (was) favorites.delete(id); else favorites.add(id);
      fav.classList.toggle('saved', !was); fav.setAttribute('aria-pressed', String(!was));
      notice(was ? 'Favorilerden çıkarıldı.' : 'Favorilere eklendi.');
      if (onChange) onChange(id, !was);
    } catch (e) { notice(e.message, 'error'); }
    finally { fav.disabled = false; }
  });
  return fav;
}

// Tek satır tarif: ad, kategori · süre · zorluk, porsiyon kalorisi. Öneri sonuçlarında eşleşme ve eksikler de görünür.
export function recipeCard(recipe, favorites = new Set(), onChange) {
  const id = Number(recipe.id);
  const minutes = Number(recipe.prepTimeMinutes || 0) + Number(recipe.cookTimeMinutes || 0);
  const meta = [recipe.category, minutes ? fmt(minutes) + ' dk' : null, recipe.difficulty].filter(Boolean).join(' · ');
  const missing = recipe.missingIngredients || [];
  const match = recipe.matchPercent !== undefined && h('p', { class: 'rr-match' },
    h('b', {}, '%' + fmt(recipe.matchPercent) + ' eşleşme'),
    missing.length ? ' · eksik: ' + missing.slice(0, 4).join(', ') + (missing.length > 4 ? '…' : '') : ' · eksik malzeme yok');
  return h('article', { class: 'recipe-row' },
    h('div', {}, link('detail', recipe.title || 'Tarif', 'rr-title', { id }), h('p', { class: 'rr-meta' }, meta), match),
    h('div', { class: 'rr-kcal' }, h('strong', {}, fmt(recipe.calories)), h('span', {}, 'kcal / porsiyon')),
    favoriteButton(id, favorites, onChange));
}

export function cardGrid(recipes, favorites, onChange) {
  return h('div', { class: 'recipe-list' }, recipes.map(r => recipeCard(r, favorites, onChange)));
}
