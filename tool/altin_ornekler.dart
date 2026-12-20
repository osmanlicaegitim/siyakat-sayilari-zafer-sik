// Siyakat Sayıları - Zafer Şık
// Orijinal Flutter uygulamasındaki (kaynak-uygulama/lib/main.dart) SiyakatLogic
// sınıfının BİREBİR kopyasıyla "altın" test örnekleri üretir.
// Python/JS portları bu dosyanın ürettiği data/ornekler.json ile doğrulanır.
//
// Çalıştırma:  dart run tool/altin_ornekler.dart data/ornekler.json
import 'dart:convert';
import 'dart:io';
import 'dart:math';

class SiyakatLogic {
  static String trOku(BigInt n) {
    if (n == BigInt.zero) return "Sıfır";
    final b = ["", "Bir", "İki", "Üç", "Dört", "Beş", "Altı", "Yedi", "Sekiz", "Dokuz"];
    final o = ["", "On", "Yirmi", "Otuz", "Kırk", "Elli", "Altmış", "Yetmiş", "Seksen", "Doksan"];
    final s = ["", "Bin", "Milyon", "Milyar", "Trilyon", "Katrilyon"];
    String res = "";
    int step = 0;
    BigInt temp = n;
    while (temp > BigInt.zero) {
      int g = (temp % BigInt.from(1000)).toInt();
      if (g > 0) {
        int h = g ~/ 100;
        int t = (g % 100) ~/ 10;
        int u = g % 10;
        String gr = "";
        if (h > 0) gr += "${h == 1 ? "" : b[h]}Yüz ";
        if (t > 0) gr += "${o[t]} ";
        if (u > 0) {
          if (!(step == 1 && g == 1)) gr += "${b[u]} ";
        }
        res = "$gr${s[step]} $res";
      }
      temp = temp ~/ BigInt.from(1000);
      step++;
    }
    return res.trim();
  }

  static List<String> siyakatParcala(BigInt n) {
    if (n == BigInt.zero) return [];
    List<String> hutMotoru(int deger, int carpan) {
      List<int> res = [];
      int h = deger ~/ 100;
      int rem = deger % 100;
      int u = rem % 10;
      int t = rem ~/ 10;
      if (h > 0) res.add(h * 100);
      if (u > 0) res.add(u);
      if (t > 0) res.add(t * 10);
      if (res.isNotEmpty && carpan > 1) {
        if (carpan == 1000 && h > 0 && t == 0 && u == 1) {
          res.add(carpan);
        } else {
          res[res.length - 1] = res.last * carpan;
        }
      }
      return res.map((x) => x.toString()).toList();
    }

    List<String> temelTahlil(int num) {
      List<String> seg = [];
      int bin = num ~/ 1000;
      int bir = num % 1000;
      if (bin > 0) seg.addAll(hutMotoru(bin, 1000));
      if (bir > 0) seg.addAll(hutMotoru(bir, 1));
      return seg;
    }

    BigInt bolen = BigInt.one;
    String etiket = "";
    if (n >= BigInt.parse("100000000000000")) {
      bolen = BigInt.parse("1000000000");
      etiket = "1000000000";
    } else if (n >= BigInt.parse("10000000000000")) {
      bolen = BigInt.parse("100000000");
      etiket = "100000000";
    } else if (n >= BigInt.parse("1000000000000")) {
      bolen = BigInt.parse("10000000");
      etiket = "10000000";
    } else if (n >= BigInt.parse("100000000000")) {
      bolen = BigInt.parse("1000000");
      etiket = "1000000";
    }
    if (bolen > BigInt.one) {
      BigInt q = n ~/ bolen;
      BigInt r = n % bolen;
      List<String> sequence = temelTahlil(q.toInt());
      sequence.add(etiket);
      if (r > BigInt.zero) sequence.addAll(siyakatParcala(r));
      return sequence;
    }
    if (n >= BigInt.from(1000000)) {
      BigInt qMil = n ~/ BigInt.from(100000);
      BigInt rMil = n % BigInt.from(100000);
      List<String> seqMil = temelTahlil(qMil.toInt());
      seqMil.add("merremieelf");
      if (rMil > BigInt.zero) seqMil.addAll(temelTahlil(rMil.toInt()));
      return seqMil;
    }
    return temelTahlil(n.toInt());
  }
}

void main(List<String> args) {
  final sayilar = <BigInt>{};
  // Kenar durumları
  for (final s in [
    1, 2, 6, 9, 10, 11, 12, 19, 20, 21, 99, 100, 101, 110, 111, 125, 199, 200, 999,
    1000, 1001, 1010, 1100, 1125, 2000, 9999, 10000, 11000, 21000, 99999,
    100000, 100001, 101000, 101101, 125000, 125125, 201000, 901000, 999999,
    1000000, 1000001, 1100000, 1234567, 2000000, 9999999, 10000000, 25300000,
    100000000, 125000000, 999999999, 1000000000, 10000000000, 12345678901,
    99999999999, 100000000000, 123456789012, 999999999999, 1000000000000,
    9999999999999, 10000000000000, 99999999999999, 100000000000000,
    123456789012345, 999000000000000, 999999999999999
  ]) {
    sayilar.add(BigInt.from(s));
  }
  // 1-1000 arasının tamamı
  for (int i = 1; i <= 1000; i++) {
    sayilar.add(BigInt.from(i));
  }
  // Her basamak sayısı için sabit tohumlu rastgele örnekler
  final rnd = Random(1453);
  for (int hane = 4; hane <= 15; hane++) {
    for (int k = 0; k < 40; k++) {
      String s = (rnd.nextInt(9) + 1).toString();
      for (int j = 1; j < hane; j++) {
        // sıfır yoğun örnekler de olsun
        s += rnd.nextInt(3) == 0 ? "0" : rnd.nextInt(10).toString();
      }
      sayilar.add(BigInt.parse(s));
    }
  }
  final liste = sayilar.toList()..sort();
  final cikti = liste
      .map((n) => {
            "sayi": n.toString(),
            "okunus": SiyakatLogic.trOku(n),
            "siyakat": SiyakatLogic.siyakatParcala(n),
          })
      .toList();
  // Her örnek tek satırda olsun (okunaklı ve git-diff dostu)
  final sb = StringBuffer();
  sb.writeln('{');
  sb.writeln('  "aciklama": ${jsonEncode("Siyakat Sayıları - Zafer Şık uygulamasının orijinal Dart algoritmasından üretilmiş altın örnekler. \'siyakat\' dizisi yazım sırasıdır: ilk eleman EN SAĞDAKİ işarettir (sağdan sola). Her eleman assets/sayilar/<eleman>.png görseline karşılık gelir.")},');
  sb.writeln('  "kaynak": "kaynak-uygulama/lib/main.dart -> SiyakatLogic",');
  sb.writeln('  "adet": ${cikti.length},');
  sb.writeln('  "ornekler": [');
  for (int i = 0; i < cikti.length; i++) {
    sb.write('    ${jsonEncode(cikti[i])}');
    sb.writeln(i == cikti.length - 1 ? '' : ',');
  }
  sb.writeln('  ]');
  sb.write('}');
  if (args.isNotEmpty) {
    File(args.first).writeAsStringSync('${sb.toString()}\n', encoding: utf8);
    stderr.writeln('yazildi: ${args.first} (${cikti.length} ornek)');
  } else {
    print(sb.toString());
  }
}
