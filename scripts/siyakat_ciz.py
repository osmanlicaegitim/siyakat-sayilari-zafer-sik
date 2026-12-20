#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Bir sayının Siyakat yazımını uygulamadaki görsellerle PNG olarak çizer.

    python scripts/siyakat_ciz.py 125125 -o 125125.png --etiket
    python scripts/siyakat_ciz.py 125125 -o 125125_bitisik.png --bitisik

--bitisik : İşaretleri, arşivdeki gibi ince bir BAĞLANTI ÇİZGİSİYLE birbirine
            ekler (yaklaşık simülasyon). Arşivde kâtipler rakamları çoğu zaman
            tek kalem hareketiyle, ufak bir çizgiyle bitiştirir; bu çıktı bölütleme
            (segmentasyon) alıştırması ve görsel karşılaştırma içindir; gerçek bir
            kâtip elini birebir taklit etmez.
--etiket  : Her işaretin altına değerini yazar (uygulamadaki gibi).

Gerekli: Pillow (pip install pillow)
"""
import argparse
import sys
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFont

sys.path.insert(0, str(Path(__file__).resolve().parent))
from siyakat import GORSEL_KLASORU, siyakat_parcala, tr_oku_duzgun  # noqa: E402

YUKSEKLIK = 110


def _yukle(ad):
    """Uygulamadaki gibi: tuval yüksekliği sabit ölçeklenir (göreceli boyutlar korunur),
    yalnızca yatay boşluklar kırpılır."""
    im = Image.open(GORSEL_KLASORU / f"{ad}.png").convert("RGBA")
    zemin = Image.new("RGBA", im.size, (255, 255, 255, 255))
    zemin.alpha_composite(im)
    im = zemin.convert("L").point(lambda p: 255 if p > 170 else p)
    oran = YUKSEKLIK / im.height
    im = im.resize((max(1, int(im.width * oran)), YUKSEKLIK), Image.LANCZOS)
    kutu = Image.eval(im, lambda p: 255 if p < 128 else 0).getbbox()
    if kutu:
        im = im.crop((kutu[0], 0, kutu[2], YUKSEKLIK))
    return im


def _kenar_noktasi(p, sol=True):
    """Glifin sol (veya sağ) kenarındaki mürekkebin en alt noktası (bağlantı ucu)."""
    px = p.load()
    sutunlar = range(p.width) if sol else range(p.width - 1, -1, -1)
    for x in sutunlar:
        ys = [y for y in range(p.height) if px[x, y] < 128]
        if ys:
            return x, max(ys)
    return (0 if sol else p.width - 1), p.height - 8


def ciz(n, cikti, bitisik=False, etiket=False):
    dizi = siyakat_parcala(n)
    parcalar = [_yukle(d) for d in dizi]
    bosluk = 22 if bitisik else 24
    gen = sum(p.width for p in parcalar) + (len(parcalar) - 1) * bosluk + 40
    alt = 30 if etiket else 0
    img = Image.new("L", (gen, YUKSEKLIK + alt + 30), 255)
    d = ImageDraw.Draw(img)
    ust = 15
    x = gen - 20  # SAĞDAN SOLA
    onceki_uc = None  # bir önceki (sağdaki) glifin sol-alt ucu
    for ad, p in zip(dizi, parcalar):
        x -= p.width
        img.paste(ImageChops.darker(img.crop((x, ust, x + p.width, ust + p.height)), p), (x, ust))
        if etiket:
            d.text((x, ust + YUKSEKLIK + 6), "merre mie elf" if ad == "merremieelf" else ad,
                   fill=90, font=ImageFont.load_default())
        if bitisik and onceki_uc is not None:
            # ince bağlantı çizgisi: sağdaki glifin sol ucundan bu glifin sağ ucuna
            sx, sy = _kenar_noktasi(p, sol=False)
            d.line([onceki_uc, (x + sx, ust + sy)], fill=0, width=3)
        lx, ly = _kenar_noktasi(p, sol=True)
        onceki_uc = (x + lx, ust + ly)
        x -= bosluk
    img.save(cikti)
    return dizi


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("sayi")
    ap.add_argument("-o", "--cikti", default=None)
    ap.add_argument("--bitisik", action="store_true")
    ap.add_argument("--etiket", action="store_true")
    a = ap.parse_args()
    n = int("".join(ch for ch in a.sayi if ch.isdigit()))
    cikti = a.cikti or f"siyakat_{n}{'_bitisik' if a.bitisik else ''}.png"
    dizi = ciz(n, cikti, a.bitisik, a.etiket)
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    print(f"{n:,}".replace(",", "."), "|", tr_oku_duzgun(n), "|", " + ".join(dizi), "->", cikti)


if __name__ == "__main__":
    main()
