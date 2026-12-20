import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';
import 'package:url_launcher/url_launcher.dart'; // LİNKLER İÇİN EKLENDİ

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const SiyakatApp());
}

// --- TEMA RENKLERİ ---
const Color kBordo = Color(0xFF5e0b15);
const Color kAltin = Color(0xFFd4af37);
const Color kAltinKoyu = Color(0xFFaa8c2c);
const Color kParsomen = Color(0xFFf4e8d3);
const Color kParsomenKoyu = Color(0xFFe3d3b6);
const Color kKahve = Color(0xFF3e2723);
const Color kYesil = Color(0xFF1b5e20);

class SiyakatApp extends StatelessWidget {
  const SiyakatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Siyakat Sayıları - Zafer Şık',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: kParsomen,
        primaryColor: kBordo,
        fontFamily: 'Georgia',
        appBarTheme: const AppBarTheme(
          backgroundColor: kBordo,
          foregroundColor: kParsomen,
          centerTitle: true,
          elevation: 5,
          shadowColor: Colors.black87,
        ),
      ),
      home: const SiyakatHome(),
    );
  }
}

class SiyakatHome extends StatefulWidget {
  const SiyakatHome({super.key});

  @override
  State<SiyakatHome> createState() => _SiyakatHomeState();
}

class _SiyakatHomeState extends State<SiyakatHome> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const CeviriciTab(),
    const EgitimTab(),
    const HakkindaTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Siyakat Sayıları - Zafer Şık',
          style: TextStyle(
            fontFamily: 'OsmanliRika',
            color: kAltin,
            fontSize: 18,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: Container(color: kAltin, height: 4.0),
        ),
      ),
      body: SafeArea(child: _pages[_currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: kBordo,
        selectedItemColor: kAltin,
        unselectedItemColor: kParsomen.withOpacity(0.5),
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.compare_arrows),
            label: 'Siyakat Çevirici',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Oku Bakalım',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_pin),
            label: 'Hakkında',
          ),
        ],
      ),
    );
  }
}

// --- SİYAKAT ALGORİTMASI SINIFI ---
class SiyakatLogic {
  static String trOku(BigInt n) {
    if (n == BigInt.zero) return "Sıfır";
    final b = [
      "",
      "Bir",
      "İki",
      "Üç",
      "Dört",
      "Beş",
      "Altı",
      "Yedi",
      "Sekiz",
      "Dokuz"
    ];
    final o = [
      "",
      "On",
      "Yirmi",
      "Otuz",
      "Kırk",
      "Elli",
      "Altmış",
      "Yetmiş",
      "Seksen",
      "Doksan"
    ];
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
        // 101 bin, 201 bin ... 901 bin durumları için (100 + 1 + 1000)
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
      if (r > BigInt.zero) {
        sequence.addAll(siyakatParcala(r));
      }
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

// --- ORTAK GÖRÜNÜM BİLEŞENİ (SİYAKAT GÖSTERİCİ) ---
class SiyakatDisplay extends StatelessWidget {
  final BigInt number;
  final bool isGame;

  const SiyakatDisplay({super.key, required this.number, this.isGame = false});

  @override
  Widget build(BuildContext context) {
    if (number == BigInt.zero && !isGame) {
      return Container(
        height: 150,
        alignment: Alignment.center,
        child: const Text(
          "Siyakat rakamları burada tezahür edecektir...",
          style: TextStyle(
              color: Colors.grey, fontStyle: FontStyle.italic, fontSize: 16),
          textAlign: TextAlign.center,
        ),
      );
    }

    List<String> sequence = SiyakatLogic.siyakatParcala(number);
    double imgHeight = 90;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          textDirection: TextDirection.rtl,
          children: sequence.map((v) {
            String etiketMetni = (v == 'merremieelf') ? "merra mie elf" : v;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/sayilar/$v.png',
                  height: imgHeight,
                  fit: BoxFit.contain,
                  color: const Color.fromARGB(255, 255, 255, 255),
                  colorBlendMode: BlendMode.modulate,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: imgHeight,
                    width: 50,
                    alignment: Alignment.center,
                    child: const Icon(Icons.broken_image, color: Colors.red),
                  ),
                ),
                if (!isGame)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                    decoration: const BoxDecoration(
                      color: Colors.white70,
                      border: Border(top: BorderSide(color: kAltinKoyu)),
                    ),
                    child: Text(
                      etiketMetni,
                      style: const TextStyle(
                          fontSize: 12,
                          color: kBordo,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

// --- 1. SEKME: ÇEVİRİCİ ---
class CeviriciTab extends StatefulWidget {
  const CeviriciTab({super.key});

  @override
  State<CeviriciTab> createState() => _CeviriciTabState();
}

class _CeviriciTabState extends State<CeviriciTab> {
  final TextEditingController _controller = TextEditingController();
  BigInt _currentVal = BigInt.zero;

  void _onChanged(String value) {
    setState(() {
      _currentVal =
          BigInt.tryParse(value.replaceAll(RegExp(r'\D'), '')) ?? BigInt.zero;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text(
            "🖋️ Siyakat Sayı Çevirici",
            style: TextStyle(
                fontSize: 28,
                fontFamily: 'OsmanliRika',
                color: Color.fromARGB(255, 4, 0, 8)),
          ),
          const SizedBox(height: 10),
          const Text(
            "Bir rakam girin, divan kâtiplerinin yazdığı Siyakat suretini anında görün.",
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Color.fromARGB(255, 5, 0, 12),
                fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _controller,
            onChanged: _onChanged,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: kBordo),
            decoration: InputDecoration(
              hintText: "Rakamı yazınız...",
              filled: true,
              fillColor: const Color(0xFFfffcf0),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: kKahve, width: 3),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: kAltinKoyu, width: 3),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: kParsomenKoyu,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                  color: kAltinKoyu, width: 2, style: BorderStyle.solid),
            ),
            child: SiyakatDisplay(number: _currentVal),
          ),
          const SizedBox(height: 20),
          if (_currentVal > BigInt.zero)
            Text(
              "“ ${SiyakatLogic.trOku(_currentVal)} ”",
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 22, color: kBordo, fontWeight: FontWeight.w900),
            ),
        ],
      ),
    );
  }
}

// --- 2. SEKME: EĞİTİM VE YARIŞMA ---
class EgitimTab extends StatefulWidget {
  const EgitimTab({super.key});

  @override
  State<EgitimTab> createState() => _EgitimTabState();
}

class _EgitimTabState extends State<EgitimTab> {
  BigInt _targetNumber = BigInt.zero;
  BigInt _selectedRange = BigInt.from(100);
  final TextEditingController _inputController = TextEditingController();

  String _feedbackMessage = "Hokka ve divit hazır, meşke başla kâtibim!";
  Color _feedbackColor = kKahve;
  Color _feedbackBg = kParsomenKoyu;
  bool _isAnswered = false;
  bool _showReveal = false;

  final List<String> _praises = [
    "Aferin kâtib-i mîzan! Kaleminden bal damlıyor.",
    "Hazine-i Amire defterlerine layık bir teşhis!",
    "Siyakat ilminin sırrına mazhar olmuşsun, tebrikler.",
    "Mükemmel! Hazine açığını sen kapatırsın.",
    "Sadrazam paşa bu hızını görse kendi mührünü sana devrederdi!",
    "Fesüphanallah! O nasıl bir sürat, kâğıt alev alacak sandım.",
    "Akçeler senin zihninde raks ediyor, şahane okudun!",
    "Defterdar efendi hasedinden istifasını basmak üzere.",
    "Kâtipler loncası kıskançlıktan divitlerini ortadan ikiye kırdı!",
    "Gözler şahin mübarek, silik mürekkep bile senden kaçamıyor.",
    "Padişah bu zekânı duysa, sarayda sana özel has oda tahsis ederdi.",
    "Arşivdeki güveler bile bu okuyuşuna şapka çıkarıyor.",
    "Vallahi bravo! Osmanlı arşivi yıllardır seni hasretle bekliyormuş.",
    "Kâğıdın asaletini, zekânın kudretiyle taçlandırdın.",
    "Siyakat rakamları senin heybetin karşısında el pençe divan duruyor!",
    "Zafer Hoca bu okuyuşunu görse gözyaşlarına boğulur, alnından öperdi!",
    "Hazine-i Hassa'nın anahtarını gönül rahatlığıyla senin boynuna asabiliriz.",
    "Milyonlarca akçeyi şıp diye bildin, maaşallah! Göz değmesin.",
    "Başkâtiplik makamı senin için ısıtılıyor, cübbene yaldız diktir.",
    "Osmanlıca Akademi'nin medar-ı iftiharı oldun, panoya ismini asacağız!",
    "Mizanı kurdun, hesabı tutturdun! Terazinin kefesi bile bu kadar net tartmaz.",
    "İlminle amil, irfanınla kâmil bir defterdarsın. Yürü kâtibim kim tutar seni!",
    "Şifreli harflerin efendisi! Dan Brown görse senden roman çıkarırdı.",
    "Okunmaz denileni okudun! Mürekkebin altın, kalemin elmas olsun.",
    "Maliye nezaretinin altın çocuğu! Sen varken hazine sırtı yere gelmez.",
    "Tuğralı fermanları yazacak kıvama gelmişsin, parmaklarına sağlık.",
    "Sanki asırlar öncesinden günümüze ışınlanmış bir başkâtip gibisin.",
    "Veziriazam bizzat tebrik mektubu yollayacak, adresi hazırda tut.",
    "Mürekkebin hiç kurumasın! Tarihe can verdin.",
    "Zihnin güneş gibi berrak, teşhisin kılıç gibi keskin.",
    "Şüphesiz ki sen evrak-ı perişanın piri olmuşsun!",
    "Defter-i Hakani'de kaydın altın varaklarla tutulmalı.",
    "Zekânın parıltısından hazine dairesinin mumları söndü!",
    "Hakikaten enfes! Maliye tahsilini sarayda gizlice mi yaptın?",
    "Hakk'ın inayetiyle kalemin hiç sürçmüyor, tü tü tü maaşallah!",
    "Siyakatın düğümünü İskender'in kılıcı gibi tek hamlede kestin.",
    "Muhteşem! Sen bu hızla defter-i mufassalı bir günde temize çekersin.",
    "Akçelerin fısıltısını duyan adam/kadın! Büyüledin bizi.",
    "Rikab-ı Hümayun'a arz edilecek kadar nadide bir feraset.",
    "İlm-i siyakat deryasında fırtınalara meydan okuyan kaptan sensin.",
    "Bâkî kalan bu kubbede sarsılmaz bir sadâ bıraktın.",
    "Hilye-i zekân Siyakat ile öylesine süslenmiş ki, kelimeler kifayetsiz.",
    "Defter emini gelse şu rakamı okumak için üç gün mühlet isterdi.",
    "Hazine defterleri artık emin ellerde, gözümüz arkada kalmayacak.",
    "Kusursuz bir kıraat! Osmanlı Bankası'na müdür olursun bu gidişle.",
    "Tarihin şifrelerini çözen müstesna zekâ, tebrikler!",
    "Şevkin daim, ilmin kaim olsun kâtibim. Muazzam okudun.",
    "Zorluklar senin keskin aklının önünde diz çöküyor.",
    "Barekallah! Ecdadın yadigarı seninle güvende.",
    "Siyakat yazısı adeta kendi icadınmış gibi rahat okuyorsun.",
    "Divan kâtipleri bugün senin şerefine şerbet dağıtıyor!",
    "Zihnin o kadar açık ki, kapalı kapılar ardındaki kasayı sayarsın.",
    "Rakamların tılsımını çözdün, hazinenin kapıları sonuna kadar açıldı.",
    "Tebrikler! Okuma maharetin dilden dile, nesilden nesile aktarılacak."
  ];

  final List<String> _encourages = [
    "Mürekkebin mi kurudu kâtibim? Bir daha bak.",
    "Siyakat sabır işidir, acele etme kâtip.",
    "Hazineyi batırma kâtip! Dikkatini topla.",
    "Gözden kaçan bir nokta, hesabı ziyan eder.",
    "Aman diyeyim! Bu hesapla koca devleti iki günde iflas ettirirsin!",
    "Sıfırların üstüne çay mı döküldü? Nereye gitti onca akçe?",
    "Sadrazam paşa kılıcını bilemeye başladı, bence o rakama çabuk bir daha bak.",
    "Defterdarın kalbi sıkıştı, acil şifacı çağırın! Ya da sen hesabı düzelt.",
    "Yanlış okudun kâtibim, o aradaki farkla Anadolu'ya koca kervansaray yapılırdı!",
    "Gözlüğün camını sil efendi! Siyakat bu, şakaya gelmez.",
    "Hazine fena açık verdi! Cülus bahşişlerinden kesecekler haberin olsun.",
    "Akçeler yere saçıldı, çabuk topla! Baştan say.",
    "Zafer Hoca bu hatanı görmemiş olsun, aramızda sır... Çabuk düzelt!",
    "Osmanlıca Akademi'nin camını çerçevesini indirecek bu hesap, aman dikkat!",
    "Divan-ı Hümayun'da bu hatayı yapsan seni Fizan'a sürerlerdi.",
    "Kaleminin ucu mu kırıldı? Bir hokka mürekkep tazele ve yeniden dene.",
    "Ah kâtibim, binlikler yüzlüklere mi karıştı? Çorba oldu hesap.",
    "Maliye nezareti bu cevabı görse kapıya kilit vurur.",
    "Kırma kalemini, sinirlenme! Sadece biraz daha dikkatli bak.",
    "Siyakatın kıvrımlarında kayboldun sanırım. Çıkmaz sokak oras, geri dön.",
    "Defterdar efendi kaşlarını öyle bir çattı ki, sarayın sütunları titredi!",
    "Rahleni düzelt, ortamın ışığını aç, o rakam göründüğü gibi değil.",
    "Ecdadın rakamları bazen göz yanıltır, cin gibi olman lazım.",
    "Mizan bozuk tarttı kâtibim, kantarın topuzunu epey kaçırdın.",
    "Meşk etmeden üstat olunmaz derler, bu hezimet bir tecrübedir. Devam!",
    "Arşivi toza duman kattın kâtibim, yanlış deftere bakıyorsun zahir.",
    "Aceleci kâtip defteri lekeler, yavaş ve emin oku.",
    "Milyonlar ile binler birbirine girdi. Hazine müsteşarı saç baş yoluyor!",
    "Kâtib-i mîzan böyle acemi hatası yapmamalı, hemen toparlan.",
    "Divitini hokkalığa bandır, derin bir nefes al, o sıfırlar oradan sana gülüyor.",
    "Siyakat rakamları nazlıdır, cilvelidir, kendini hemen ele vermez. Aldanma!",
    "Göz ucuyla okunmaz bu defterler, mercekle bak mercekle!",
    "Rakamın başı ile sonu arasına koca bir ordu saklanmış, nasıl görmezsin?",
    "Hata ettin kâtip, padişah fermanı baştan yazmanı buyurdu.",
    "Siyakat yazısı yılan gibidir, başını kuyruğunu iyi ayır, yoksa sokar.",
    "Kâğıdı ters mi tuttun kâtibim? Ekranı bir çevir istersen.",
    "Zihnin yorulduysa bir fincan sade Türk kahvesi iç, sonra tekrar gel.",
    "Akçelerin hesabı fena şaştı, vezneciler dışarıda isyan başlattı!",
    "Mürekkep dağılmış gibi gördün zahir, aslında orada bambaşka bir sayı var.",
    "Bir anlık dalgınlığın koca donanmanın bütçesini eritti, tebrikler(!)",
    "Hazine hesapları şakaya, tahmine gelmez, tek tek sayacaksın.",
    "Kâtiplik sabır ve feraset ister, pes edersen kalem ağlar.",
    "Siyakat deryası bazen böyle fırtınalıdır, rotayı çabuk düzelt kaptan.",
    "Arşivin loş ışığında gözlerin yanıldı sanırım. Parlaklığı biraz aç.",
    "Rakamların oyununa geldin kâtibim! Siyakat bazen sağ gösterip sol vurur.",
    "Hazine eminleri senden doğru hesap beklerken sen bakkal hesabı yaptın.",
    "Kusursuz kâtip yoktur, ama hatasını saniyeler içinde düzelten kâtip makbuldür.",
    "Eksik saydın kâtibim, sultanın kesesinden para eksildi, kelle gidebilir!",
    "Gözden kaçan küçücük bir kıvrım, o sayıyı bambaşka bir şey yapar. İncele.",
    "Mizan kantarında bir dengesizlik var, terazinin altına taş mı koydular?",
    "Sadrazam paşa bu hesabı önüne atar 'Al bunu baştan yap' derdi.",
    "Karamsarlığa kapılma! Siyakat her yanlışta sana doğruyu biraz daha fısıldar.",
    "Hesabı yanlış tuttun, aman deftere geçirmeden karala üstünü.",
    "Bu çok çetrefilli bir vesikaydı kabul ediyorum, ama sen daha iyisini yaparsın.",
    "Gözünü dört aç! Ecdad rakamın içine şifre gömmüş sanki, dikkatli bak."
  ];

  @override
  void initState() {
    super.initState();
    _yeniSoru(_selectedRange);
  }

  void _yeniSoru(BigInt range) {
    setState(() {
      _selectedRange = range;
      _isAnswered = false;
      _showReveal = false;
      _inputController.clear();
      _feedbackMessage = "Ne kadar hazırsın merak ediyorum!";
      _feedbackColor = kKahve;
      _feedbackBg = kParsomenKoyu;

      String randStr = "";
      int length = range.toString().length;
      for (int i = 0; i < length; i++) {
        randStr += Random().nextInt(10).toString();
      }
      _targetNumber = (BigInt.parse(randStr) % range) + BigInt.one;
    });
  }

  void _checkAnswer() {
    if (_inputController.text.isEmpty) return;
    BigInt guessed = BigInt.tryParse(_inputController.text) ?? BigInt.zero;

    setState(() {
      if (guessed == _targetNumber) {
        _feedbackMessage = "${_praises[Random().nextInt(_praises.length)]} ✅";
        _feedbackColor = Colors.green.shade900;
        _feedbackBg = Colors.green.shade100;
        _isAnswered = true;
        _showReveal = true;
      } else {
        _feedbackMessage =
            "${_encourages[Random().nextInt(_encourages.length)]} ❌";
        _feedbackColor = Colors.red.shade900;
        _feedbackBg = Colors.red.shade100;
      }
    });
  }

  Widget _buildRangeButton(String label, BigInt range) {
    bool isActive = _selectedRange == range;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isActive ? kYesil : kKahve,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          onPressed: () => _yeniSoru(range),
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              _buildRangeButton("1-100", BigInt.from(100)),
              _buildRangeButton("1-Bin", BigInt.from(1000)),
              _buildRangeButton("1-100 Bin", BigInt.from(100000)),
              _buildRangeButton("1-Milyon", BigInt.from(1000000)),
            ],
          ),
          Row(
            children: [
              _buildRangeButton("1-100 Milyon", BigInt.parse("100000000")),
              _buildRangeButton("1-100 Milyar", BigInt.parse("100000000000")),
              _buildRangeButton(
                  "1-999 Trilyon", BigInt.parse("999000000000000")),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: kParsomenKoyu,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: kAltinKoyu, width: 2),
            ),
            child: SiyakatDisplay(number: _targetNumber, isGame: true),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _inputController,
            enabled: !_isAnswered,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textAlign: TextAlign.center,
            onSubmitted: (_) => _checkAnswer(),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              hintText: "Rakamla beyan ediniz...",
              filled: true,
              fillColor: Colors.white,
              suffixIcon: IconButton(
                icon: const Icon(Icons.send, color: kBordo),
                onPressed: _checkAnswer,
              ),
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 15),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: _feedbackBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _feedbackColor),
            ),
            child: Text(
              _feedbackMessage,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: _feedbackColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 15),
          if (_showReveal)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.yellow.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: kAltinKoyu, width: 3),
              ),
              child: Column(
                children: [
                  const Text("Netice:",
                      style: TextStyle(color: kKahve, fontSize: 18)),
                  Text(
                    _targetNumber.toString(),
                    style: const TextStyle(
                        color: kBordo,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "“ ${SiyakatLogic.trOku(_targetNumber)} ”",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: kYesil,
                        fontSize: 18,
                        fontStyle: FontStyle.italic),
                  )
                ],
              ),
            ),
          if (!_isAnswered)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade800,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                setState(() {
                  _isAnswered = true;
                  _showReveal = true;
                  _feedbackMessage =
                      "Divan defterleri zorludur kâtibim. İşte doğrusu:";
                  _feedbackBg = Colors.grey.shade200;
                  _feedbackColor = kKahve;
                });
              },
              child: const Text(
                  "Himmetini bekliyorum! Tek başıma çözemeyecek gibiyim!",
                  style: TextStyle(color: Colors.white)),
            ),
          if (_isAnswered)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kYesil,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () => _yeniSoru(_selectedRange),
              child: const Text("DİĞER SAYIYI GETİR ➡",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold)),
            ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// --- 3. SEKME: HAKKINDA / PROFİL ---
class HakkindaTab extends StatelessWidget {
  const HakkindaTab({super.key});

  // Link açma fonksiyonu
  Future<void> _linkeGit(String urlAdresi) async {
    final Uri url = Uri.parse(urlAdresi);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Link açılamadı: $urlAdresi');
    }
  }

  // Tıklanabilir Bilgi Kartı oluşturucu
  Widget _buildInfoCard(IconData icon, String title, String subtitle,
      {String? url}) {
    return Card(
      elevation: 2,
      color: kParsomenKoyu,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: kAltinKoyu, width: 1),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      child: InkWell(
        // Tıklama efekti ve aksiyonu için InkWell eklendi
        onTap: url != null ? () => _linkeGit(url) : null,
        borderRadius: BorderRadius.circular(12),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: kBordo,
            child: Icon(icon, color: kAltin),
          ),
          title: Text(
            title,
            style: const TextStyle(
                color: kBordo, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Text(
            subtitle,
            style: const TextStyle(
                color: kKahve, fontStyle: FontStyle.italic, fontSize: 14),
          ),
          trailing: url != null
              ? const Icon(Icons.arrow_forward_ios, size: 16, color: kBordo)
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Profil Resmi ve Etrafındaki Süsleme
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: kAltin, width: 4),
              boxShadow: [
                BoxShadow(
                  color: kBordo.withOpacity(0.3),
                  blurRadius: 15,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: const CircleAvatar(
              radius: 50,
              backgroundColor: kParsomenKoyu,
              backgroundImage: AssetImage('assets/zafer.jpg'),
            ),
          ),
          const SizedBox(height: 10),

          // İsim ve Unvan
          const Text(
            "Zafer Şık",
            style: TextStyle(
              fontSize: 16,
              fontFamily: 'OsmanliRika',
              color: kBordo,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: kBordo,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "Osmanlı Arşivi Uzmanı",
              style: TextStyle(
                color: kParsomen,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),

          const SizedBox(height: 15),
          const Divider(color: kAltinKoyu, thickness: 2),
          const SizedBox(height: 15),

          // Biyografi / Kısa Bilgi Alanı
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: kKahve.withOpacity(0.3)),
            ),
            child: const Text(
              "Osmanlıca Akademi kurucusu. Tarih Yüksek Lisans eğitimine devam etmekte olup, "
              "Osmanlı paleografyası, Siyakat, Rika ve Divani hatları üzerine çalışmalar yürütmektedir. "
              "Ecdadın yazılı mirasını dijital çağa taşıyarak yeni nesillere aktarmayı gaye edinmiştir.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: kKahve,
                height: 1.2,
              ),
            ),
          ),

          const SizedBox(height: 15),

          // İletişim ve Bağlantılar (Tıklanabilir Linklerle)
          _buildInfoCard(
            Icons.play_circle_fill,
            "YouTube",
            "Zafer ŞIK",
            url: "https://www.youtube.com/@ZAFERSIK",
          ),
          _buildInfoCard(
            Icons.menu_book,
            "Yayınlar",
            "Osmanlıca Akademi",
            url:
                "https://www.youtube.com/@OsmanlicaAkademi", // Dergi özel linki varsa buraya ekleyebilirsiniz
          ),
          _buildInfoCard(
            Icons.language,
            "DergiPark",
            "DergiPark Zafer ŞIK",
            url: "https://dergipark.org.tr/tr/pub/@zafersik",
          ),

          const SizedBox(height: 25),

          // Alt Bilgi
          const Text(
            "© 2026 Osmanlıca Akademi. Tüm Hakları Mahfuzdur.",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
