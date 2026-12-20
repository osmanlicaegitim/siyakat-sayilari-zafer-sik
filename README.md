# 🖋️ Siyakat Sayıları – Zafer Şık
### Osmanlı Arşivlerindeki Siyakat Rakamları Çözüm Algoritması, Veri Seti ve Evrensel Yapay Zekâ Becerisi (AI Skill)

[![Platformlar](https://img.shields.io/badge/AI_Skill-Gemini_%7C_ChatGPT_%7C_OpenAI_%7C_Claude_%7C_Grok-5e0b15?style=for-the-badge)](#desteklenen-yapay-zekâ-platformları-ve-hızlı-kurulum)
[![Görsel Veri](https://img.shields.io/badge/Siyakat_İşareti-101_PNG-d4af37?style=for-the-badge)](references/isaret-katalogu.md)
[![Altın Örnek](https://img.shields.io/badge/Doğrulanmış_Örnek-1524_Sayı-1b5e20?style=for-the-badge)](data/ornekler.json)

**Siyakat Sayıları – Zafer Şık**, Osmanlı arşiv belgelerinde (maliye, tahrir, muhasebe, rûznâmçe, vakıf, tereke ve gümrük defterlerinde) kullanılan **siyakat rakamlarını** belirli bir matematiksel ve paleografik mantık çerçevesinde okumak, çözmek, doğrulamak ve yazmak amacıyla **Zafer Şık** (*Osmanlıca Akademi*) tarafından geliştirilen mobil/masaüstü uygulamanın tüm algoritmasını, 101 görsel işaret kataloğunu ve doğrulama araçlarını yapay zekâ asistanlarına (**Google Gemini, OpenAI, ChatGPT, Claude, Grok** vb.) kazandıran evrensel **AI Skill** paketidir.

---

## ⚠️ Çok Önemli Paleografik Esas: Müstakil (Uygulama) vs. Bitişik (Arşiv) Yazım

Eğitim uygulamasında her siyakat işareti, öğrenme netliği sağlamak üzere **müstakil (tek tek, ayrı)** gösterilmiştir. **Fakat gerçek Osmanlı arşiv belgelerinde divan ve maliye kâtipleri kalemi kâğıttan kaldırmadan hızla yazdıkları için rakamları çoğu zaman ufak bir bağlantı çizgisi (vasl) ile birbirine bitiştirerek yazarlar.**

Bu beceri (skill), yapay zekâ modellerinin arşiv belgelerini okurken düşebileceği en büyük hatayı — **aradaki ufak bağlantı çizgisini `6` (*sitte*) veya `1` (*vâhid*) rakamı sanmayı ya da bitişik zinciri tek bir sembol zannetmeyi** — özel bir bölütleme (segmentasyon) rehberi ve gramer denetleyicisiyle önler:

- 📄 **Detaylı Rehber:** [`references/bitisik-yazim.md`](references/bitisik-yazim.md)

### Uygulama Görsellerinden Müstakil ➔ Bitişik Karşılaştırması
![Müstakil ve Bitişik Siyakat Örnekleri](assets/tablo/bitisik-ornekler.png)

### Örnek (`125.125` = `100 + 5 + 20000 + 100 + 5 + 20`, sağdan sola)
- **Uygulamadaki Müstakil Yazım:**
  ![125.125 Müstakil](assets/tablo/ornek_125125_mustakil.png)
- **Arşiv Usulü İnce Çizgiyle Bitiştirilmiş Simülasyon:**
  ![125.125 Bitişik](assets/tablo/ornek_125125_bitisik.png)

### Arşivde Yazım Eğikliği Varyantları (`2 ↔ 8` ve `60 ↔ 80`)
Gerçek arşiv belgelerinde hızlı ve eğik yazım sebebiyle **`2`** (*isnân*) `8`'e, keşîde altında basık yazılan **`60`** (*sittûn*) ise `80`'e benzeyebilir. Gerçek belge kesitleriyle hazırlanan karşılaştırma levhası ve `335.765 + 4.767 = 340.532` yekûn sağlaması beceriye dâhil edilmiştir:

![Arşivde Yazım Eğikliği Varyantları](assets/tablo/egik-yazim-varyantlari.png)

---

## 📊 Siyakat Rakamları Referans Levhaları

### 1. Temel İşaretler (`1` – `900.000`)
![Siyakat Temel İşaretler Tablosu](assets/tablo/siyakat-tablosu-temel.png)

### 2. Büyük İşaretler (`merre mie elf`, Milyon–On Milyar Bitişik Formlar ve Varyantlar)
![Siyakat Büyük İşaretler Tablosu](assets/tablo/siyakat-tablosu-buyuk.png)

---

## 🧮 Siyakat Sayı Mantığı (Özet Kurallar)

1. **Sağdan Sola Yazım:** Siyakat sağdan sola yazılır ve okunur. Dizilerde **1. eleman en sağdaki işarettir.**
2. **Üçlü Grup İçi Sıra (`YÜZLER → BİRLER → ONLAR`):**
   Arapça sayı kuruluşuna uygun olarak her üç haneli grupta önce **Yüzler**, sonra **Birler**, en son **Onlar** yazılır:
   - `125` ➔ `100 + 5 + 20` (*mie ve hamse ve ışrûn*)
   - `347` ➔ `300 + 7 + 40`
3. **Binler Grubu (`elf` Kuyruğu):**
   Binler grubunun **en son (en sol) işareti**, ucuna *elf* kuyruğu bitişmiş **bin formuna (`×1000`)** dönüşür ve gruptaki önceki işaretlerle birlikte `×1000` değer alır:
   - `125.000` ➔ `100 + 5 + 20000` = `(100 + 5 + 20) × 1000`
   - `125.125` ➔ `100 + 5 + 20000 + 100 + 5 + 20`
   - **Özel İstisna (`101.000, 201.000 … 901.000`):** `100 + 1000` yazımı `100.000` (*mie elf*) ile karışacağından **`100 + 1 + 1000`** (*mie + vâhid + elf*) şeklinde yazılır.
4. **Milyonlar ve Milyarlar (`merre mie elf` = `×100.000`):**
   `1.000.000 – 99.999.999.999` aralığındaki sayılar "kaç adet yüz bin" (`sayı ÷ 100.000`) içerdiği yazılıp ardına **`merre mie elf`** getirilerek kurulur:
   - `1.000.000` ➔ `10 + merremieelf`
   - `12.500.000` ➔ `100 + 5 + 20 + merremieelf`
   - `125.000.000` ➔ `1000 + 200 + 50 + merremieelf`
5. **100 Milyar – 999 Trilyon:** Büyük çarpan etiketleriyle (`1000000`, `10000000`, `100000000`, `1000000000`) özyinelemeli olarak çözümlenir. Tam matematiksel kural seti için: [`references/algoritma.md`](references/algoritma.md).

---

## 🤖 Desteklenen Yapay Zekâ Platformları ve Hızlı Kurulum

Bu depo, önde gelen tüm yapay zekâ araçlarının yerel skill/ajan standartlarını aynı anda barındırır:

| Platform | Standart Dosya / Paket | Kurulum Rehberi |
|---|---|---|
| **Google Gemini** (Antigravity, Gemini CLI, Gems, AI Studio) | `SKILL.md`, `GEMINI.md` | [`platforms/gemini.md`](platforms/gemini.md) |
| **OpenAI & ChatGPT** (Custom GPTs, Projects, Codex, API) | `AGENTS.md`, `SKILL.md`, `openai-tools-schema.json` | [`platforms/chatgpt-openai.md`](platforms/chatgpt-openai.md) |
| **Anthropic Claude** (Claude.ai Skills ZIP, Projects, Claude Code) | `SKILL.md`, `CLAUDE.md`, [`dist/siyakat-sayilari-zafer-sik-skill.zip`](dist/siyakat-sayilari-zafer-sik-skill.zip) | [`platforms/claude.md`](platforms/claude.md) |
| **xAI Grok** (Grok Workspaces / Projects, xAI API) | `SYSTEM_PROMPT_TR.md`, `openai-tools-schema.json` | [`platforms/grok.md`](platforms/grok.md) |
| **Evrensel Kopyala-Yapıştır İstem** (Tüm Web Sohbet Arayüzleri) | Türkçe & İngilizce hazır istem | [`platforms/SYSTEM_PROMPT_TR.md`](platforms/SYSTEM_PROMPT_TR.md) · [`EN`](platforms/SYSTEM_PROMPT_EN.md) |

### Tek Komutla CLI Ajanlarına (Gemini / Claude Code / Codex) Ekleme

```bash
# Google Gemini / Antigravity
git clone https://github.com/osmanlicaegitim/siyakat-sayilari-zafer-sik.git ~/.gemini/skills/siyakat-sayilari-zafer-sik

# Anthropic Claude Code
git clone https://github.com/osmanlicaegitim/siyakat-sayilari-zafer-sik.git ~/.claude/skills/siyakat-sayilari-zafer-sik

# OpenAI Codex
git clone https://github.com/osmanlicaegitim/siyakat-sayilari-zafer-sik.git ~/.codex/skills/siyakat-sayilari-zafer-sik
```

---

## 💻 Komut Satırı Araçları (Python & JavaScript)

Hiçbir dış kütüphane gerektirmeden (saf Python 3.8+ veya Node.js ile) çalışır:

```bash
# 1) Sayıyı Siyakat işaret dizisine çevirme
python scripts/siyakat.py yaz 125125

# 2) Arşivden sağdan sola okunan Siyakat dizisini sayıya çözme ve gramer denetimi
python scripts/siyakat.py coz "100 5 20000 100 5 20"
python scripts/siyakat.py coz "10 + merremieelf"

# 3) Orijinal Dart uygulamasından üretilen 1524 altın örnekle doğrulama testi
python scripts/siyakat.py test
node scripts/siyakat.js test

# 4) Görsel PNG üretimi (müstakil veya arşiv usulü ufak çizgiyle bitişik) — Pillow gerektirir
python scripts/siyakat_ciz.py 125125 --etiket -o siyakat_125125.png
python scripts/siyakat_ciz.py 125125 --bitisik -o siyakat_125125_bitisik.png
```

---

## 📁 Depo Yapısı

```text
siyakat-sayilari-zafer-sik/
├── SKILL.md                          # Evrensel AI Skill tanımı (Claude, Gemini, Antigravity, Codex)
├── AGENTS.md                         # OpenAI Codex, Cursor, Copilot ajan yönergesi
├── CLAUDE.md                         # Claude Code doğrudan proje yönergesi
├── GEMINI.md                         # Gemini CLI doğrudan proje yönergesi
├── references/
│   ├── bitisik-yazim.md              # Arşivde ufak çizgiyle bitişik yazım ve bölütleme rehberi
│   ├── algoritma.md                  # Sayı ⇄ Siyakat dönüşüm kuralları ve matematiksel model
│   ├── okuma-proseduru.md            # Belge görüntüsünden adım adım okuma ve yekûn sağlaması
│   └── isaret-katalogu.md            # 101 siyakat işaretinin görselli tam kataloğu
├── data/
│   ├── isaretler.json                # 101 işaretin değer, sınıf, Arapça köken ve görev verisi
│   ├── ornekler.json                 # Orijinal Flutter/Dart kodundan üretilmiş 1524 altın örnek
│   └── ornekler.csv                  # Excel / tablo uyumlu örnek veri seti
├── assets/
│   ├── sayilar/                      # 101 adet siyakat işareti görseli (1.png .. merremieelf.png)
│   └── tablo/                        # Yapay zekâ görsel eşleştirmesi için toplu referans levhaları
├── scripts/
│   ├── siyakat.py                    # Bağımlılıksız Python çevirici, çözümleyici ve gramer denetçisi
│   ├── siyakat.js                    # Bağımlılıksız JavaScript / Node.js portu
│   ├── siyakat_ciz.py                # Müstakil ve bitişik PNG görsel üretici
│   ├── tablo_olustur.py              # Referans levhalarını oluşturan betik
│   ├── veri_olustur.py               # JSON/CSV/Markdown katalog üretici betik
│   └── paket_olustur.py              # Claude/ChatGPT için taşınabilir .zip skill paketi üretici
├── platforms/                        # Gemini, ChatGPT/OpenAI, Claude, Grok kurulum & sistem istemleri
├── kaynak-uygulama/                  # Zafer Şık'ın orijinal Flutter uygulama kaynak kodu (main.dart)
└── dist/
    └── siyakat-sayilari-zafer-sik-skill.zip  # Claude Skills / ChatGPT'ye doğrudan yüklenebilir paket
```

---

## 👤 Geliştirici Hakkında — Zafer Şık

**Zafer Şık** — *Osmanlı Arşivi Uzmanı, Osmanlıca Akademi Kurucusu.*  
Osmanlı paleografyası, Siyakat, Rika ve Divânî hatları üzerine akademik çalışmalar yürütmekte; arşiv mirasını dijital araçlar ve yapay zekâ teknolojileriyle araştırmacıların ve yeni nesillerin istifadesine sunmaktadır.

- 🎓 **DergiPark Akademik Sayfası:** [dergipark.org.tr/tr/pub/@zafersik](https://dergipark.org.tr/tr/pub/@zafersik)
- ▶️ **YouTube – Zafer Şık:** [youtube.com/@ZAFERSIK](https://www.youtube.com/@ZAFERSIK)
- ▶️ **YouTube – Osmanlıca Akademi:** [youtube.com/@OsmanlicaAkademi](https://www.youtube.com/@OsmanlicaAkademi)
