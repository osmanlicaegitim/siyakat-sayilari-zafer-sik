---
name: siyakat-sayilari-zafer-sik
description: >-
  Osmanlı arşiv belgelerindeki (defter, muhasebe, tahrir, maliye, vakıf, tereke kayıtları) SİYAKAT
  rakamlarını okur, çözer ve yazar. Zafer Şık'ın "Siyakat Sayıları" uygulamasının algoritması,
  101 işaret görseli, 1524 doğrulanmış örnek ve Python/JS çözümleyicisiyle çalışır. Uygulamada
  müstakil gösterilen işaretlerin arşivde ince bir bağlantı çizgisiyle BİTİŞİK yazılmasını
  (bölütleme/segmentasyon) özellikle ele alır. Use when the user asks to read, transcribe, decode,
  convert or verify Ottoman siyakat (siyāqat) numerals/numbers in archive images or defters,
  convert a number to siyakat, or explain siyakat number rules ("siyakat", "siyâkat rakamı",
  "defter rakamı", "merre mie elf", "Osmanlı muhasebe rakamları").
license: Tüm hakları mahfuzdur. Ayrıntı için README.md / LICENSE.md
metadata:
  author: Zafer Şık (Osmanlıca Akademi)
  version: "1.1.0"
  language: tr
---

# Siyakat Sayıları – Zafer Şık

Bu beceri (skill), Osmanlı arşivlerinde kullanılan **siyakat rakamlarını** çözmek için Zafer Şık'ın
"Siyakat Sayıları" uygulamasındaki mantığı yapay zekâ asistanlarına aktarır.

## Dosya haritası (bu `SKILL.md` dosyasının bulunduğu klasöre göre `../../` eklenti kökündedir)

| Yol | İçerik |
|---|---|
| [`../../references/algoritma.md`](../../references/algoritma.md) | Sayı ⇄ siyakat dönüşüm kurallarının tam açıklaması (uygulamanın algoritması) |
| [`../../references/bitisik-yazim.md`](../../references/bitisik-yazim.md) | **Arşivde bitişik (ufak çizgiyle bağlanmış) yazılan rakamları ayırma rehberi — mutlaka okuyun** |
| [`../../references/okuma-proseduru.md`](../../references/okuma-proseduru.md) | Bir belge görüntüsünden adım adım okuma, yekûn sağlaması ve raporlama yöntemi |
| [`../../references/isaret-katalogu.md`](../../references/isaret-katalogu.md) | 101 işaretin görselli kataloğu |
| `../../assets/tablo/siyakat-tablosu-temel.png` | 1 – 900.000 arası bütün temel işaretlerin etiketli tablosu (görsel karşılaştırma için) |
| `../../assets/tablo/siyakat-tablosu-buyuk.png` | Milyon ve üstü (bitişik) formlar, merre mie elf, 4 varyantı |
| `../../assets/tablo/bitisik-ornekler.png` | Müstakil (uygulama) ➔ bitişik (arşiv) karşılaştırma levhası |
| `../../assets/tablo/egik-yazim-varyantlari.png` | Arşivde yazım eğikliği varyantları: `2 ↔ 8` ve `60 ↔ 80` karşılaştırması |
| `../../assets/arsiv-varyantlari/*.png` | Gerçek arşiv belgelerinden kesilmiş eğik/kısa el yazısı varyantları (`2`, `60`) |
| `../../assets/sayilar/*.png` | Uygulamanın tek tek işaret görselleri (`<değer>.png`) |
| `../../data/isaretler.json` | İşaret kataloğu (değer, sınıf, Arapça kaynak kelime, görev, bileşim) |
| `../../data/ornekler.json` / `.csv` | Orijinal Dart algoritmasından üretilmiş 1524 altın örnek |
| `../../scripts/siyakat.py` | Bağımlılıksız Python: `yaz` (sayı→siyakat), `coz` (siyakat→sayı + gramer denetimi), `test` |
| `../../scripts/siyakat.js` | Aynı mantığın JavaScript portu |
| `../../scripts/siyakat_ciz.py` | Siyakat yazımını PNG olarak çizer (`--bitisik` ile bağlantılı simülasyon) |

## Temel kurallar (özet)

1. **Yön:** Siyakat **sağdan sola** yazılır. Bu beceride "dizi" daima yazım sırasıdır: **ilk eleman en sağdaki işarettir.**
2. **Grup içi sıra (Arapça sayı okuyuşu):** Üç haneli her grup **YÜZLER → BİRLER → ONLAR** sırasıyla yazılır.
   `125 = 100 + 5 + 20` ("mie ve hamse ve ışrûn"). Sıfır olan basamak yazılmaz.
3. **Bin (elf):** Binler grubunun **son işareti**, "elf" kuyruğu bitişmiş **bin formu** olarak yazılır ve o gruptaki
   önceki işaretlerle birlikte ×1000 eder: `125.000 = 100 + 5 + 20000` → `(100+5+20)×1000`.
   - İstisna: `101, 201 … 901` bin → `100 + 1 + 1000` (yüz + bir + elf).
4. **Merre mie elf (×100.000):** `1.000.000 – 99.999.999.999` arası sayılar, "kaç tane yüz bin" olduğu
   (`q = sayı ÷ 100.000`) yazılıp ardına **merre mie elf** getirilerek yazılır; kalan (`< 100.000`) sonra gelir.
   `1.000.000 = 10 + merremieelf` · `12.500.000 = 100 + 5 + 20 + merremieelf` ·
   `125.000.000 = 1000 + 200 + 50 + merremieelf`.
   Merre mie elf, kendisinden önceki **kesimin tamamını (binler dahil)** çarpar.
5. **≥ 100 milyar:** Uygulama, büyük çarpan etiketleri kullanır (`1000000`, `10000000`, `100000000`, `1000000000`);
   önceki kesim (`100.000 – 999.999`) etiketle çarpılır, kalan yine bu kurallarla yazılır.
6. **Müstakil ⇄ bitişik:** Uygulamada her işaret **ayrı (müstakil)** gösterilir. **Arşivde ise işaretler
   çoğunlukla ufak bir bağlantı çizgisiyle birbirine bitiştirilir**; tek kalem hareketiyle yazılmış bir zincir,
   birden fazla işaretten oluşur. Uygulamanın kendi milyon görselleri (`1000000.png` = `10` + `merremieelf`
   bitişik) bunun örneğidir. Okumadan önce mutlaka [`../../references/bitisik-yazim.md`](../../references/bitisik-yazim.md) uygulanmalıdır.

## Çalışma akışı

### A) Belge görüntüsünden siyakat okuma
1. `../../references/okuma-proseduru.md` ve `../../references/bitisik-yazim.md` dosyalarını okuyun.
2. Görsel karşılaştırma için `../../assets/tablo/siyakat-tablosu-temel.png`, `siyakat-tablosu-buyuk.png` ve `bitisik-ornekler.png` levhalarına bakın.
3. Rakam zincirini **sağdan sola** izleyin; ince bağlantı çizgilerinden **bölütleyin**; her parçayı bir işarete eşleyin.
4. Diziyi Python betiğiyle doğrulayın (`SKILL.md` klasörünün iki üst dizinindeki `scripts/siyakat.py`):
   `python "<PLUGIN_ROOT>/scripts/siyakat.py" coz "100 5 20000 100 5 20"`
5. `kanonik_mi: false` veya uyarı varsa bölütlemeyi yeniden gözden geçirin (bağlantı çizgisi `6` veya `1` sanılmış ya da `20`/`20000` gibi iki parçalı tek işaret bölünmüş olabilir). Varsa defterdeki **yekûn (toplam)** satırıyla sağlama yapın.

### B) Sayıyı siyakata çevirme ve görsel çizim
- `python "<PLUGIN_ROOT>/scripts/siyakat.py" yaz 125125`
- Görsel PNG üretimi: `python "<PLUGIN_ROOT>/scripts/siyakat_ciz.py" 125125 --etiket -o cikti.png` (müstakil) veya `--bitisik` (arşiv usulü ince çizgiyle bağlantılı simülasyon).

## Kesin uyulacak ilkeler
- Dizi gösterirken yönü her zaman belirtin ("sağdan sola: 100 + 5 + 20").
- **Bağlantı çizgisini rakam saymayın.** Özellikle `6` (kısa yatay çizgi) ve `1` (dik çizgi) bağlantı/kuyruk izleriyle karışır; grup içi sıra kuralı (`YÜZ → BİR → ON`) ile denetleyin.
- **Yazım eğikliği varyantlarını unutmayın:** Eğik arşiv el yazısında `2` (*isnân*) `8` (*semâniye*) ile (`8`'de sola taşan alt kuyruk vardır, `2`'de yoktur), sıkışık/kısa yazılan `60` (*sittûn*) ise `80` (*semânûn*) ile (`60`'ta üst-sol yatay kol uzundur) karışabilir. `minhâ + el-bâkî = ana sayı` veya `yekûn` toplamında küçük bir fark çıktığında mutlaka `2 ↔ 8` ve `60 ↔ 80` sağlaması yapın.
- Emin olmadığınız işareti uydurmayın: `?` ile işaretleyin, olası değerleri ve güven düzeyini yazın.
- Kaynak gösterirken: *Zafer Şık, "Siyakat Sayıları" (Osmanlıca Akademi).*
