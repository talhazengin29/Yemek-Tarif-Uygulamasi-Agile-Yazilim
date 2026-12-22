/**
 * Hiç API anahtarı gerektirmeyen Wikimedia Commons API ile
 * data/recipes.json içindeki tariflere gerçek, benzersiz yemek görselleri ekler.
 */
const fs = require('fs');
const path = require('path');

const ROOT = path.join(__dirname, '..');
const RECIPES_PATH = path.join(ROOT, 'data', 'recipes.json');
const CACHE_PATH = path.join(ROOT, 'data', 'wikimedia-cache.json');

const MAX_PER_RUN = Number(process.env.MAX_RECIPES || 40);
const DELAY_MS = 250;
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

function loadJson(p, fallback) {
  try {
    return JSON.parse(fs.readFileSync(p, 'utf8'));
  } catch {
    return fallback;
  }
}

async function searchWikimedia(query) {
  const url =
    'https://commons.wikimedia.org/w/api.php?action=query&format=json&origin=*' +
    '&generator=search&gsrnamespace=6&gsrlimit=6' +
    '&gsrsearch=' + encodeURIComponent(query) +
    '&prop=imageinfo&iiprop=url|mime&iiurlwidth=800';
  const res = await fetch(url, {
    headers: { 'User-Agent': 'MutfakTarifApp/1.0 (educational project)' },
  });
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  const data = await res.json();
  const pages = Object.values(data.query?.pages || {});
  return pages
    .map((p) => p.imageinfo?.[0])
    .filter((info) => info && info.mime && info.mime.startsWith('image/') && !info.mime.includes('svg'))
    .map((info) => info.thumburl || info.url);
}

async function main() {
  const recipes = loadJson(RECIPES_PATH, []);
  const cache = loadJson(CACHE_PATH, {});
  const usedUrls = new Set(Object.values(cache));

  let processed = 0;
  let updated = 0;

  for (let i = 0; i < recipes.length && processed < MAX_PER_RUN; i++) {
    const r = recipes[i];
    const key = String(r.id);
    if (cache[key]) continue;

    processed++;
    try {
      const urls = await searchWikimedia(r.title);
      const picked = urls.find((u) => !usedUrls.has(u)) || urls[0];
      if (picked) {
        r.image = picked;
        cache[key] = picked;
        usedUrls.add(picked);
        updated++;
        console.log(`[${processed}/${MAX_PER_RUN}] #${r.id} ${r.title} -> OK`);
      } else {
        console.log(`[${processed}/${MAX_PER_RUN}] #${r.id} ${r.title} -> sonuç yok`);
      }
    } catch (err) {
      console.warn(`#${r.id} hata: ${err.message}`);
    }

    if (processed % 10 === 0) {
      fs.writeFileSync(RECIPES_PATH, JSON.stringify(recipes));
      fs.writeFileSync(CACHE_PATH, JSON.stringify(cache, null, 2));
    }
    await sleep(DELAY_MS);
  }

  fs.writeFileSync(RECIPES_PATH, JSON.stringify(recipes));
  fs.writeFileSync(CACHE_PATH, JSON.stringify(cache, null, 2));
  console.log(`\nBitti! Güncellenen: ${updated}/${processed}, toplam önbellek: ${Object.keys(cache).length}`);
}

main();
