# OpenAI & ChatGPT Kurulum Rehberi (Custom GPT, Projects, Codex ve API)

Bu depo **ChatGPT (Custom GPTs & Projects)**, **OpenAI Codex CLI / Web** ve **OpenAI Responses / Chat Completions API** ile tam uyumludur.

---

## 1. ChatGPT Custom GPT veya ChatGPT Projects

1. ChatGPT'de **Explore GPTs → Create** (veya **New Project → Project Instructions**) bölümünü açın.
2. **Name:** `Siyakat Sayıları - Zafer Şık`
3. **Instructions:** [`platforms/SYSTEM_PROMPT_TR.md`](SYSTEM_PROMPT_TR.md) içindeki sistem istemini yapıştırın.
4. **Capabilities:** **Code Interpreter & Data Analysis** özelliğini mutlaka **AÇIK (ON)** işaretleyin (ChatGPT böylece yüklediğiniz belgeyi Python ile kırpıp büyütür ve `siyakat.py` ile matematiksel doğrulama yapar).
5. **Knowledge / Project Files** bölümüne şu dosyaları yükleyin:
   - `scripts/siyakat.py`
   - `data/isaretler.json`
   - `data/ornekler.json`
   - `references/bitisik-yazim.md`
   - `references/algoritma.md`
   - `assets/tablo/siyakat-tablosu-temel.png`
   - `assets/tablo/siyakat-tablosu-buyuk.png`
   - `assets/tablo/bitisik-ornekler.png`
   *(İsterseniz `python scripts/paket_olustur.py` komutuyla üretilen hazır paketi de kullanabilirsiniz.)*

---

## 2. OpenAI Codex (CLI & Bulut Ajanı)

Depo kökünde **`AGENTS.md`** ve **`SKILL.md`** hazır bulunur.
- Codex Skill olarak kurmak için:
  ```bash
  git clone https://github.com/<KULLANICI_ADINIZ>/siyakat-sayilari-zafer-sik.git ~/.codex/skills/siyakat-sayilari-zafer-sik
  ```
- Veya doğrudan bu depo dizininde Codex çalıştırdığınızda `AGENTS.md` otomatik okunur.

---

## 3. OpenAI API (Function Calling / Responses API)

Kendi uygulamanızda `gpt-4.1`, `gpt-5`, `o3` vb. modellerle kullanırken:
- Sistem mesajı olarak `platforms/SYSTEM_PROMPT_TR.md` dosyasını verin.
- Araç (tool) tanımı olarak [`platforms/openai-tools-schema.json`](openai-tools-schema.json) şemasını ekleyin ve arka uçta `scripts/siyakat.py` (`yaz` ve `coz`) veya Node.js için `scripts/siyakat.js` fonksiyonlarına bağlayın.
