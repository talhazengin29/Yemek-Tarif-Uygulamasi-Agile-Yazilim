const paths = {
  logo: '<path d="M3 12h18c-1 5-4.3 8-9 8s-8-3-9-8Z"/><path d="M7 8c-1-2 2-3 1-5m4 5c-1-2 2-3 1-5m4 5c-1-2 2-3 1-5"/>',
  home: '<path d="m3 10 9-7 9 7v10h-6v-6H9v6H3Z"/>',
  book: '<path d="M3 5c4-1 7 0 9 2 2-2 5-3 9-2v13c-4-1-7 0-9 2-2-2-5-3-9-2Z"/><path d="M12 7v13"/>',
  spark: '<path d="m12 2 2.5 7.5L22 12l-7.5 2.5L12 22l-2.5-7.5L2 12l7.5-2.5Z"/>',
  heart: '<path d="M20.8 8.5c0 4-5.2 7.7-8.8 11-3.6-3.3-8.8-7-8.8-11a4.8 4.8 0 0 1 8.8-2.7 4.8 4.8 0 0 1 8.8 2.7Z"/>',
  user: '<circle cx="12" cy="8" r="4"/><path d="M4 21v-2a8 8 0 0 1 16 0v2"/>',
  search: '<circle cx="10.5" cy="10.5" r="6.5"/><path d="m16 16 5 5"/>',
  clock: '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>',
  flame: '<path d="M12 22c-5 0-8-3-8-7 0-3 2-5 4-7 0 3 2 4 3 4-1-4 2-7 5-10 0 5 5 7 5 13 0 4-4 7-9 7Z"/>',
  arrow: '<path d="M4 12h15m-6-6 6 6-6 6"/>',
  plus: '<path d="M12 4v16M4 12h16"/>',
  close: '<path d="m5 5 14 14M19 5 5 19"/>',
  menu: '<path d="M3 6h18M3 12h18M3 18h18"/>',
  basket: '<path d="m3 9 2 11h14l2-11H3Zm4 0 4-6m6 6-4-6M9 12v5m6-5v5"/>',
  chat: '<path d="M21 11a9 9 0 0 1-9 9 10 10 0 0 1-4-.9L3 21l1.9-5A9 9 0 1 1 21 11Z"/>',
  chart: '<path d="M4 20V4m0 16h17M8 16v-5m5 5V7m5 9V4"/>',
  copy: '<rect x="8" y="8" width="12" height="13" rx="2"/><path d="M16 8V5a2 2 0 0 0-2-2H5a2 2 0 0 0-2 2v10a2 2 0 0 0 2 2h3"/>',
  check: '<path d="m4 12 5 5L20 6"/>',
  logout: '<path d="M10 4H5v16h5m4-12 4 4-4 4m-5-4h9"/>'
};
export function icon(name, size = 20) {
  const el = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
  el.setAttribute('viewBox', '0 0 24 24'); el.setAttribute('width', size); el.setAttribute('height', size);
  el.setAttribute('fill', 'none'); el.setAttribute('stroke', 'currentColor'); el.setAttribute('stroke-width', '1.8');
  el.setAttribute('stroke-linecap', 'round'); el.setAttribute('stroke-linejoin', 'round'); el.setAttribute('aria-hidden', 'true');
  el.innerHTML = paths[name] || ''; return el;
}

