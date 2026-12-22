/**
 * Pexels API kullanarak data/recipes.json içindeki her tarif için
 * tarif adına özel, benzersiz gerçek yemek görseli çeker.
 *
 * Kullanım (PowerShell):
 *   $env:PEXELS_API_KEY="BURAYA_API_ANAHTARIN"
 *   node scripts/fetch-images.js
 *
 * Özellikler:
 * - Kaldığı yerden devam eder (data/image-cache.json kullanır)
 * - Aynı görseli birden fazla tarife atamaktan kaçınır
 * - Her 10 tarifte bir data/recipes.json dosyasını günceller
 */

const fs = require('fs');
const path = require('path');

const API_KEY = process.env.PEXELS_API_KEY;
if (!API_KEY) {
  console.error('HATA: PEXELS_API_KEY ortam değişkeni tanımlı değil.');
  console.error('Örnek: $env:PEXELS_API_KEY="senin_pexels_anahtarin"; node scripts/fetch-images.js');
  process.exit(1);
}

const ROOT = path.join(__dirname, '..');
const RECIPES_PATH = path.join(ROOT, 'data', 'recipes.json');
const CACHE_PATH = path.join(ROOT, 'data', 'image-cache.json');

const MAX_PER_RUN = Number(process.env.MAX_RECIPES || 180); // Ücretsiz saatlik limit (200) için güvenli değer
const DELAY_MS = 350;

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

function loadJson(p, fallback) {
  try {
    return JSON.parse(fs.readFileSync(p, 'utf8'));
  } catch {
    return fallback;
  }
}

async function searchPexels(query) {
  const url = `https://api.pexels.com/v1/search?query=${encodeURIComponent(query)}&per_page=8&orientation=landscape`;
  const res = await fetch(url, {
    headers: { Authorization: API_KEY },
  });
  if (res.status === 429) {
    throw new Error('RATE_LIMIT');
  }
  if (!res.ok) {
    throw new Error(`HTTP ${res.status}`);
  }
  const data = await res.json();
  return data.photos || [];
}

async function main() {
  const recipes = loadJson(RECIPES_PATH, []);
  const cache = loadJson(CACHE_PATH, {});
  const usedUrls = new Set(Object.values(cache));

  let processed = 0;
  let updated = 0;

  for (let i = 0; i < recipes.length; i++) {
    if (processed >= MAX_PER_RUN) {
      console.log(`Bu çalıştırmalık limit (${MAX_PER_RUN}) tamamlandı. Devam etmek için scripti tekrar çalıştırabilirsin.`);
      break;
    }

    const r = recipes[i];
    const key = String(r.id);
    if (cache[key]) continue;

    processed++;
    const query = `${r.title} food`;

    try {
      const photos = await searchPexels(query);
      const unique = photos.find((p) => p.src?.medium && !usedUrls.has(p.src.medium));
      const picked = unique?.src?.medium || photos[0]?.src?.medium;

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
      if (err.message === 'RATE_LIMIT') {
        console.warn('Pexels saatlik istek limitine ulaşıldı. İlerleme kaydediliyor, 1 saat sonra tekrar çalıştırabilirsin.');
        break;
      }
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
  console.log(`\nTamamlandı! Güncellenen tarif: ${updated}, toplam önbellek: ${Object.keys(cache).length}/${recipes.length}`);
}

main();
