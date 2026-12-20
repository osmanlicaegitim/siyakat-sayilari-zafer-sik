#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Claude.ai Custom Skills, ChatGPT Projects ve diğer yapay zekâ platformlarına
tek tıkla yüklenebilecek taşınabilir skill ZIP paketini üretir.

Çıktı:
    dist/siyakat-sayilari-zafer-sik-skill.zip

Kullanım:
    python scripts/paket_olustur.py
"""
import zipfile
from pathlib import Path

KOK = Path(__file__).resolve().parent.parent
HEDEF = KOK / "dist" / "siyakat-sayilari-zafer-sik-skill.zip"
KOK_KLASOR = "siyakat-sayilari-zafer-sik"

DAHIL = [
    "SKILL.md",
    "AGENTS.md",
    "CLAUDE.md",
    "GEMINI.md",
    "README.md",
    "LICENSE.md",
    "references/algoritma.md",
    "references/bitisik-yazim.md",
    "references/okuma-proseduru.md",
    "references/isaret-katalogu.md",
    "scripts/siyakat.py",
    "scripts/siyakat.js",
    "scripts/siyakat_ciz.py",
    "data/isaretler.json",
    "data/ornekler.json",
    "data/ornekler.csv",
    "platforms/SYSTEM_PROMPT_TR.md",
    "platforms/SYSTEM_PROMPT_EN.md",
    "platforms/openai-tools-schema.json",
    "assets/tablo/siyakat-tablosu-temel.png",
    "assets/tablo/siyakat-tablosu-buyuk.png",
    "assets/tablo/bitisik-ornekler.png",
    "assets/tablo/egik-yazim-varyantlari.png",
    "assets/tablo/ornek_125125_mustakil.png",
    "assets/tablo/ornek_125125_bitisik.png",
]


def main() -> None:
    HEDEF.parent.mkdir(parents=True, exist_ok=True)
    dosyalar = [KOK / y for y in DAHIL if (KOK / y).exists()]
    dosyalar += sorted((KOK / "assets" / "sayilar").glob("*.png"))
    if (KOK / "assets" / "arsiv-varyantlari").exists():
        dosyalar += sorted((KOK / "assets" / "arsiv-varyantlari").glob("*.png"))
    with zipfile.ZipFile(HEDEF, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for d in dosyalar:
            rel = d.relative_to(KOK).as_posix()
            zf.write(d, f"{KOK_KLASOR}/{rel}")
    boyut_mb = HEDEF.stat().st_size / (1024 * 1024)
    print(f"Paket olusturuldu: {HEDEF} ({len(dosyalar)} dosya, {boyut_mb:.2f} MB)")


if __name__ == "__main__":
    main()
