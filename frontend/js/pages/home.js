import { api } from '../api-service.js';
import { go } from '../navigation.js';
import { h, link, button, loading, state, notice, fmt } from '../ui-components.js';
import { ingredientInput } from '../ingredient-input.js';
import { favoriteSet, cardGrid } from '../recipe-card.js';
import { errorState } from '../error-handler.js';

export function render(root) {
  const art = new URL('../../assets/gunun-makarnasi.jpg', import.meta.url).href;
  const ingredients = ingredientInput();
  const find = button('Tarifleri bul', () => {
    ingredients.commit();
    if (!ingredients.values().length) { notice('Önce en az bir malzeme yazın.', 'error'); hero.querySelector('input').focus(); return; }
    go('recommendations', { pantry: '1' });
  }, 'btn dark');
  const hero = h('section', { class: 'hero' }, h('div', { class: 'hero-inner' },
    h('div', { class: 'hero-copy' },
      h('h1', {}, 'Evde ne var?'),
      h('p', {}, 'Elindeki malzemeleri yaz; en çok malzemesi eşleşen tarifler önce gelsin.'),
      ingredients.element,
      h('div', { class: 'hero-actions' }, find, link('recipes', 'Tüm tarifleri gör', 'text-link'))),
    h('div', { class: 'hero-art' }, h('img', { src: art, alt: 'Soslu makarna ve taze sebzeler', width: 1400, height: 872 }))));
  const allLink = link('recipes', 'Tümünü gör', 'text-link');
  const cards = h('div', {}, loading());
  const featured = h('section', { class: 'section' },
    h('div', { class: 'section-head' }, h('h2', {}, 'Tarifler'), allLink), cards);
  root.replaceChildren(hero, featured);
  async function load() {
    cards.replaceChildren(loading());
    try {
      const [res, fav] = await Promise.all([api('/recipes', { query: { limit: 8 } }), favoriteSet().catch(() => new Set())]);
      if (res.meta?.total) allLink.textContent = 'Tümünü gör (' + fmt(res.meta.total) + ')';
      cards.replaceChildren(res.data.length ? cardGrid(res.data, fav) : state('Henüz tarif yok', 'Tarif verileri yüklendiğinde burada görünecek.', 'book'));
    } catch (e) { cards.replaceChildren(errorState(e, load)); }
  }
  load();
}
