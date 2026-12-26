/**
 * data-analyst/data/recipes_with_calories.json içindeki yeni tarifleri
 * frontend-ai/data/recipes.json dosyasının sonuna ekler.
 *
 * Kullanım (proje kökünden):
 *   node frontend-ai/scripts/sync-recipes.js
 *
 * - Harmanla'daki tarif sırası kaynaktakiyle aynıdır (id = sıra numarası).
 *   Bu yüzden yalnızca kaynakta fazladan olan kayıtlar eklenir, mevcut kayıtlar
 *   hiç değiştirilmez (favoriler, notlar ve plan id ile tutulduğu için).
 * - Kaynaktaki ilk kayıtların başlığı Harmanla'dakiyle uyuşmuyorsa (kaynakta
 *   sıra değişmişse) hiçbir şey yazmadan hata verir.
 */

const fs = require('fs');
const path = require('path');

const ROOT = path.join(__dirname, '..', '..');
const SOURCE_PATH = path.join(ROOT, 'data-analyst', 'data', 'recipes_with_calories.json');
const TARGET_PATH = path.join(ROOT, 'frontend-ai', 'data', 'recipes.json');

const RATINGS = [4.5, 4.6, 4.7, 4.8, 4.9, 5];
const NO_METHOD_TIP = 'Malzemeleri önceden hazırlayıp sırayla eklemek lezzeti ve kıvamı korur.';

const capitalize = (s) => s.charAt(0).toLocaleUpperCase('tr-TR') + s.slice(1);

// "2", "0.5", "1,5" -> sayı; "az", "yeteri kadar" gibi ölçüsüz değerler -> 0 (arayüz 0'ı göstermez)
function toAmount(value) {
  if (typeof value === 'number') return value;
  const s = String(value ?? '').trim().replace(',', '.');
  return /^\d+(\.\d+)?$/.test(s) ? Number(s) : 0;
}

// Arayüz tarif görseli göstermiyor (kartlar fotoğrafsız); alan yine de dolu olsun diye
// her kategorinin mevcut veride en sık kullanılan görseli verilir.
function categoryImages(recipes) {
  const counts = {};
  for (const r of recipes) {
    counts[r.category] ??= {};
    counts[r.category][r.image] = (counts[r.category][r.image] || 0) + 1;
  }
  const result = {};
  for (const [cat, imgs] of Object.entries(counts)) {
    result[cat] = Object.entries(imgs).sort((a, b) => b[1] - a[1])[0][0];
  }
  return result;
}

function toHarmanla(src, index, images, fallbackImage) {
  const method = (src.pisirme_yontemi || '').trim();
  const category = src.kategori;
  const servings = src.porsiyon_sayisi;
  return {
    id: index + 1,
    title: src.tarif_adi,
    category,
    categoryLabel: capitalize(category),
    description: `${method ? `${capitalize(method)} yöntemiyle ` : ''}${servings} kişilik, ${src.zorluk} seviye ${category} tarifi.`,
    image: images[category] || fallbackImage,
    time: (src.hazirlik_suresi_dk || 0) + (src.pisirme_suresi_dk || 0),
    prepTime: src.hazirlik_suresi_dk,
    cookTime: src.pisirme_suresi_dk,
    calories: Math.round(src.porsiyon_basi_kalori_kcal),
    protein: Math.round(src.porsiyon_basi_protein_g),
    carbs: Math.round(src.porsiyon_basi_karbonhidrat_g),
    fat: Math.round(src.porsiyon_basi_yag_g),
    difficulty: capitalize(src.zorluk),
    rating: RATINGS[index % RATINGS.length],
    servings,
    ingredients: src.malzemeler.map((m) => ({ name: m.isim, amount: toAmount(m.miktar), unit: m.birim || '' })),
    steps: src.yapilis_adimlari,
    chefTip: method
      ? `En iyi sonuç için ${method} yönteminde belirtilen süreye sadık kal ve malzemeleri oda sıcaklığında kullan.`
      : NO_METHOD_TIP,
  };
}

function main() {
  const source = JSON.parse(fs.readFileSync(SOURCE_PATH, 'utf8'));
  const target = JSON.parse(fs.readFileSync(TARGET_PATH, 'utf8'));

  const mismatch = target.findIndex((r, i) => !source[i] || source[i].tarif_adi !== r.title);
  if (mismatch !== -1) {
    console.error(`HATA: ${mismatch + 1}. tarif uyuşmuyor (Harmanla: "${target[mismatch].title}", kaynak: "${source[mismatch]?.tarif_adi}").`);
    console.error('Kaynakta sıra değişmiş olabilir; dosya değiştirilmedi.');
    process.exit(1);
  }

  const added = source.slice(target.length);
  if (added.length === 0) {
    console.log(`Yeni tarif yok (${target.length} tarif).`);
    return;
  }

  const images = categoryImages(target);
  const fallbackImage = target[0].image;
  const next = target.concat(added.map((src, i) => toHarmanla(src, target.length + i, images, fallbackImage)));
  fs.writeFileSync(TARGET_PATH, JSON.stringify(next));
  console.log(`${added.length} tarif eklendi: ${target.length} -> ${next.length}.`);
}

main();
