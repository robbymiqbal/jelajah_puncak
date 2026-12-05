import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' hide Path;

void main() => runApp(const JelajahApp());

// ───────────────────────── Warna & gaya ─────────────────────────
class C {
  static const bg = Color(0xFFF4F1EA);
  static const ink = Color(0xFF14231F);
  static const mute = Color(0xFF6B7A75);
  static const forest = Color(0xFF1F4D3F);
  static const deep = Color(0xFF0F2A24);
  static const sun = Color(0xFFE0793A);
  static const line = Color(0xFFE4DFD3);
}

const h1 = TextStyle(fontSize: 30, fontWeight: FontWeight.w800, height: 1.1, letterSpacing: -0.8, color: C.ink);
const h2 = TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.3, color: C.ink);
const body = TextStyle(fontSize: 14.5, height: 1.6, color: C.mute);
const small = TextStyle(fontSize: 12, height: 1.4, color: C.mute);

// ───────────────────────── Data ─────────────────────────
class Mountain {
  final String name, province, level, duration, basecamp, tagline, about, route, tips;
  final int elevation;
  final LatLng summit;
  final Color sky1, sky2;
  final double seed;
  Mountain(this.name, this.province, this.elevation, this.level, this.duration, this.basecamp, this.summit,
      this.sky1, this.sky2, this.seed, this.tagline, this.about, this.route, this.tips);

  Color get levelColor => level == 'Mudah'
      ? const Color(0xFF3E9B6B)
      : level == 'Sedang'
          ? const Color(0xFFE0A030)
          : const Color(0xFFC8553D);
  String get mdpl => '${elevation.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.')} mdpl';
}

// Tinggi & level kesulitan bersifat perkiraan umum. Koordinat adalah titik puncak perkiraan.
final mountains = <Mountain>[
  Mountain('Semeru', 'Jawa Timur', 3676, 'Sulit', '3 hari 2 malam', 'Ranu Pani', LatLng(-8.1077, 112.9225),
      const Color(0xFF1B3B4B), const Color(0xFFE59A5B), 1.1, 'Atap Pulau Jawa',
      'Gunung tertinggi di Pulau Jawa, berada di kawasan Taman Nasional Bromo Tengger Semeru. Pendaki melewati danau Ranu Kumbolo sebelum menuju puncak Mahameru.',
      'Ranu Pani → Ranu Kumbolo → Kalimati → Arcopodo → Puncak Mahameru',
      'Pendakian memakai sistem izin dan kuota. Cek aturan resmi dan status gunung jauh hari sebelum berangkat.'),
  Mountain('Rinjani', 'Nusa Tenggara Barat', 3726, 'Sulit', '3 hari 2 malam', 'Sembalun / Senaru', LatLng(-8.4112, 116.4573),
      const Color(0xFF23304F), const Color(0xFFF0A36B), 2.4, 'Segara Anak di dalam kaldera',
      'Gunung api di Pulau Lombok dalam kawasan Taman Nasional Gunung Rinjani. Kaldera luas dengan danau Segara Anak menjadi daya tarik utamanya.',
      'Sembalun / Senaru → Plawangan → Puncak Rinjani',
      'Siapkan fisik dan cek status pendakian resmi. Cuaca di punggungan bisa berubah cepat.'),
  Mountain('Kerinci', 'Jambi', 3805, 'Sulit', '2-3 hari', 'Kersik Tuo', LatLng(-1.6970, 101.2640),
      const Color(0xFF16363A), const Color(0xFFD9895A), 3.2, 'Gunung api tertinggi di Indonesia',
      'Puncak tertinggi di Pulau Sumatra dan gunung api tertinggi di Indonesia. Basecamp di Kersik Tuo dikelilingi kebun teh.',
      'Kersik Tuo → Pintu Rimba → Shelter → Puncak Indrapura',
      'Jalur menanjak dan lembap. Bawa jas hujan dan sepatu dengan cengkeraman baik.'),
  Mountain('Slamet', 'Jawa Tengah', 3428, 'Sulit', '2 hari 1 malam', 'Bambangan', LatLng(-7.2417, 109.2083),
      const Color(0xFF2A2F4A), const Color(0xFFE88C5A), 4.1, 'Atap Jawa Tengah',
      'Gunung tertinggi di Jawa Tengah dan tertinggi kedua di Pulau Jawa. Jalurnya panjang dan menanjak, cocok untuk pendaki berpengalaman.',
      'Bambangan → Pos-pos pendakian → Plawangan → Puncak Slamet',
      'Bawa air secukupnya dan pakaian hangat. Suhu dekat puncak bisa sangat dingin.'),
  Mountain('Ciremai', 'Jawa Barat', 3078, 'Sulit', '2 hari 1 malam', 'Linggarjati / Palutungan / Apuy', LatLng(-6.8918, 108.4000),
      const Color(0xFF1E3A42), const Color(0xFFEBA060), 5.3, 'Atap Jawa Barat',
      'Gunung tertinggi di Jawa Barat, di perbatasan Kuningan dan Majalengka, kawasan Taman Nasional Gunung Ciremai.',
      'Linggarjati / Palutungan / Apuy → Pos-pos → Puncak Ciremai',
      'Pilih jalur sesuai kemampuan dan cek ketersediaan sumber air sebelum naik.'),
  Mountain('Gede', 'Jawa Barat', 2958, 'Sedang', '2 hari 1 malam', 'Cibodas', LatLng(-6.7806, 106.9842),
      const Color(0xFF1C4036), const Color(0xFFF0B070), 6.2, 'Alun-alun Suryakencana',
      'Bagian dari Taman Nasional Gede Pangrango. Padang edelweis Alun-alun Suryakencana menjadi tempat favorit berkemah.',
      'Cibodas → Telaga Biru → Air Panas → Kandang Badak → Puncak Gede',
      'Pendaftaran dan kuota diatur taman nasional. Daftar lebih awal, terutama akhir pekan.'),
  Mountain('Merbabu', 'Jawa Tengah', 3145, 'Sedang', '2 hari 1 malam', 'Selo / Wekas / Suwanting / Thekelan', LatLng(-7.4553, 110.4403),
      const Color(0xFF263D4A), const Color(0xFFEE9A62), 7.4, 'Sabana di atas awan',
      'Gunung di Jawa Tengah dengan sabana luas dan pemandangan Gunung Merapi di dekatnya.',
      'Selo / Wekas / Suwanting / Thekelan → Sabana → Puncak Merbabu',
      'Sabana terbuka tanpa pelindung angin. Bawa jaket tahan angin dan tenda yang kokoh.'),
  Mountain('Lawu', 'Jawa Tengah / Jawa Timur', 3265, 'Sedang', '2 hari 1 malam', 'Cemoro Sewu / Cemoro Kandang', LatLng(-7.6258, 111.1944),
      const Color(0xFF2D3350), const Color(0xFFE5935E), 8.5, 'Puncak Hargo Dumilah',
      'Gunung di perbatasan Jawa Tengah dan Jawa Timur. Jalur Cemoro Sewu dan Cemoro Kandang populer, dengan warung di dekat puncak.',
      'Cemoro Sewu → Pos 1-5 → Hargo Dalem → Puncak Hargo Dumilah',
      'Jalur berbatu dan menanjak. Hormati adat dan aturan setempat selama pendakian.'),
  Mountain('Papandayan', 'Jawa Barat', 2665, 'Mudah', '1-2 hari', 'Camp David, Garut', LatLng(-7.3192, 107.7311),
      const Color(0xFF1F4A44), const Color(0xFFF2B77A), 9.1, 'Kawah, hutan mati, dan edelweis',
      'Gunung api di Garut dengan kawah belerang, hutan mati, dan padang edelweis Tegal Alun. Cocok untuk pemula.',
      'Camp David → Kawah → Hutan Mati → Tegal Alun',
      'Hindari menghirup gas belerang terlalu lama dan ikuti rambu di area kawah.'),
];

// ───────────────────────── State bersama ─────────────────────────
final tabIndex = ValueNotifier<int>(0);
final levelFilter = ValueNotifier<String>('Semua');
final selected = ValueNotifier<Mountain?>(null);
final mapController = MapController();

void openDetail(BuildContext c, Mountain m) =>
    Navigator.push(c, MaterialPageRoute(builder: (_) => DetailPage(m)));

void showOnMap(Mountain m) {
  selected.value = m;
  tabIndex.value = 2;
  WidgetsBinding.instance.addPostFrameCallback((_) => mapController.move(m.summit, 9));
}

// ───────────────────────── Root ─────────────────────────
class JelajahApp extends StatelessWidget {
  const JelajahApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Jelajah Puncak',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: C.bg,
          colorScheme: ColorScheme.fromSeed(seedColor: C.forest),
        ),
        home: const SplashPage(),
      );
}

// ───────────────────────── Ilustrasi gunung (CustomPainter) ─────────────────────────
class _MtnPainter extends CustomPainter {
  final Color top, bottom;
  final double seed;
  _MtnPainter(this.top, this.bottom, this.seed);

  Path _ridge(Size s, double base, double amp, double f) {
    final p = Path()..moveTo(0, s.height);
    const n = 12;
    for (var i = 0; i <= n; i++) {
      final v = (math.sin(i * f + seed) + math.sin(i * f * 2.1 + seed * 1.7) * 0.5 + 1.5) / 3;
      p.lineTo(s.width * i / n, s.height * base - s.height * amp * v);
    }
    return p..lineTo(s.width, s.height)..close();
  }

  @override
  void paint(Canvas c, Size s) {
    final r = Offset.zero & s;
    c.drawRect(
        r,
        Paint()
          ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [top, bottom])
              .createShader(r));
    c.drawCircle(Offset(s.width * 0.72, s.height * 0.36), s.height * 0.085,
        Paint()..color = const Color(0xFFFFE2B8).withOpacity(0.9));
    c.drawPath(_ridge(s, 0.78, 0.34, 1.1), Paint()..color = Colors.white.withOpacity(0.2));
    c.drawPath(_ridge(s, 0.9, 0.3, 1.7), Paint()..color = Color.lerp(bottom, Colors.black, 0.4)!.withOpacity(0.75));
    c.drawPath(_ridge(s, 1.02, 0.26, 2.3), Paint()..color = Color.lerp(top, Colors.black, 0.55)!);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class MountainArt extends StatelessWidget {
  final Mountain m;
  final double? height;
  final Widget? child;
  const MountainArt(this.m, {super.key, this.height, this.child});

  @override
  Widget build(BuildContext context) {
    final art = Stack(fit: StackFit.expand, children: [
      CustomPaint(painter: _MtnPainter(m.sky1, m.sky2, m.seed)),
      const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.center, colors: [Color(0x66000000), Colors.transparent]),
        ),
      ),
      if (child != null) child!,
    ]);
    return height == null ? art : SizedBox(height: height, width: double.infinity, child: art);
  }
}

// ───────────────────────── Widget kecil ─────────────────────────
class Pill extends StatelessWidget {
  final String text;
  final Color color;
  final IconData? icon;
  const Pill(this.text, this.color, {super.key, this.icon});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[Icon(icon, size: 13, color: Colors.white), const SizedBox(width: 4)],
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700)),
        ]),
      );
}

// ───────────────────────── a. Splash ─────────────────────────
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  double opacity = 0;
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => opacity = 1);
    });
    Future.delayed(const Duration(milliseconds: 2800), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const MainShell(),
          transitionsBuilder: (_, a, __, c) => FadeTransition(opacity: a, child: c),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Stack(fit: StackFit.expand, children: [
          CustomPaint(painter: _MtnPainter(const Color(0xFF0F2A24), const Color(0xFFE59A5B), 2.2)),
          SafeArea(
            child: AnimatedOpacity(
              opacity: opacity,
              duration: const Duration(milliseconds: 1200),
              child: const Padding(
                padding: EdgeInsets.fromLTRB(28, 90, 28, 0),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.landscape, color: Colors.white, size: 44),
                  SizedBox(height: 18),
                  Text('Jelajah\nPuncak',
                      style: TextStyle(fontSize: 48, height: 1.0, fontWeight: FontWeight.w900, letterSpacing: -1.5, color: Colors.white)),
                  SizedBox(height: 12),
                  Text('Temukan jalur, taklukkan puncak.', style: TextStyle(fontSize: 16, color: Colors.white70)),
                ]),
              ),
            ),
          ),
        ]),
      );
}

// ───────────────────────── f. Bottom Navigation ─────────────────────────
class MainShell extends StatelessWidget {
  const MainShell({super.key});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
        valueListenable: tabIndex,
        builder: (_, i, __) => Scaffold(
          body: IndexedStack(index: i, children: const [DashboardPage(), ListPage(), MapPage(), AboutPage()]),
          bottomNavigationBar: NavigationBar(
            selectedIndex: i,
            onDestinationSelected: (n) => tabIndex.value = n,
            backgroundColor: Colors.white,
            indicatorColor: C.sun.withOpacity(0.18),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
              NavigationDestination(icon: Icon(Icons.landscape_outlined), selectedIcon: Icon(Icons.landscape), label: 'Jalur'),
              NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: 'Peta'),
              NavigationDestination(icon: Icon(Icons.info_outline), selectedIcon: Icon(Icons.info), label: 'Tentang'),
            ],
          ),
        ),
      );
}

// ───────────────────────── b. Dashboard ─────────────────────────
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  Widget _stat(String value, String label) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: C.line)),
          child: Column(children: [
            Text(value, style: h2),
            const SizedBox(height: 2),
            Text(label, style: small),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final sorted = [...mountains]..sort((a, b) => b.elevation.compareTo(a.elevation));
    final top = sorted.first;
    final starters = mountains.where((m) => m.level != 'Sulit').toList();

    return ListView(padding: const EdgeInsets.only(bottom: 28), children: [
      // Header
      ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
        child: SizedBox(
          height: 320,
          child: Stack(fit: StackFit.expand, children: [
            CustomPaint(painter: _MtnPainter(const Color(0xFF123A33), const Color(0xFFE59A5B), 1.3)),
            const SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(22, 22, 22, 0),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('HALO, PENDAKI',
                      style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 2.2, fontWeight: FontWeight.w700)),
                  SizedBox(height: 10),
                  Text('Cari puncak\nberikutnya.',
                      style: TextStyle(color: Colors.white, fontSize: 38, height: 1.05, fontWeight: FontWeight.w900, letterSpacing: -1)),
                ]),
              ),
            ),
          ]),
        ),
      ),
      // Statistik
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
        child: Row(children: [
          _stat('${mountains.length}', 'Gunung'),
          const SizedBox(width: 10),
          _stat('${top.elevation}', 'Tertinggi (mdpl)'),
          const SizedBox(width: 10),
          _stat('3', 'Pulau'),
        ]),
      ),
      // Puncak tertinggi
      const Padding(padding: EdgeInsets.fromLTRB(20, 28, 20, 12), child: Text('Puncak tertinggi', style: h2)),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: GestureDetector(
          onTap: () => openDetail(context, top),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: MountainArt(
              top,
              height: 210,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Pill('PUNCAK TERTINGGI', C.sun, icon: Icons.flag),
                  const SizedBox(height: 8),
                  Text('Gunung ${top.name}', style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900)),
                  Text('${top.mdpl} · ${top.province}', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                ]),
              ),
            ),
          ),
        ),
      ),
      // Level
      const Padding(padding: EdgeInsets.fromLTRB(20, 28, 20, 12), child: Text('Pilih sesuai level', style: h2)),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(children: [
          for (final lv in ['Mudah', 'Sedang', 'Sulit'])
            Expanded(
              child: GestureDetector(
                onTap: () {
                  levelFilter.value = lv;
                  tabIndex.value = 1;
                },
                child: Container(
                  margin: EdgeInsets.only(right: lv == 'Sulit' ? 0 : 10),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: C.line)),
                  child: Column(children: [
                    CircleAvatar(
                      radius: 6,
                      backgroundColor: mountains.firstWhere((m) => m.level == lv).levelColor,
                    ),
                    const SizedBox(height: 8),
                    Text(lv, style: const TextStyle(fontWeight: FontWeight.w800, color: C.ink)),
                    Text('${mountains.where((m) => m.level == lv).length} gunung', style: small),
                  ]),
                ),
              ),
            ),
        ]),
      ),
      // Untuk memulai
      const Padding(padding: EdgeInsets.fromLTRB(20, 28, 20, 12), child: Text('Cocok untuk memulai', style: h2)),
      SizedBox(
        height: 218,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: starters.length,
          separatorBuilder: (_, __) => const SizedBox(width: 14),
          itemBuilder: (_, i) {
            final m = starters[i];
            return GestureDetector(
              onTap: () => openDetail(context, m),
              child: Container(
                width: 190,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: C.line)),
                clipBehavior: Clip.antiAlias,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  MountainArt(m, height: 110),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(m.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: C.ink)),
                      const SizedBox(height: 2),
                      Text('${m.mdpl} · ${m.province}', maxLines: 1, overflow: TextOverflow.ellipsis, style: small),
                      const SizedBox(height: 8),
                      Pill(m.level, m.levelColor),
                    ]),
                  ),
                ]),
              ),
            );
          },
        ),
      ),
      // Tips
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: C.deep, borderRadius: BorderRadius.circular(22)),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.backpack_outlined, color: C.sun),
              SizedBox(width: 10),
              Text('Sebelum mendaki', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
            ]),
            SizedBox(height: 12),
            Text('•  Cek cuaca dan status jalur resmi\n•  Urus izin dan kuota pendakian\n•  Bawa air, jaket, headlamp, dan P3K\n•  Jangan meninggalkan sampah',
                style: TextStyle(color: Colors.white70, height: 1.8, fontSize: 14)),
          ]),
        ),
      ),
    ]);
  }
}

// ───────────────────────── d. List Informasi (CardView) ─────────────────────────
class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Padding(padding: EdgeInsets.fromLTRB(20, 16, 20, 4), child: Text('Jalur Pendakian', style: h1)),
          const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Text('Pilih gunung untuk melihat detail jalur.', style: body)),
          const SizedBox(height: 12),
          Expanded(
            child: ValueListenableBuilder<String>(
              valueListenable: levelFilter,
              builder: (_, f, __) {
                final list = mountains.where((m) => f == 'Semua' || m.level == f).toList();
                return Column(children: [
                  SizedBox(
                    height: 42,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        for (final lv in ['Semua', 'Mudah', 'Sedang', 'Sulit'])
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(lv),
                              selected: f == lv,
                              showCheckmark: false,
                              selectedColor: C.forest,
                              backgroundColor: Colors.white,
                              side: const BorderSide(color: C.line),
                              labelStyle: TextStyle(color: f == lv ? Colors.white : C.ink, fontWeight: FontWeight.w600),
                              onSelected: (_) => levelFilter.value = lv,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                      itemCount: list.length,
                      itemBuilder: (_, i) => MountainCard(list[i]),
                    ),
                  ),
                ]);
              },
            ),
          ),
        ]),
      );
}

class MountainCard extends StatelessWidget {
  final Mountain m;
  const MountainCard(this.m, {super.key});

  @override
  Widget build(BuildContext context) => Card(
        elevation: 0,
        color: Colors.white,
        margin: const EdgeInsets.only(bottom: 16),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22), side: const BorderSide(color: C.line)),
        child: InkWell(
          onTap: () => openDetail(context, m),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            MountainArt(
              m,
              height: 150,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Align(alignment: Alignment.topRight, child: Pill(m.level, m.levelColor)),
                  Text(m.mdpl, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                ]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Gunung ${m.name}', style: h2),
                const SizedBox(height: 2),
                Text('${m.province} · ${m.tagline}', style: small),
                const SizedBox(height: 12),
                Row(children: [
                  const Icon(Icons.schedule, size: 16, color: C.mute),
                  const SizedBox(width: 5),
                  Text(m.duration, style: small),
                  const SizedBox(width: 14),
                  const Icon(Icons.flag_outlined, size: 16, color: C.mute),
                  const SizedBox(width: 5),
                  Expanded(child: Text(m.basecamp, maxLines: 1, overflow: TextOverflow.ellipsis, style: small)),
                ]),
              ]),
            ),
          ]),
        ),
      );
}

// ───────────────────────── e. Detail Informasi ─────────────────────────
class DetailPage extends StatelessWidget {
  final Mountain m;
  const DetailPage(this.m, {super.key});

  Widget _stat(double w, IconData i, String k, String v) => Container(
        width: w,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: C.line)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(i, color: C.sun, size: 22),
          const SizedBox(height: 8),
          Text(k, style: small),
          const SizedBox(height: 2),
          Text(v, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: C.ink)),
        ]),
      );

  Widget _route() {
    final steps = m.route.split(' → ');
    return Column(children: [
      for (var i = 0; i < steps.length; i++)
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Column(children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(shape: BoxShape.circle, color: i == steps.length - 1 ? C.sun : C.forest),
            ),
            if (i < steps.length - 1) Container(width: 2, height: 22, color: C.line),
          ]),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(steps[i], style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: C.ink)),
            ),
          ),
        ]),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final w = (MediaQuery.of(context).size.width - 52) / 2;
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 300,
          backgroundColor: C.deep,
          foregroundColor: Colors.white,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsetsDirectional.only(start: 56, bottom: 16),
            title: Text('Gunung ${m.name}', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
            background: MountainArt(m),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(m.tagline, style: h1.copyWith(fontSize: 24)),
              const SizedBox(height: 12),
              Wrap(spacing: 8, runSpacing: 8, children: [
                Pill(m.level, m.levelColor, icon: Icons.trending_up),
                Pill(m.mdpl, C.forest, icon: Icons.terrain),
                Pill(m.province, C.mute, icon: Icons.place),
              ]),
              const SizedBox(height: 20),
              Wrap(spacing: 12, runSpacing: 12, children: [
                _stat(w, Icons.height, 'Ketinggian', m.mdpl),
                _stat(w, Icons.schedule, 'Durasi', m.duration),
                _stat(w, Icons.flag_outlined, 'Basecamp', m.basecamp),
                _stat(w, Icons.speed, 'Level', m.level),
              ]),
              const SizedBox(height: 28),
              const Text('Tentang gunung', style: h2),
              const SizedBox(height: 8),
              Text(m.about, style: body),
              const SizedBox(height: 28),
              const Text('Jalur pendakian', style: h2),
              const SizedBox(height: 14),
              _route(),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: C.sun.withOpacity(0.12), borderRadius: BorderRadius.circular(16)),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.lightbulb_outline, color: C.sun),
                  const SizedBox(width: 12),
                  Expanded(child: Text(m.tips, style: const TextStyle(fontSize: 14, height: 1.5, color: C.ink))),
                ]),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    showOnMap(m);
                  },
                  style: FilledButton.styleFrom(
                      backgroundColor: C.forest, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  icon: const Icon(Icons.map_outlined),
                  label: const Text('Lihat di peta', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

// ───────────────────────── c. Maps (flutter_map) ─────────────────────────
class MapPage extends StatelessWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context) => Stack(children: [
        FlutterMap(
          mapController: mapController,
          options: MapOptions(
            initialCenter: LatLng(-5.0, 112.0),
            initialZoom: 4.6,
            minZoom: 3,
            maxZoom: 16,
            interactionOptions: InteractionOptions(flags: InteractiveFlag.all & ~InteractiveFlag.rotate),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.jelajah_puncak',
            ),
            MarkerLayer(markers: [
              for (final m in mountains)
                Marker(
                  point: m.summit,
                  width: 46,
                  height: 46,
                  child: GestureDetector(
                    onTap: () => selected.value = m,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: m.levelColor,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: const Icon(Icons.terrain, color: Colors.white, size: 22),
                    ),
                  ),
                ),
            ]),
            RichAttributionWidget(attributions: [TextSourceAttribution('© OpenStreetMap contributors')]),
          ],
        ),
        SafeArea(
          child: Align(
            alignment: Alignment.topLeft,
            child: Container(
              margin: const EdgeInsets.all(14),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: const Text('Peta Puncak', style: TextStyle(fontWeight: FontWeight.w800, color: C.ink)),
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 16,
          child: ValueListenableBuilder<Mountain?>(
            valueListenable: selected,
            builder: (context, m, _) => Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: C.line)),
              child: m == null
                  ? const Text('Ketuk pin untuk melihat info gunung.', style: small)
                  : Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Gunung ${m.name}', style: h2),
                          const SizedBox(height: 2),
                          Text('${m.mdpl} · ${m.province}', style: small),
                          const SizedBox(height: 8),
                          Pill(m.level, m.levelColor),
                        ]),
                      ),
                      FilledButton(
                        onPressed: () => openDetail(context, m),
                        style: FilledButton.styleFrom(backgroundColor: C.forest),
                        child: const Text('Detail'),
                      ),
                    ]),
            ),
          ),
        ),
      ]);
}

// ───────────────────────── g. About ─────────────────────────
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Widget _item(IconData i, String t) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(children: [
          Icon(i, size: 20, color: C.sun),
          const SizedBox(width: 12),
          Expanded(child: Text(t, style: const TextStyle(fontSize: 14.5, color: C.ink))),
        ]),
      );

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.only(bottom: 28), children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
          child: SizedBox(
            height: 240,
            child: Stack(fit: StackFit.expand, children: [
              CustomPaint(painter: _MtnPainter(const Color(0xFF0F2A24), const Color(0xFFE59A5B), 4.4)),
              const SafeArea(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(22, 24, 22, 0),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Jelajah Puncak',
                        style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -1)),
                    SizedBox(height: 4),
                    Text('Versi 1.0.0', style: TextStyle(color: Colors.white70)),
                  ]),
                ),
              ),
            ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Tentang aplikasi', style: h2),
            const SizedBox(height: 8),
            const Text(
                'Jelajah Puncak adalah aplikasi informasi jalur pendakian gunung di Indonesia: ringkasan gunung, jalur, tips, dan lokasi puncak di peta.',
                style: body),
            const SizedBox(height: 24),
            const Text('Fitur', style: h2),
            const SizedBox(height: 12),
            _item(Icons.dashboard_outlined, 'Dashboard ringkasan dan pilihan level'),
            _item(Icons.view_agenda_outlined, 'Daftar gunung dengan kartu dan filter'),
            _item(Icons.article_outlined, 'Detail jalur, tips, dan basecamp'),
            _item(Icons.map_outlined, 'Peta lokasi puncak (flutter_map)'),
            const SizedBox(height: 14),
            const Text('Teknologi', style: h2),
            const SizedBox(height: 8),
            const Text('Flutter · flutter_map · latlong2\nPeta: © OpenStreetMap contributors', style: body),
            const SizedBox(height: 14),
            const Text(
                'Catatan: tinggi, level, dan durasi bersifat perkiraan umum. Selalu cek aturan, kuota, dan status pendakian resmi dari pengelola sebelum berangkat.',
                style: small),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: C.deep, borderRadius: BorderRadius.circular(22)),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.copyright, color: C.sun),
                SizedBox(height: 10),
                Text('Copyright by', style: TextStyle(color: Colors.white60, fontSize: 12)),
                SizedBox(height: 4),
                Text('Robby Mochammad Iqbal', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800)),
                SizedBox(height: 2),
                Text('24552011270', style: TextStyle(color: Colors.white, letterSpacing: 1.4, fontSize: 15)),
                SizedBox(height: 10),
                Text('Kelas TIF RM 24 A', style: TextStyle(color: Colors.white60, fontSize: 13)),
              ]),
            ),
          ]),
        ),
      ]);
}