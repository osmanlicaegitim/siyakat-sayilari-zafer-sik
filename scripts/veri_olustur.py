#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""data/isaretler.json ve data/ornekler.csv dosyalarını üretir.

    python scripts/veri_olustur.py
"""
import csv
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from siyakat import BUYUK_ETIKETLER, GORSEL_KLASORU, KOK, _temel_tahlil, tr_oku_duzgun  # noqa: E402

BIRLER_AR = {1: ("vâhid", "واحد"), 2: ("isnân", "اثنان"), 3: ("selâse", "ثلاثة"), 4: ("erbaa", "أربعة"),
             5: ("hamse", "خمسة"), 6: ("sitte", "ستة"), 7: ("seb'a", "سبعة"), 8: ("semâniye", "ثمانية"),
             9: ("tis'a", "تسعة")}
ONLAR_AR = {10: ("aşere", "عشرة"), 20: ("ışrûn", "عشرون"), 30: ("selâsûn", "ثلاثون"), 40: ("erbaûn", "أربعون"),
            50: ("hamsûn", "خمسون"), 60: ("sittûn", "ستون"), 70: ("seb'ûn", "سبعون"), 80: ("semânûn", "ثمانون"),
            90: ("tis'ûn", "تسعون")}
YUZLER_AR = {100: ("mie", "مائة"), 200: ("mieteyn", "مائتين"), 300: ("selâse mie", "ثلاثمائة"),
             400: ("erbaa mie", "أربعمائة"), 500: ("hams mie", "خمسمائة"), 600: ("sitt mie", "ستمائة"),
             700: ("seb' mie", "سبعمائة"), 800: ("semân mie", "ثمانمائة"), 900: ("tis' mie", "تسعمائة")}
TEMEL_AR = {**BIRLER_AR, **ONLAR_AR, **YUZLER_AR}

SINIF = {0: "birler", 1: "onlar", 2: "yuzler", 3: "binler", 4: "on_binler", 5: "yuz_binler",
         6: "milyonlar", 7: "on_milyonlar", 8: "yuz_milyonlar", 9: "milyarlar", 10: "on_milyarlar"}


def kayit(deger: int) -> dict:
    us = len(str(deger)) - 1
    k = deger // 10 ** us
    r = {"isaret": str(deger), "deger": deger, "dosya": f"assets/sayilar/{deger}.png",
         "sinif": SINIF[us], "okunus_tr": tr_oku_duzgun(deger)}
    if deger in TEMEL_AR:
        r["kaynak_kelime"], r["kaynak_kelime_ar"] = TEMEL_AR[deger]
        r["gorev"] = "temel"
        r["grup_sirasi"] = {"yuzler": 1, "birler": 2, "onlar": 3}[r["sinif"]]
    elif deger < 1_000_000:
        taban = deger // 1000
        r["gorev"] = "bin_formu"
        r["taban"] = taban
        r["kaynak_kelime"] = f"{TEMEL_AR[taban][0]} + elf"
        r["aciklama"] = (f"{taban} işaretine 'elf' (bin) kuyruğu bitişmiş hâli. Bir grubun SON işareti olarak "
                         f"gelir ve o gruptaki önceki işaretlerle birlikte x1000 eder.")
    else:
        bilesim = _temel_tahlil(deger // 100_000) + ["merremieelf"]
        r["gorev"] = "bitisik_buyuk_form"
        r["bilesim"] = bilesim
        r["aciklama"] = ("Bu görsel, uygulamada müstakil yazılan " + " + ".join(bilesim) +
                         " dizisinin arşivdeki gibi BİTİŞİK yazılmış hâlidir.")
        if str(deger) in BUYUK_ETIKETLER:
            r["gorev"] = "bitisik_buyuk_form + buyuk_carpan_etiketi"
            r["aciklama"] += (f" Ayrıca >= 100 milyar sayılarda kendisinden önceki kesimin tamamını "
                              f"x{deger:,} ile çarpan etiket olarak kullanılır.".replace(",", "."))
    return r


def main():
    kayitlar = []
    for p in sorted(GORSEL_KLASORU.glob("*.png"), key=lambda x: (len(x.stem), x.stem)):
        if p.stem.isdigit():
            kayitlar.append(kayit(int(p.stem)))
    kayitlar.sort(key=lambda r: r["deger"])
    kayitlar.append({"isaret": "merremieelf", "deger": 100_000, "dosya": "assets/sayilar/merremieelf.png",
                     "sinif": "carpan", "okunus_tr": "merre mie elf (yüz bin kere)", "gorev": "carpan",
                     "aciklama": "1.000.000 - 99.999.999.999 arası sayılarda, kendisinden önceki kesimin "
                                 "TAMAMINI (binler dahil) x100.000 eder. Ör: 10 + merre mie elf = 1.000.000."})
    kayitlar.append({"isaret": "4_alt", "deger": 4, "dosya": "assets/sayilar/4_alt.png", "sinif": "birler",
                     "okunus_tr": "Dört", "gorev": "varyant",
                     "aciklama": "4 rakamının arşivde görülen alternatif yazımı (uygulamadaki '4 a.png')."})
    cikti = {
        "baslik": "Siyakat Sayıları - Zafer Şık | İşaret (glif) kataloğu",
        "yon": "Siyakat sağdan sola yazılır; dizilerde ilk eleman en sağdaki işarettir.",
        "grup_ici_sira": "YÜZLER -> BİRLER -> ONLAR (ör. 125 = 100 + 5 + 20)",
        "not": "Uygulamada işaretler müstakil (ayrı) gösterilir; arşivde çoğu zaman ince bir çizgiyle bitişik yazılır. "
               "Bkz. references/bitisik-yazim.md",
        "isaretler": kayitlar,
    }
    (KOK / "data" / "isaretler.json").write_text(json.dumps(cikti, ensure_ascii=False, indent=2) + "\n",
                                                 encoding="utf-8")
    veri = json.loads((KOK / "data" / "ornekler.json").read_text(encoding="utf-8"))
    with open(KOK / "data" / "ornekler.csv", "w", newline="", encoding="utf-8-sig") as f:
        w = csv.writer(f, delimiter=";")
        w.writerow(["sayi", "okunus", "siyakat_dizisi_sagdan_sola"])
        for o in veri["ornekler"]:
            w.writerow([o["sayi"], o["okunus"], " + ".join(o["siyakat"])])

    katalog_md_yaz(kayitlar)
    print(len(kayitlar), "işaret -> data/isaretler.json & references/isaret-katalogu.md;",
          veri["adet"], "örnek -> data/ornekler.csv")


def katalog_md_yaz(kayitlar: list) -> None:
    basliklar = [
        ("birler", "1. Birler (1 – 9)"),
        ("onlar", "2. Onlar (10 – 90)"),
        ("yuzler", "3. Yüzler (100 – 900)"),
        ("binler", "4. Binler – Bin Formları (1.000 – 9.000)"),
        ("on_binler", "5. On Binler – Bin Formları (10.000 – 90.000)"),
        ("yuz_binler", "6. Yüz Binler – Bin Formları (100.000 – 900.000)"),
        ("carpan", "7. Ana Büyük Çarpan: merre mie elf (×100.000)"),
        ("milyonlar", "8. Milyonlar – Bitişik Büyük Formlar (1.000.000 – 9.000.000)"),
        ("on_milyonlar", "9. On Milyonlar – Bitişik Büyük Formlar (10.000.000 – 90.000.000)"),
        ("yuz_milyonlar", "10. Yüz Milyonlar – Bitişik Büyük Formlar (100.000.000 – 900.000.000)"),
        ("milyarlar", "11. Milyarlar – Bitişik Büyük Formlar (1.000.000.000 – 9.000.000.000)"),
        ("on_milyarlar", "12. On Milyarlar – Bitişik Büyük Formlar (10.000.000.000 – 90.000.000.000)"),
    ]
    md = [
        "# Siyakat İşaretleri Kataloğu (101 İşaret)",
        "",
        "Zafer Şık'ın *Siyakat Sayıları* uygulamasındaki 101 görselin tamamı, Arapça köken kelimeleri,",
        "grup içi görevleri ve arşivdeki **bitişik yazım** davranışlarıyla aşağıda listelenmiştir.",
        "",
        "- Toplu görsel levhalar: `assets/tablo/siyakat-tablosu-temel.png`, `assets/tablo/siyakat-tablosu-buyuk.png`, `assets/tablo/bitisik-ornekler.png`",
        "- Makinece okunabilir veri: `data/isaretler.json`",
        "",
    ]
    for sinif_kodu, bolum in basliklar:
        alt = [r for r in kayitlar if r["sinif"] == sinif_kodu]
        if not alt:
            continue
        md.append(f"## {bolum}")
        md.append("")
        md.append("| Görsel | İşaret Kodu | Sayısal Değer | Türkçe Okunuş | Kaynak / Bileşim | Görev ve Arşiv Notu |")
        md.append("|---|---|---:|---|---|---|")
        for r in alt:
            kod = r["isaret"]
            deg = f"{r['deger']:,}".replace(",", ".")
            gorsel = f'<img src="../{r["dosya"]}" height="44" alt="{kod}">'
            if "kaynak_kelime_ar" in r:
                kaynak = f"*{r['kaynak_kelime']}* ({r['kaynak_kelime_ar']})"
            elif "kaynak_kelime" in r:
                kaynak = f"*{r['kaynak_kelime']}*"
            elif "bilesim" in r:
                kaynak = "`" + " + ".join(r["bilesim"]) + "`"
            else:
                kaynak = "*merre mie elf* (مـره مائه الف)" if kod == "merremieelf" else "*erbaa* (varyant)"
            notu = r.get("aciklama", f"Temel işaret (grup içi sıra: {r.get('grup_sirasi', '-')}). Arşivde sol ucundan ince bağlantı çizgisiyle sonraki işarete birleşebilir.")
            md.append(f"| {gorsel} | `{kod}` | {deg} | {r['okunus_tr']} | {kaynak} | {notu} |")
        md.append("")
    (KOK / "references" / "isaret-katalogu.md").write_text("\n".join(md) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
