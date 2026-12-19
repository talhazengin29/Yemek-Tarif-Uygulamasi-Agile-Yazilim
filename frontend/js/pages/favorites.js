import { api } from '../api-service.js';
import { h, heading, loading, state, link, requireLogin } from '../ui-components.js';
import { cardGrid } from '../recipe-card.js';
import { errorState } from '../error-handler.js';
export function render(root) {
  if (!requireLogin(root)) return;
  const content = h('div', {});
  root.replaceChildren(heading('Favoriler','Kalp işaretiyle kaydettiğin tarifler.'), content);
  async function load() {
    content.replaceChildren(loading());
    try {
      const { data } = await api('/favorites');
      const ids = new Set(data.map(r => Number(r.id)));
      content.replaceChildren(data.length ? cardGrid(data, ids, (_, saved) => { if (!saved) load(); }) :
        state('Henüz favorin yok','Tarif kartlarındaki kalbe dokunarak tarif ekleyebilirsin.','heart',link('recipes','Tarifleri keşfet','btn primary')));
    } catch (e) { content.replaceChildren(errorState(e, load)); }
  }
  load();
}

