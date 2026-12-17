#!/usr/bin/env node
// Frontend dosya kontrolü (bağımlılık gerektirmez, Node 20+).
//
//   node devops/scripts/check-frontend.mjs [frontend-klasörü]
//
// HATA (CI'ı kırar):
//   - HTML/CSS içinde var olmayan yerel dosyaya bağlantı (src, href, url(...))
//   - JavaScript söz dizimi hatası (node --check)
// UYARI (CI'ı kırmaz):
//   - <!DOCTYPE html>, <html lang>, <title>, viewport meta eksik
//   - alt metni olmayan <img>
import { existsSync, readdirSync, readFileSync, statSync } from 'node:fs';
import { spawnSync } from 'node:child_process';
import path from 'node:path';

const root = path.resolve(process.argv[2] ?? 'frontend');
const inCI = process.env.GITHUB_ACTIONS === 'true';
const errors = [];
const warnings = [];

if (!existsSync(root)) {
  console.log(`${path.relative(process.cwd(), root) || root} klasörü yok, kontrol atlandı.`);
  process.exit(0);
}

function walk(dir) {
  const out = [];
  for (const name of readdirSync(dir)) {
    if (name === 'node_modules' || name.startsWith('.')) continue;
    const full = path.join(dir, name);
    if (statSync(full).isDirectory()) out.push(...walk(full));
    else out.push(full);
  }
  return out;
}

const rel = (f) => path.relative(process.cwd(), f).split(path.sep).join('/');
const lineOf = (text, index) => text.slice(0, index).split('\n').length;

function report(list, file, line, message) {
  list.push({ file: rel(file), line, message });
}

function isExternal(ref) {
  return (
    ref === '' ||
    /^(?:[a-z][a-z0-9+.-]*:|\/\/|#)/i.test(ref) || // http:, https:, mailto:, tel:, data:, javascript:, //cdn, #anchor
    /\{\{|\$\{|<%/.test(ref) // şablon ifadesi
  );
}

function checkRef(file, text, index, ref) {
  ref = ref.trim();
  if (isExternal(ref)) return;
  const clean = decodeURI(ref.split(/[?#]/)[0]);
  if (!clean) return;
  const target = clean.startsWith('/')
    ? path.join(root, clean)
    : path.resolve(path.dirname(file), clean);
  const ok = existsSync(target) && (statSync(target).isFile() || existsSync(path.join(target, 'index.html')));
  if (!ok) report(errors, file, lineOf(text, index), `Bulunamayan dosyaya bağlantı: "${ref}"`);
}

const files = walk(root);
const html = files.filter((f) => f.endsWith('.html'));
const css = files.filter((f) => f.endsWith('.css'));
const js = files.filter((f) => /\.(m?js)$/.test(f));

for (const file of html) {
  const text = readFileSync(file, 'utf8');
  // Yorumları çıkar (yorumdaki bağlantılar kontrol edilmez), satır numarası korunsun diye boşlukla değiştir
  const body = text.replace(/<!--[\s\S]*?-->/g, (m) => m.replace(/[^\n]/g, ' '));

  for (const m of body.matchAll(/\s(?:src|href)\s*=\s*(["'])(.*?)\1/gi)) {
    checkRef(file, body, m.index, m[2]);
  }
  for (const m of body.matchAll(/url\(\s*(["']?)([^"')]+)\1\s*\)/gi)) {
    checkRef(file, body, m.index, m[2]);
  }

  if (!/^\s*<!doctype html>/i.test(body)) report(warnings, file, 1, '<!DOCTYPE html> eksik');
  if (!/<html[^>]*\slang\s*=/i.test(body)) report(warnings, file, 1, '<html lang="tr"> eksik');
  if (!/<title>[^<]+<\/title>/i.test(body)) report(warnings, file, 1, '<title> eksik veya boş');
  if (!/<meta[^>]+name\s*=\s*["']viewport["']/i.test(body)) {
    report(warnings, file, 1, 'viewport meta etiketi eksik (mobil görünüm bozulur)');
  }
  for (const m of body.matchAll(/<img\b[^>]*>/gi)) {
    if (!/\salt\s*=/i.test(m[0])) report(warnings, file, lineOf(body, m.index), '<img> için alt metni eksik');
  }
}

for (const file of css) {
  const text = readFileSync(file, 'utf8').replace(/\/\*[\s\S]*?\*\//g, (m) => m.replace(/[^\n]/g, ' '));
  for (const m of text.matchAll(/url\(\s*(["']?)([^"')]+)\1\s*\)/gi)) {
    checkRef(file, text, m.index, m[2]);
  }
  for (const m of text.matchAll(/@import\s+(["'])(.*?)\1/gi)) {
    checkRef(file, text, m.index, m[2]);
  }
}

for (const file of js) {
  const res = spawnSync(process.execPath, ['--check', file], { encoding: 'utf8' });
  if (res.status !== 0) {
    const msg = (res.stderr || '').trim();
    const lineMatch = msg.match(/:(\d+)\r?\n/);
    const reason = msg.split(/\r?\n/).find((l) => /Error/.test(l)) ?? msg.split(/\r?\n/).pop();
    report(errors, file, lineMatch ? Number(lineMatch[1]) : 1, `JavaScript söz dizimi hatası: ${reason}`);
  }
}

for (const w of warnings) {
  console.log(inCI ? `::warning file=${w.file},line=${w.line}::${w.message}` : `UYARI  ${w.file}:${w.line}  ${w.message}`);
}
for (const e of errors) {
  console.log(inCI ? `::error file=${e.file},line=${e.line}::${e.message}` : `HATA   ${e.file}:${e.line}  ${e.message}`);
}

console.log(
  `\nKontrol edildi: ${html.length} HTML, ${css.length} CSS, ${js.length} JS · ` +
    `${errors.length} hata, ${warnings.length} uyarı`,
);
process.exit(errors.length ? 1 : 0);
