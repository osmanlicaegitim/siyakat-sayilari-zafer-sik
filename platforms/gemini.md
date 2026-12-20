# Google Gemini Kurulum Rehberi (Antigravity, Gemini CLI, Gems ve AI Studio)

Bu beceri Google'ın tüm Gemini ekosisteminde doğrudan çalışacak biçimde hazırlanmıştır.

---

## 1. Google Antigravity ve Gemini CLI (Doğrudan Skill Olarak)

Depoda kök dizinde hem **`SKILL.md`** hem de **`GEMINI.md`** yer alır.

### Küresel (Global) Skill Olarak Yükleme
Depoyu Antigravity veya Gemini beceri klasörünüze klonlayın:

```bash
# Windows (PowerShell)
git clone https://github.com/<KULLANICI_ADINIZ>/siyakat-sayilari-zafer-sik.git "$HOME\.gemini\skills\siyakat-sayilari-zafer-sik"

# macOS / Linux
git clone https://github.com/<KULLANICI_ADINIZ>/siyakat-sayilari-zafer-sik.git ~/.gemini/skills/siyakat-sayilari-zafer-sik
```

Artık sohbette bir Osmanlı arşiv belgesi yükleyip *"Bu defterdeki siyakat rakamlarını çöz"* veya *"125.125 sayısını siyakatla göster"* dediğinizde Gemini otomatik olarak `SKILL.md`, `references/bitisik-yazim.md` ve `scripts/siyakat.py` araçlarını devreye alır.

---

## 2. Gemini Gems (gemini.google.com)

1. [gemini.google.com](https://gemini.google.com) adresinde **Gem Yöneticisi → Yeni Gem** ekranını açın.
2. **Ad:** `Siyakat Sayıları - Zafer Şık`
3. **Talimatlar (Instructions):** [`platforms/SYSTEM_PROMPT_TR.md`](SYSTEM_PROMPT_TR.md) dosyasındaki sistem istemini yapıştırın.
4. **Bilgi (Knowledge / Dosyalar)** kısmına şu dosyaları yükleyin:
   - `assets/tablo/siyakat-tablosu-temel.png`
   - `assets/tablo/siyakat-tablosu-buyuk.png`
   - `assets/tablo/bitisik-ornekler.png`
   - `references/bitisik-yazim.md`
   - `references/algoritma.md`
   - `data/isaretler.json`
   - `scripts/siyakat.py`
5. Kaydedin. Belge fotoğrafı yüklediğinizde Gem, referans tablolarla görsel eşleştirme yapıp bitişik yazım kurallarına göre rakamları çözecektir.

---

## 3. Google AI Studio & Gemini API

- **System Instructions:** `platforms/SYSTEM_PROMPT_TR.md` içeriğini verin.
- **Code Execution (Kod Yürütme):** Açık tutun ve konuşma bağlamına `scripts/siyakat.py` ile `assets/tablo/*.png` görsellerini ekleyin. Gemini çok modlu (multimodal) görüş yeteneğiyle önce bitişik rakamları bölütler, ardından Python yürütücüsünde `siyakat_coz(...)` çağırarak kanonik sağlamasını yapar.
