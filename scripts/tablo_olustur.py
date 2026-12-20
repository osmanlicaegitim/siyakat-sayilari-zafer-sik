#!/usr/bin/env python3
"""Siyakat rakam görsellerinden etiketli referans tabloları (contact sheet) üretir.

Çıktılar:
  assets/tablo/siyakat-tablosu-temel.png   -> 1 .. 900.000 (algoritmanın ürettiği bütün temel işaretler)
  assets/tablo/siyakat-tablosu-buyuk.png   -> milyon ve üstü işaretler + merre mie elf + 4 varyantı
  assets/tablo/bitisik-ornekler.png        -> müstakil parçalar ile bitişik yazılmış hâllerinin karşılaştırması

Kullanım:  python scripts/tablo_olustur.py
Gerekli:   Pillow  (pip install pillow)
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

KOK = Path(__file__).resolve().parent.parent
SAYILAR = KOK / "assets" / "sayilar"
CIKTI = KOK / "assets" / "tablo"

HUCRE_G, HUCRE_Y, GORSEL_Y = 170, 150, 100
BASLIK_Y, SOL_G = 60, 190


def font(boyut):
    for aday in ("arial.ttf", "DejaVuSans.ttf", "/System/Library/Fonts/Supplemental/Arial.ttf"):
        try:
            return ImageFont.truetype(aday, boyut)
        except OSError:
            continue
    return ImageFont.load_default()


def gorsel_yukle(ad):
    yol = SAYILAR / f"{ad}.png"
    if not yol.exists():
        return None
    im = Image.open(yol).convert("RGBA")
    zemin = Image.new("RGBA", im.size, (255, 255, 255, 255))
    zemin.alpha_composite(im)
    im = zemin.convert("RGB")
    oran = GORSEL_Y / im.height
    yeni_g = max(1, int(im.width * oran))
    if yeni_g > HUCRE_G - 10:
        oran = (HUCRE_G - 10) / im.width
    return im.resize((max(1, int(im.width * oran)), max(1, int(im.height * oran))), Image.LANCZOS)


def tablo(satirlar, baslik, dosya, sutun=9):
    g = SOL_G + sutun * HUCRE_G
    y = BASLIK_Y + len(satirlar) * HUCRE_Y + 40
    img = Image.new("RGB", (g, y), "white")
    d = ImageDraw.Draw(img)
    d.text((20, 15), baslik, fill=(94, 11, 21), font=font(28))
    for r, (satir_adi, hucreler) in enumerate(satirlar):
        y0 = BASLIK_Y + r * HUCRE_Y
        d.line([(0, y0), (g, y0)], fill=(212, 175, 55), width=2)
        d.text((12, y0 + HUCRE_Y // 2 - 12), satir_adi, fill=(62, 39, 35), font=font(20))
        for c, (ad, etiket) in enumerate(hucreler):
            x0 = SOL_G + c * HUCRE_G
            im = gorsel_yukle(ad)
            if im is not None:
                img.paste(im, (x0 + (HUCRE_G - im.width) // 2, y0 + 8 + (GORSEL_Y - im.height) // 2))
            d.text((x0 + 8, y0 + GORSEL_Y + 16), etiket, fill=(94, 11, 21), font=font(17))
            d.rectangle([x0, y0, x0 + HUCRE_G, y0 + HUCRE_Y], outline=(227, 211, 182))
    d.text((20, y - 32), "Siyakat Sayilari - Zafer Sik | Osmanlica Akademi", fill=(120, 120, 120), font=font(16))
    CIKTI.mkdir(parents=True, exist_ok=True)
    img.save(CIKTI / dosya, optimize=True)
    print("yazildi:", CIKTI / dosya)


def fmt(n):
    return f"{n:,}".replace(",", ".")


def main():
    temel = []
    for us, ad in [(0, "Birler"), (1, "Onlar"), (2, "Yuzler"), (3, "Binler"), (4, "On binler"), (5, "Yuz binler")]:
        temel.append((ad, [(str(k * 10 ** us), fmt(k * 10 ** us)) for k in range(1, 10)]))
    tablo(temel, "Siyakat Rakamlari - Temel Isaretler (1 - 900.000)", "siyakat-tablosu-temel.png")

    buyuk = []
    for us, ad in [(6, "Milyonlar"), (7, "On milyonlar"), (8, "Yuz milyonlar"), (9, "Milyarlar"), (10, "On milyarlar")]:
        buyuk.append((ad, [(str(k * 10 ** us), fmt(k * 10 ** us)) for k in range(1, 10)]))
    buyuk.append(("Ozel", [("merremieelf", "merre mie elf"), ("4", "4"), ("4_alt", "4 (varyant)")]))
    tablo(buyuk, "Siyakat Rakamlari - Buyuk Isaretler ve Ozel Formlar", "siyakat-tablosu-buyuk.png")
    bitisik_tablosu()


def bitisik_tablosu():
    """Uygulamanin KENDI gorsellerinden: mustakil parcalar -> bitisik yazilmis hal."""
    ornekler = [
        (["20", "1000"], "20000", "20 + elf = 20.000 (bin formu)"),
        (["100", "1000"], "100000", "100 + elf = 100.000 (mie elf)"),
        (["10", "merremieelf"], "1000000", "10 + merre mie elf = 1.000.000"),
        (["20", "merremieelf"], "2000000", "20 + merre mie elf = 2.000.000"),
        (["100", "merremieelf"], "10000000", "100 + merre mie elf = 10.000.000"),
        (["1000", "merremieelf"], "100000000", "1000 + merre mie elf = 100.000.000"),
        (["10000", "merremieelf"], "1000000000", "10.000 + merre mie elf = 1.000.000.000"),
    ]
    gen, sat = 1250, 150
    img = Image.new("RGB", (gen, BASLIK_Y + len(ornekler) * sat + 60), "white")
    d = ImageDraw.Draw(img)
    d.text((20, 15), "Mustakil (uygulama) -> Bitisik (arsiv) : sagdan sola okunur", fill=(94, 11, 21), font=font(26))
    for r, (parcalar, birlesik, etiket) in enumerate(ornekler):
        y0 = BASLIK_Y + r * sat
        d.line([(0, y0), (gen, y0)], fill=(212, 175, 55), width=2)
        # Bitisik hal solda, mustakil parcalar sagda (sagdan sola: ilk parca en sagda)
        im = gorsel_yukle(birlesik)
        img.paste(im, (30, y0 + 10))
        d.text((30 + HUCRE_G + 10, y0 + 50), "<=", fill=(94, 11, 21), font=font(34))
        x = gen - 20
        for i, p in enumerate(parcalar):
            pim = gorsel_yukle(p)
            x -= pim.width
            img.paste(pim, (x, y0 + 10))
            d.text((x, y0 + GORSEL_Y + 14), p, fill=(120, 120, 120), font=font(15))
            x -= 30
            if i < len(parcalar) - 1:
                d.text((x + 4, y0 + 40), "+", fill=(94, 11, 21), font=font(30))
        d.text((30, y0 + GORSEL_Y + 14), etiket, fill=(62, 39, 35), font=font(18))
    d.text((20, img.height - 32), "Siyakat Sayilari - Zafer Sik | Osmanlica Akademi", fill=(120, 120, 120), font=font(16))
    img.save(CIKTI / "bitisik-ornekler.png", optimize=True)
    print("yazildi:", CIKTI / "bitisik-ornekler.png")


if __name__ == "__main__":
    main()
