/**
 * Siyakat Sayıları - Zafer Şık
 * JavaScript (Node.js / tarayıcı) portu. Bağımlılık yoktur.
 *
 *   node scripts/siyakat.js yaz 125125
 *   node scripts/siyakat.js coz 100 5 20000 100 5 20
 *   node scripts/siyakat.js test
 *
 * "dizi": yazım sırası; ilk eleman EN SAĞDAKİ işarettir (sağdan sola).
 * Algoritma, Flutter uygulamasındaki SiyakatLogic sınıfının birebir karşılığıdır.
 */
'use strict';

const MERREMIEELF = 'merremieelf';
const MME = 100000;
const BUYUK_ETIKETLER = { '1000000': 1e6, '10000000': 1e7, '100000000': 1e8, '1000000000': 1e9 };
const r19 = [1, 2, 3, 4, 5, 6, 7, 8, 9];
const BIRLER = new Set(r19);
const ONLAR = new Set(r19.map((k) => k * 10));
const YUZLER = new Set(r19.map((k) => k * 100));
const BIN_FORMLARI = new Set([...BIRLER, ...ONLAR, ...YUZLER].map((k) => k * 1000));

function trOku(n) {
  if (n === 0) return 'Sıfır';
  const b = ['', 'Bir', 'İki', 'Üç', 'Dört', 'Beş', 'Altı', 'Yedi', 'Sekiz', 'Dokuz'];
  const o = ['', 'On', 'Yirmi', 'Otuz', 'Kırk', 'Elli', 'Altmış', 'Yetmiş', 'Seksen', 'Doksan'];
  const s = ['', 'Bin', 'Milyon', 'Milyar', 'Trilyon', 'Katrilyon'];
  let res = '', step = 0, temp = n;
  while (temp > 0) {
    const g = temp % 1000;
    if (g > 0) {
      const h = Math.floor(g / 100), t = Math.floor((g % 100) / 10), u = g % 10;
      let gr = '';
      if (h > 0) gr += (h === 1 ? '' : b[h]) + 'Yüz ';
      if (t > 0) gr += o[t] + ' ';
      if (u > 0 && !(step === 1 && g === 1)) gr += b[u] + ' ';
      res = `${gr}${s[step]} ${res}`;
    }
    temp = Math.floor(temp / 1000);
    step++;
  }
  return res.trim();
}

function hutMotoru(deger, carpan) {
  const res = [];
  const h = Math.floor(deger / 100), rem = deger % 100, u = rem % 10, t = Math.floor(rem / 10);
  if (h > 0) res.push(h * 100);
  if (u > 0) res.push(u);
  if (t > 0) res.push(t * 10);
  if (res.length && carpan > 1) {
    if (carpan === 1000 && h > 0 && t === 0 && u === 1) res.push(carpan); // 101 bin özel durumu
    else res[res.length - 1] *= carpan;
  }
  return res.map(String);
}

function temelTahlil(num) {
  const seg = [];
  const bin = Math.floor(num / 1000), bir = num % 1000;
  if (bin > 0) seg.push(...hutMotoru(bin, 1000));
  if (bir > 0) seg.push(...hutMotoru(bir, 1));
  return seg;
}

function siyakatParcala(n) {
  if (!Number.isSafeInteger(n) || n < 0) throw new Error('Geçersiz sayı');
  if (n === 0) return [];
  let bolen = 1, etiket = '';
  if (n >= 1e14) { bolen = 1e9; etiket = '1000000000'; }
  else if (n >= 1e13) { bolen = 1e8; etiket = '100000000'; }
  else if (n >= 1e12) { bolen = 1e7; etiket = '10000000'; }
  else if (n >= 1e11) { bolen = 1e6; etiket = '1000000'; }
  if (bolen > 1) {
    const q = Math.floor(n / bolen), r = n % bolen;
    const dizi = [...temelTahlil(q), etiket];
    if (r > 0) dizi.push(...siyakatParcala(r));
    return dizi;
  }
  if (n >= 1e6) {
    const q = Math.floor(n / MME), r = n % MME;
    const dizi = [...temelTahlil(q), MERREMIEELF];
    if (r > 0) dizi.push(...temelTahlil(r));
    return dizi;
  }
  return temelTahlil(n);
}

function normallestir(x) {
  let s = String(x).trim().toLowerCase().replace('.png', '');
  const es = { 'merre mie elf': MERREMIEELF, 'merra mie elf': MERREMIEELF, mme: MERREMIEELF,
    '4 a': '4', '4a': '4', '4_alt': '4' };
  if (es[s]) return es[s];
  s = s.replace(/[.\s,_']/g, '');
  if (s === MERREMIEELF) return s;
  if (es[s]) return es[s];
  if (!/^\d+$/.test(s)) throw new Error(`Tanınmayan Siyakat işareti: ${x}`);
  return String(Number(s));
}

function siyakatCoz(girdi) {
  let isaretler = typeof girdi === 'string'
    ? girdi.replace(/merr[ea] mie elf/g, MERREMIEELF).split(/[\s,+\[\]|;/\-–—]+/).filter(Boolean)
    : [...girdi];
  isaretler = isaretler.map(normallestir);
  const uyarilar = [];
  let toplam = 0, kesim = 0, bekleyen = 0, siniflar = [];
  const sira = { yuz: 0, bir: 1, on: 2 };
  const sinif = (v) => (YUZLER.has(v) ? 'yuz' : BIRLER.has(v) ? 'bir' : ONLAR.has(v) ? 'on' : '?');
  isaretler.forEach((s, i) => {
    const konum = `${i + 1}. işaret (${s})`;
    if (s === MERREMIEELF) {
      kesim = kesim + bekleyen === 0 ? MME : (kesim + bekleyen) * MME;
      toplam += kesim; kesim = bekleyen = 0; siniflar = [];
      return;
    }
    const v = Number(s);
    if (BIRLER.has(v) || ONLAR.has(v) || YUZLER.has(v)) {
      const c = sinif(v);
      if (siniflar.includes(c)) uyarilar.push(`${konum}: aynı grupta ikinci '${c}' -> yanlış bölütleme olabilir.`);
      else if (siniflar.length && sira[c] < sira[siniflar[siniflar.length - 1]])
        uyarilar.push(`${konum}: grup içi sıra bozuk (YÜZ -> BİR -> ON bekleniyordu).`);
      siniflar.push(c); bekleyen += v;
      return;
    }
    if (BIN_FORMLARI.has(v)) {
      const k = v / 1000;
      kesim += (k === 1 && bekleyen > 0 ? bekleyen : bekleyen + k) * 1000;
      bekleyen = 0; siniflar = [];
      return;
    }
    if (BUYUK_ETIKETLER[s] && kesim + bekleyen >= 100000) {
      kesim = (kesim + bekleyen) * BUYUK_ETIKETLER[s];
      toplam += kesim; kesim = bekleyen = 0; siniflar = [];
      return;
    }
    if (v >= 1e6 && v % MME === 0 && v / MME < 1e6) {
      uyarilar.push(`${konum}: bitişik büyük form = ${temelTahlil(v / MME).join(' + ')} + merre mie elf.`);
      kesim = (kesim + bekleyen + v / MME) * MME;
      toplam += kesim; kesim = bekleyen = 0; siniflar = [];
      return;
    }
    throw new Error(`${konum}: tanımsız işaret`);
  });
  const sayi = toplam + kesim + bekleyen;
  const kanonik = siyakatParcala(sayi);
  const kanonikMi = kanonik.join() === isaretler.join();
  if (!kanonikMi) uyarilar.push(`Kanonik yazımdan farklı. Kanonik: ${kanonik.join(' + ')}`);
  return { sayi, okunus: trOku(sayi), girilenDizi: isaretler, kanonikDizi: kanonik, kanonikMi, uyarilar };
}

module.exports = { trOku, siyakatParcala, siyakatCoz, normallestir };

if (require.main === module) {
  const [komut, ...args] = process.argv.slice(2);
  if (komut === 'yaz') {
    for (const a of args) {
      const n = Number(a.replace(/\D/g, ''));
      console.log(JSON.stringify({ sayi: n, okunus: trOku(n), dizi_sagdan_sola: siyakatParcala(n) }, null, 2));
    }
  } else if (komut === 'coz') {
    console.log(JSON.stringify(siyakatCoz(args.join(' ')), null, 2));
  } else if (komut === 'test') {
    const path = require('path');
    const veri = JSON.parse(require('fs').readFileSync(path.join(__dirname, '..', 'data', 'ornekler.json'), 'utf8'));
    let hata = 0;
    for (const o of veri.ornekler) {
      const n = Number(o.sayi);
      if (siyakatParcala(n).join() !== o.siyakat.join()) { hata++; console.log('PARCALA', n); }
      if (trOku(n) !== o.okunus) { hata++; console.log('OKUNUS', n); }
      const c = siyakatCoz(o.siyakat);
      if (c.sayi !== n || !c.kanonikMi) { hata++; console.log('COZ', n, c.sayi); }
    }
    console.log(`${veri.adet} altın örnek denendi, hata: ${hata}`);
    process.exit(hata ? 1 : 0);
  } else {
    console.log('Kullanım: node scripts/siyakat.js (yaz <sayı> | coz <işaretler...> | test)');
  }
}
