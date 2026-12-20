# xAI Grok Kurulum Rehberi (Grok Workspaces / Projects ve xAI API)

Bu beceri **xAI Grok** (grok.com / X üzerindeki Grok Workspaces ve xAI API) ile görsel okuma ve kod doğrulamalı çalışacak şekilde hazırlanmıştır.

---

## 1. Grok Workspaces / Projects (grok.com)

1. [grok.com](https://grok.com) üzerinde **Workspaces → Create Workspace** menüsünü açın.
2. **Workspace Adı:** `Siyakat Sayıları - Zafer Şık`
3. **Custom Instructions** kutusuna [`platforms/SYSTEM_PROMPT_TR.md`](SYSTEM_PROMPT_TR.md) dosyasındaki sistem istemini yapıştırın.
4. **Files / Attachments** bölümüne şu dosyaları ekleyin:
   - `assets/tablo/siyakat-tablosu-temel.png`
   - `assets/tablo/siyakat-tablosu-buyuk.png`
   - `assets/tablo/bitisik-ornekler.png`
   - `references/bitisik-yazim.md`
   - `references/algoritma.md`
   - `data/isaretler.json`
   - `scripts/siyakat.py`
5. Grok'a bir arşiv sayfası veya rakam kesiti yüklediğinizde, Grok önce `bitisik-yazim.md` kurallarıyla ufak bağlantı çizgilerini rakam gövdelerinden ayıracak, ardından `siyakat.py` mantığıyla kanonik doğrulama yapacaktır.

---

## 2. xAI Grok API (OpenAI Uyumlu SDK)

xAI API, OpenAI araç şemasıyla birebir uyumludur:
- `system` mesajına `platforms/SYSTEM_PROMPT_TR.md` dosyasını verin.
- `tools` parametresine [`platforms/openai-tools-schema.json`](openai-tools-schema.json) içindeki `siyakat_yaz` ve `siyakat_coz` fonksiyonlarını ekleyin ve çağrıları `scripts/siyakat.py` veya `scripts/siyakat.js` üzerinden yanıtlayın.
