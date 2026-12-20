# AGENTS.md — Siyakat Sayıları (Zafer Şık)

Bu depo, Osmanlı arşiv belgelerindeki (maliye, tahrir, muhasebe, vakıf, tereke, rûznâmçe defterleri) **siyakat rakamlarını** okumak, çözmek, doğrulamak ve yazmak için evrensel bir yapay zekâ becerisi (AI Skill) ve veri paketidir. **OpenAI Codex, ChatGPT, Gemini CLI, Google Antigravity, Claude Code, Grok, Cursor ve GitHub Copilot** tarafından doğrudan okunacak şekilde yapılandırılmıştır.

## Temel Başvuru Dosyaları
1. **`SKILL.md`**: Ana beceri tanımı ve çalışma akışı.
2. **`references/bitisik-yazim.md`**: **(ZORUNLU OKUMA)** Uygulamada müstakil (ayrı) gösterilen siyakat rakamlarının arşivde **ufak bir bağlantı çizgisi (vasl) ile bitiştirilerek** yazılması ve bölütleme (segmentasyon) kuralları.
3. **`references/algoritma.md`**: Sayı ⇄ Siyakat dönüşüm algoritması (Zafer Şık'ın Flutter uygulamasındaki `SiyakatLogic` sınıfının tam matematiksel kuralları).
4. **`references/okuma-proseduru.md`**: Arşiv görüntüsünden adım adım okuma, `yekûn` (toplam) sağlaması ve standart rapor şablonu.
5. **`references/isaret-katalogu.md` ve `data/isaretler.json`**: 101 siyakat işaretinin görselleri, Arapça köken kelimeleri ve görevleri.
6. **`assets/tablo/*.png`**: Görsel eşleştirme için toplu referans levhaları (`siyakat-tablosu-temel.png`, `siyakat-tablosu-buyuk.png`, `bitisik-ornekler.png`).

## Hazır Doğrulama Araçları
- **Python (bağımlılıksız):**
  - Sayıyı siyakat dizisine çevir: `python scripts/siyakat.py yaz 125125`
  - Siyakat dizisini sayıya çöz ve grameri denetle: `python scripts/siyakat.py coz "100 5 20000 100 5 20"`
  - 1524 altın örnekle doğrula: `python scripts/siyakat.py test`
- **JavaScript / Node.js (bağımlılıksız):**
  - `node scripts/siyakat.js yaz 125125`
  - `node scripts/siyakat.js coz 100 5 20000 100 5 20`
- **Görsel çizim (Pillow ile):**
  - Müstakil: `python scripts/siyakat_ciz.py 125125 --etiket -o cikti.png`
  - Bitişik simülasyon: `python scripts/siyakat_ciz.py 125125 --bitisik -o cikti_bitisik.png`

## Altın Kurallar
- Siyakat **sağdan sola** yazılır; dizilerde ilk eleman daima **en sağdaki** işarettir.
- Her üçlü grupta sıra **YÜZLER → BİRLER → ONLAR** biçimindedir (`125 = 100 + 5 + 20`).
- Binler grubunun **son işareti** `elf` kuyruklu bin formuna dönüşür (`125.000 = 100 + 5 + 20000`; istisna: `101.000 = 100 + 1 + 1000`).
- `1.000.000 – 99.999.999.999` arası sayılarda `merre mie elf` (`×100.000`) kullanılır (`1.000.000 = 10 + merremieelf`).
- **Arşiv görüntüsü okurken** iki işaret arasındaki ufak bağlantı çizgisini kesinlikle `6` (*sitte*) veya `1` (*vâhid*) rakamı sanmayın; grup içi sıra grameri (`YÜZ → BİR → ON`) ve `siyakat.py coz` ile mutlaka denetleyin.
