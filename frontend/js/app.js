import { shell } from './shell.js';
import { h, link } from './ui-components.js';
import { href } from './navigation.js';

const page = document.body.dataset.page || 'home';
shell(page);
const root = document.getElementById('main');
const modules = {
  home: () => import('./pages/home.js'),
  recipes: () => import('./pages/recipes.js'),
  detail: () => import('./pages/detail.js'),
  recommendations: () => import('./pages/recommendations.js'),
  preferences: () => import('./pages/recommendations.js'),
  login: () => import('./pages/auth.js'),
  register: () => import('./pages/auth.js'),
  profile: () => import('./pages/profile.js'),
  tracker: () => import('./pages/tracker.js'),
  history: () => import('./pages/history.js'),
  favorites: () => import('./pages/favorites.js'),
  assistant: () => import('./pages/assistant.js'),
  market: () => import('./pages/market.js')
};
document.body.append(h('footer', {}, h('div', { class: 'footer-inner' },
  h('span', {}, 'LezzetAI'),
  h('nav', { class: 'actions', 'aria-label': 'Mutfak araçları' },
    link('assistant','Mutfak yardımcısı','text-link'), link('market','Market listesi','text-link'),
    link('tracker','Kalori takibi','text-link'), link('profile','Profil','text-link')))));
try {
  const mod = await (modules[page] || modules.home)();
  mod.render(root, page);
} catch (error) {
  root.replaceChildren(h('div', { class: 'state', role: 'alert' }, h('h2', {}, 'Sayfa açılamadı'),
    h('p', {}, 'Sayfayı yenileyip tekrar deneyin.'), h('a', { class: 'btn primary', href: href('home') }, 'Ana sayfaya dön')));
}

