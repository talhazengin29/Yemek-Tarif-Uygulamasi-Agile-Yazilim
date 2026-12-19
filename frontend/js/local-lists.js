function read(key) {
  try { const data = JSON.parse(localStorage.getItem('lezzetai.' + key) || '[]'); return Array.isArray(data) ? data : []; }
  catch { return []; }
}
function write(key, data) { localStorage.setItem('lezzetai.' + key, JSON.stringify(data)); }
export function pantry() { return read('pantry'); }
export function savePantry(items) { write('pantry', items); }
export function market() { return read('market'); }
export function saveMarket(items) { write('market', items); }
export function addMarket(names) {
  const items = market();
  names.filter(Boolean).forEach(name => {
    if (!items.some(x => x.name.toLocaleLowerCase('tr-TR') === name.toLocaleLowerCase('tr-TR'))) items.push({ name, done: false });
  });
  saveMarket(items); return items;
}

