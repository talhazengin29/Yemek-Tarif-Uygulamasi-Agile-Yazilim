import { h, link } from './ui-components.js';
import { icon } from './icons.js';
import { href } from './navigation.js';
import { session } from './api-service.js';

export function shell(page) {
  document.title = document.title.replace('LezzetAI', 'Kıvam');
  const host = document.getElementById('shell');
  const nav = [
    ['recipes','Tarifler','book'], ['recommendations','Öneriler','search'],
    ['assistant','Asistan','chat'], ['tracker','Kalori takibi','chart'],
    ['market','Market','basket'], ['favorites','Favoriler','heart']
  ];
  const dock = [['home','Ana sayfa','home'], nav[0], ['tracker','Kalori','chart'], nav[5], ['profile','Profil','user']];
  const active = page === 'detail' ? 'recipes' : page === 'preferences' ? 'recommendations' : page === 'history' ? 'tracker' : page;
  const navLink = ([key, label, glyph], mobile = false) => h('a', {
    href: href(key), class: (mobile ? 'dock-link' : 'nav-link') + (active === key ? ' active' : ''),
    'aria-current': active === key ? 'page' : undefined
  }, mobile && icon(glyph, 21), h('span', {}, label));
  const account = h('div', { class: 'account-links' });
  function updateAccount() {
    const user = session().user;
    account.replaceChildren(user ? link('profile', user.username || 'Profilim', 'btn small secondary', {}, 'user') : link('login', 'Giriş yap', 'btn small secondary'));
  }
  updateAccount(); window.addEventListener('sessionchange', updateAccount);
  host.replaceChildren(
    h('header', { class: 'site-header' }, h('div', { class: 'header-inner' },
      h('a', { class: 'brand', href: href('home'), 'aria-label': 'Kıvam ana sayfa' },
        h('img', { class: 'brand-logo', src: new URL('../assets/kivam-logo.svg', import.meta.url).href, alt: 'Kıvam' })),
      h('nav', { class: 'desktop-nav', 'aria-label': 'Ana menü' }, nav.map(item => navLink(item))), account)),
    h('nav', { class: 'mobile-dock', 'aria-label': 'Mobil menü' }, dock.map(item => navLink(item, true))),
    h('div', { id: 'notifications', 'aria-live': 'polite' })
  );
}

