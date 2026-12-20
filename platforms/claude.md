# Anthropic Claude Kurulum Rehberi (Claude Skills, Claude Projects ve Claude Code)

Bu depo Anthropic'in resmi **Agent Skills (`SKILL.md`)** standardına birebir uygun olarak yapılandırılmıştır.

---

## 1. Claude.ai Custom Skill Olarak Yükleme (`.zip` Paketi)

1. Depoda paketleme betiğini çalıştırın (veya GitHub Releases üzerinden hazır `.zip` paketini indirin):
   ```bash
   python scripts/paket_olustur.py
   ```
   Bu komut `dist/siyakat-sayilari-zafer-sik-skill.zip` dosyasını oluşturur (`SKILL.md`, `references/`, `data/`, `scripts/` ve referans tabloları içerir).
2. [claude.ai](https://claude.ai) → **Settings → Capabilities → Skills** bölümüne gidin (**Code Execution and File Creation** açık olmalıdır).
3. **Upload Skill** butonuna tıklayıp `siyakat-sayilari-zafer-sik-skill.zip` dosyasını seçin.
4. Artık Claude'a herhangi bir Osmanlı muhasebe/tahrir belgesi yüklediğinizde Claude otomatik olarak `SKILL.md` ve `references/bitisik-yazim.md` yönergelerini okuyup Python sanal ortamında `scripts/siyakat.py` ile çözüm ve sağlama yapar.

---

## 2. Claude Code (`~/.claude/skills/` ve `CLAUDE.md`)

Claude Code kullanıcıları beceriyi küresel olarak tek komutla ekleyebilir:

```bash
# Windows (PowerShell)
git clone https://github.com/<KULLANICI_ADINIZ>/siyakat-sayilari-zafer-sik.git "$HOME\.claude\skills\siyakat-sayilari-zafer-sik"

# macOS / Linux
git clone https://github.com/<KULLANICI_ADINIZ>/siyakat-sayilari-zafer-sik.git ~/.claude/skills/siyakat-sayilari-zafer-sik
```

Ayrıca depo kökündeki **`CLAUDE.md`** sayesinde bu klasörde açılan her Claude Code oturumu beceriyi otomatik tanır.

---

## 3. Claude Projects

1. Claude.ai üzerinde **Projects → New Project** oluşturun (`Siyakat Sayıları - Zafer Şık`).
2. **Project Instructions** alanına [`platforms/SYSTEM_PROMPT_TR.md`](SYSTEM_PROMPT_TR.md) içeriğini yapıştırın.
3. **Project Knowledge** kısmına `references/bitisik-yazim.md`, `references/algoritma.md`, `data/isaretler.json`, `scripts/siyakat.py` ve `assets/tablo/*.png` görsellerini ekleyin.
