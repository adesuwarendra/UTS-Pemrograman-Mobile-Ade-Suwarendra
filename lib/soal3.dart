import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// ====== Warna Global ======
const Color kUngu = Color(0xFF6D3FE0);
const Color kUnguGelap = Color(0xFF3F2397);
const Color kUnguMuda = Color(0xFFEDE7FF);
const Color kUnguPucat = Color(0xFFB9A6F5);
const Color kHijau = Color(0xFF2E9E5B);
const Color kHijauMuda = Color(0xFFDDF5E5);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Seminar Kampus',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kUngu),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// =====================================================
// PAINTER & DEKORASI
// =====================================================

// Siluet gedung + bukit di bagian bawah halaman
class KotaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gedung = Paint()..color = const Color(0xFFE6E0FA);
    final jendela = Paint()..color = const Color(0xFFF3F0FF);
    final bukit = Paint()..color = const Color(0xFFDDD5F6);

    // [x (fraksi), lebar (fraksi), tinggi]
    final data = [
      [0.00, 0.13, 60.0],
      [0.11, 0.11, 38.0],
      [0.26, 0.17, 85.0],
      [0.50, 0.15, 55.0],
      [0.62, 0.17, 95.0],
      [0.82, 0.18, 50.0],
    ];

    for (final d in data) {
      final x = size.width * d[0];
      final w = size.width * d[1];
      final h = d[2];
      final top = size.height - h;
      canvas.drawRRect(
        RRect.fromRectAndCorners(Rect.fromLTWH(x, top, w, h),
            topLeft: const Radius.circular(4),
            topRight: const Radius.circular(4)),
        gedung,
      );
      // jendela
      final baris = (h / 20).floor() - 1;
      for (int r = 0; r < baris; r++) {
        for (int c = 0; c < 2; c++) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(x + w * 0.2 + c * w * 0.4, top + 10 + r * 20,
                  w * 0.22, 10),
              const Radius.circular(2),
            ),
            jendela,
          );
        }
      }
    }

    // bukit
    final p = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, size.height - 14)
      ..quadraticBezierTo(size.width * 0.3, size.height - 40,
          size.width * 0.55, size.height - 18)
      ..quadraticBezierTo(size.width * 0.8, size.height + 2, size.width,
          size.height - 20)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(p, bukit);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Mikrofon untuk header beranda
class MikrofonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final isi = Paint()..color = const Color(0xFFC9B8F8);
    final gelap = Paint()..color = const Color(0xFF9B83E8);
    final garis = Paint()
      ..color = const Color(0xFF9B83E8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    final kisi = Paint()
      ..color = const Color(0x66FFFFFF)
      ..strokeWidth = 1.5;

    // kapsul
    final kapsul = RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - 15, 0, 30, 50),
      const Radius.circular(15),
    );
    canvas.drawRRect(kapsul, isi);
    // kisi-kisi
    for (double y = 12; y < 46; y += 9) {
      canvas.drawLine(Offset(cx - 13, y), Offset(cx + 13, y), kisi);
    }
    canvas.drawLine(Offset(cx, 2), Offset(cx, 48), kisi);

    // lengkung penyangga
    canvas.drawArc(
      Rect.fromLTWH(cx - 24, 18, 48, 48),
      0,
      3.14159,
      false,
      garis,
    );
    // batang + dudukan
    canvas.drawLine(Offset(cx, 66), Offset(cx, 82), garis);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 18, 82, 36, 7),
        const Radius.circular(4),
      ),
      gelap,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Percikan di sekeliling titik pusat
class SparklePainter extends CustomPainter {
  final double radius;
  SparklePainter({this.radius = 60});

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final warna = [
      const Color(0xFFFFB84D),
      kUngu,
      const Color(0xFFFFB84D),
      kUnguPucat,
      kUngu,
      const Color(0xFFFFB84D),
    ];
    final sudut = [-2.2, -0.9, 0.2, 1.1, 2.3, 3.4];
    for (int i = 0; i < sudut.length; i++) {
      final paint = Paint()
        ..color = warna[i]
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round;
      final dx = _cos(sudut[i]);
      final dy = _sin(sudut[i]);
      final a = c + Offset(dx, dy) * radius;
      if (i % 2 == 0) {
        canvas.drawLine(a, a + Offset(dx, dy) * 8, paint);
      } else {
        canvas.drawCircle(a, 2.5, paint);
      }
    }
  }

  double _cos(double x) => _taylor(x + 1.5707963);
  double _sin(double x) => _taylor(x);

  // sinus sederhana (supaya tidak perlu import dart:math)
  double _taylor(double x) {
    while (x > 3.14159) {
      x -= 6.28318;
    }
    while (x < -3.14159) {
      x += 6.28318;
    }
    final x3 = x * x * x;
    final x5 = x3 * x * x;
    final x7 = x5 * x * x;
    return x - x3 / 6 + x5 / 120 - x7 / 5040;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Lapisan gelombang transparan di header
class GelombangOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()..color = const Color(0x14FFFFFF);
    final p2 = Paint()..color = const Color(0x0DFFFFFF);

    final a = Path()
      ..moveTo(0, size.height * 0.55)
      ..quadraticBezierTo(size.width * 0.3, size.height * 0.35,
          size.width * 0.6, size.height * 0.6)
      ..quadraticBezierTo(size.width * 0.85, size.height * 0.78, size.width,
          size.height * 0.5)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(a, p1);

    final b = Path()
      ..moveTo(0, size.height * 0.75)
      ..quadraticBezierTo(size.width * 0.4, size.height * 0.5,
          size.width * 0.7, size.height * 0.8)
      ..quadraticBezierTo(size.width * 0.9, size.height * 0.95, size.width,
          size.height * 0.7)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(b, p2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final p = Path();
    p.lineTo(0, size.height - 30);
    p.quadraticBezierTo(
        size.width * 0.25, size.height, size.width * 0.5, size.height - 20);
    p.quadraticBezierTo(
        size.width * 0.8, size.height - 45, size.width, size.height - 15);
    p.lineTo(size.width, 0);
    p.close();
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// =====================================================
// WIDGET UMUM
// =====================================================

// Latar halaman: gradasi lavender + siluet kota
class PageBg extends StatelessWidget {
  final Widget child;
  const PageBg({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF7F5FF), Color(0xFFEAE5FC)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 130,
            child: CustomPaint(painter: KotaPainter()),
          ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

class WaveHeader extends StatelessWidget {
  final double height;
  final Widget child;

  const WaveHeader({super.key, required this.height, required this.child});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return ClipPath(
      clipper: _WaveClipper(),
      child: Container(
        height: height + top,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [kUnguGelap, kUngu],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: GelombangOverlayPainter())),
            Padding(
              padding: EdgeInsets.fromLTRB(16, top + 10, 16, 0),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}

class IconBox extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color warna;
  final Color warnaIcon;

  const IconBox({
    super.key,
    required this.icon,
    this.size = 40,
    this.warna = kUnguMuda,
    this.warnaIcon = kUngu,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(icon, color: warnaIcon, size: size * 0.5),
    );
  }
}

class Chip2 extends StatelessWidget {
  final String text;
  final bool titik;

  const Chip2({super.key, required this.text, this.titik = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: kHijauMuda,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (titik)
            const Padding(
              padding: EdgeInsets.only(right: 4),
              child: Icon(Icons.circle, size: 6, color: kHijau),
            ),
          Text(text,
              style: const TextStyle(
                  fontSize: 9, color: kHijau, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// Tombol ungu bergradasi
class TombolUtama extends StatelessWidget {
  final String teks;
  final IconData? icon;
  final VoidCallback onTap;

  const TombolUtama(
      {super.key, required this.teks, required this.onTap, this.icon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(colors: [Color(0xFF7B4DF0), kUngu]),
          boxShadow: const [
            BoxShadow(
                color: Color(0x446D3FE0), blurRadius: 8, offset: Offset(0, 3)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(teks,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13)),
            if (icon != null) ...[
              const SizedBox(width: 6),
              Icon(icon, size: 16, color: Colors.white),
            ],
          ],
        ),
      ),
    );
  }
}

class TombolOutline extends StatelessWidget {
  final String teks;
  final VoidCallback onTap;

  const TombolOutline({super.key, required this.teks, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: kUngu, width: 1.4),
        ),
        child: Text(teks,
            style: const TextStyle(
                color: kUngu, fontWeight: FontWeight.bold, fontSize: 13)),
      ),
    );
  }
}

BoxDecoration kartu({Color warna = Colors.white, Color? border}) {
  return BoxDecoration(
    color: warna,
    borderRadius: BorderRadius.circular(16),
    border: border != null ? Border.all(color: border, width: 1.6) : null,
    boxShadow: const [
      BoxShadow(color: Color(0x14000000), blurRadius: 10, offset: Offset(0, 3)),
    ],
  );
}

// =====================================================
// HALAMAN 1 : BERANDA
// =====================================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tab = 0;

  void _bukaTiket() {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const Langkah1Page()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageBg(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // ===== Header =====
            WaveHeader(
              height: 200,
              child: Stack(
                children: [
                  // Mikrofon
                  Positioned(
                    right: 14,
                    bottom: 34,
                    child: SizedBox(
                      width: 60,
                      height: 90,
                      child: CustomPaint(painter: MikrofonPainter()),
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0x33FFFFFF),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: const Icon(Icons.school,
                            color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Seminar Kampus',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15)),
                            Text(
                                'Temukan seminar terbaik\nuntuk pengembangan diri',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 9)),
                          ],
                        ),
                      ),
                      // Lonceng + titik oranye
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: const BoxDecoration(
                              color: Color(0x33FFFFFF),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.notifications_none,
                                color: Colors.white, size: 18),
                          ),
                          Positioned(
                            right: 2,
                            top: 2,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                shape: BoxShape.circle,
                                border:
                                Border.all(color: kUngu, width: 1.2),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Toggle
                  Transform.translate(
                    offset: const Offset(0, -6),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE4DDFA),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Row(
                        children: [
                          _TabItem(
                            icon: Icons.calendar_today,
                            label: 'Seminar',
                            aktif: _tab == 0,
                            onTap: () => setState(() => _tab = 0),
                          ),
                          _TabItem(
                            icon: Icons.laptop_mac,
                            label: 'Workshop',
                            aktif: _tab == 1,
                            onTap: () => setState(() => _tab = 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  const Text('Seminar & Workshop',
                      style: TextStyle(fontSize: 10, color: Colors.black54)),
                  const SizedBox(height: 2),
                  const Text('Temukan Acara',
                      style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF2A1B63))),
                  const Text('Pilih acara yang ingin kamu ikuti.',
                      style: TextStyle(fontSize: 11, color: Colors.black54)),
                  const SizedBox(height: 6),
                  // Aksen garis
                  Row(
                    children: [
                      Container(
                        width: 22,
                        height: 3,
                        decoration: BoxDecoration(
                          color: kUngu,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      const SizedBox(width: 3),
                      Container(
                        width: 6,
                        height: 3,
                        decoration: BoxDecoration(
                          color: kUnguPucat,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  _EventCard(
                    icon: Icons.event_note,
                    judul: 'Seminar AI untuk Pemula',
                    deskripsi: 'Seminar teknologi dan AI.',
                    onTap: _bukaTiket,
                  ),
                  const SizedBox(height: 12),
                  _EventCard(
                    icon: Icons.palette,
                    judul: 'Workshop Flutter',
                    deskripsi: 'Belajar membuat aplikasi.',
                    onTap: _bukaTiket,
                  ),
                  const SizedBox(height: 12),

                  // Kartu pendaftaran seminar
                  InkWell(
                    onTap: _bukaTiket,
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE4DDFA),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Row(
                        children: [
                          CircleAvatar(
                            radius: 14,
                            backgroundColor: kUngu,
                            child: Text('!',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14)),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Pendaftaran Seminar',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold)),
                                Text(
                                    'Pilih salah satu acara untuk melanjutkan',
                                    style: TextStyle(
                                        fontSize: 10, color: Colors.black54)),
                              ],
                            ),
                          ),
                          Icon(Icons.chevron_right, color: Colors.black54),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Center(
                    child: Text('© Seminar Kampus • 2026',
                        style: TextStyle(fontSize: 10, color: Colors.black45)),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool aktif;
  final VoidCallback onTap;

  const _TabItem({
    required this.icon,
    required this.label,
    required this.aktif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: aktif ? kUngu : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 13, color: aktif ? Colors.white : kUngu),
              const SizedBox(width: 6),
              Text(label,
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: aktif ? Colors.white : kUngu)),
            ],
          ),
        ),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  final IconData icon;
  final String judul;
  final String deskripsi;
  final VoidCallback onTap;

  const _EventCard({
    required this.icon,
    required this.judul,
    required this.deskripsi,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      decoration: kartu(),
      child: Column(
        children: [
          Row(
            children: [
              IconBox(icon: icon, size: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(judul,
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.bold)),
                    Text(deskripsi,
                        style: const TextStyle(
                            fontSize: 10, color: Colors.black54)),
                    const SizedBox(height: 6),
                    const Chip2(text: 'Pendaftaran Dibuka', titik: true),
                  ],
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              onTap: onTap,
              child: const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Pilih acara',
                        style: TextStyle(
                            fontSize: 10,
                            color: kUngu,
                            fontWeight: FontWeight.bold)),
                    Icon(Icons.chevron_right, size: 14, color: kUngu),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// KERANGKA LANGKAH 1 & 2
// =====================================================
class StepScaffold extends StatelessWidget {
  final String judulHeader;
  final double progress;
  final String footer;
  final Widget isi;

  const StepScaffold({
    super.key,
    required this.judulHeader,
    required this.progress,
    required this.footer,
    required this.isi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageBg(
        child: Column(
          children: [
            WaveHeader(
              height: 90,
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back,
                        color: Colors.white, size: 20),
                  ),
                  Expanded(
                    child: Text(judulHeader,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold)),
                  ),
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      color: Color(0x33FFFFFF),
                      shape: BoxShape.circle,
                    ),
                    child:
                    const Icon(Icons.check, color: Colors.white, size: 16),
                  ),
                ],
              ),
            ),
            // Progress bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 4,
                  color: kUngu,
                  backgroundColor: const Color(0xFFDDD5F6),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: isi,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                  bottom: 12 + MediaQuery.of(context).padding.bottom),
              child: Text(footer,
                  style: const TextStyle(fontSize: 10, color: Colors.black45)),
            ),
          ],
        ),
      ),
    );
  }
}

class _JudulBagian extends StatelessWidget {
  final IconData icon;
  final String judul;
  final String sub;

  const _JudulBagian(
      {required this.icon, required this.judul, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconBox(icon: icon, size: 38),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(judul,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2A1B63))),
            Text(sub,
                style: const TextStyle(fontSize: 10, color: Colors.black54)),
          ],
        ),
      ],
    );
  }
}

// Gambar acara (laptop di atas kotak ungu)
class _GambarAcara extends StatelessWidget {
  const _GambarAcara();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFC9B8F8), Color(0xFF8E6FEA)],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.laptop_mac, color: Colors.white, size: 32),
    );
  }
}

// =====================================================
// HALAMAN 2 : LANGKAH 1 - PILIH TIKET
// =====================================================
class Langkah1Page extends StatelessWidget {
  const Langkah1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return StepScaffold(
      judulHeader: 'Langkah 1 dari 2',
      progress: 0.5,
      footer: 'Langkah 1 • Pilih Tiket',
      isi: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _JudulBagian(
            icon: Icons.confirmation_number_outlined,
            judul: 'Pilih Tiket',
            sub: 'Periksa acara pilihanmu sebelum melanjutkan',
          ),
          const SizedBox(height: 14),

          // Acara terpilih
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE9E3FB),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                _GambarAcara(),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ACARA DIPILIH',
                        style: TextStyle(
                            fontSize: 8,
                            color: kUngu,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5)),
                    SizedBox(height: 2),
                    Text('Seminar AI untuk\nPemula',
                        style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          const Text('Pilih Jenis Tiket',
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2A1B63))),
          const Text('Tiket yang tersedia untuk acara ini.',
              style: TextStyle(fontSize: 10, color: Colors.black54)),
          const SizedBox(height: 10),

          // Tiket Reguler (terpilih, border ungu)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: kartu(border: kUngu),
            child: const Row(
              children: [
                IconBox(icon: Icons.confirmation_number_outlined, size: 36),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tiket Reguler',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold)),
                      Text('Akses mengikuti seminar',
                          style:
                          TextStyle(fontSize: 10, color: Colors.black54)),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Chip2(text: 'Gratis'),
                    SizedBox(height: 6),
                    CircleAvatar(
                      radius: 9,
                      backgroundColor: kUngu,
                      child: Icon(Icons.check, size: 12, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Info tiket
          Container(
            padding: const EdgeInsets.all(12),
            decoration: kartu(),
            child: const Row(
              children: [
                IconBox(
                  icon: Icons.workspace_premium,
                  size: 34,
                  warna: Color(0xFFFFF1D6),
                  warnaIcon: Colors.orange,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tiket Reguler tersedia',
                          style: TextStyle(
                              fontSize: 11, fontWeight: FontWeight.bold)),
                      Text('Biaya pendaftaran Rp0',
                          style:
                          TextStyle(fontSize: 10, color: Colors.black54)),
                    ],
                  ),
                ),
                Icon(Icons.info, size: 16, color: kUnguPucat),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: TombolOutline(
                  teks: 'Batal',
                  onTap: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: TombolUtama(
                  teks: 'Lanjut',
                  icon: Icons.arrow_forward,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const Langkah2Page()),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// =====================================================
// HALAMAN 3 : LANGKAH 2 - PERIKSA DATA
// =====================================================
class Langkah2Page extends StatelessWidget {
  const Langkah2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return StepScaffold(
      judulHeader: 'Langkah 2 dari 2',
      progress: 1.0,
      footer: 'Langkah 2 • Konfirmasi',
      isi: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _JudulBagian(
            icon: Icons.description_outlined,
            judul: 'Periksa Data',
            sub: 'Pastikan data kamu sudah benar.',
          ),
          const SizedBox(height: 14),

          // Ringkasan pendaftaran
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: kartu(),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ringkasan Pendaftaran',
                    style:
                    TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Row(
                  children: [
                    _GambarAcara(),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Acara yang dipilih',
                              style: TextStyle(
                                  fontSize: 8, color: Colors.black54)),
                          Text('Seminar AI untuk Pemula',
                              style: TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.bold)),
                          SizedBox(height: 6),
                          Text('Jenis Tiket',
                              style: TextStyle(
                                  fontSize: 8, color: Colors.black54)),
                          Text('Reguler (Gratis)',
                              style: TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Data sudah diperiksa
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kHijauMuda,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFB7E4C7)),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 10,
                  backgroundColor: kHijau,
                  child: Icon(Icons.check, size: 12, color: Colors.white),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Data sudah diperiksa',
                          style: TextStyle(
                              fontSize: 11, fontWeight: FontWeight.bold)),
                      Text('Pendaftaran siap dikonfirmasi.',
                          style:
                          TextStyle(fontSize: 10, color: Colors.black54)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: TombolOutline(
                  teks: 'Kembali',
                  onTap: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: TombolUtama(
                  teks: 'Daftar',
                  icon: Icons.arrow_forward,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const SuksesPage()),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Dekorasi centang dengan percikan
          Center(
            child: SizedBox(
              width: 140,
              height: 90,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: const Size(140, 90),
                    painter: SparklePainter(radius: 40),
                  ),
                  Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE4DDFA),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child:
                        const Icon(Icons.check, color: kUngu, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

// =====================================================
// HALAMAN 4 : PENDAFTARAN BERHASIL
// =====================================================
class SuksesPage extends StatelessWidget {
  const SuksesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageBg(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 140),
            child: Column(
              children: [
                // Ikon sukses + percikan
                SizedBox(
                  width: 200,
                  height: 170,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: const Size(200, 170),
                        painter: SparklePainter(radius: 78),
                      ),
                      Container(
                        width: 120,
                        height: 120,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE4DDFA),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Container(
                            width: 92,
                            height: 92,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: CircleAvatar(
                                radius: 33,
                                backgroundColor: kHijau,
                                child: Icon(Icons.check,
                                    color: Colors.white, size: 40),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Text('Pendaftaran Berhasil',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2A1B63))),
                const SizedBox(height: 6),
                const Text(
                  'Selamat! Pendaftaran seminar kamu\ntelah berhasil diselesaikan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, color: Colors.black54),
                ),
                const SizedBox(height: 22),

                // Acara terdaftar
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: kartu(),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          IconBox(icon: Icons.event, size: 40),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('ACARA TERDAFTAR',
                                  style: TextStyle(
                                      fontSize: 8,
                                      color: Colors.black54,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5)),
                              SizedBox(height: 2),
                              Text('Seminar AI untuk Pemula',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 7),
                          decoration: BoxDecoration(
                            color: kUnguMuda,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('Lihat Detail',
                                  style: TextStyle(
                                      fontSize: 10,
                                      color: kUngu,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(width: 4),
                              Icon(Icons.chevron_right,
                                  size: 14, color: kUngu),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Tombol Ke Beranda
                TombolUtama(
                  teks: 'Ke Beranda',
                  icon: Icons.south_west,
                  onTap: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                ),
                const SizedBox(height: 14),

                // Info penting
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9E3FB),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    children: [
                      IconBox(
                        icon: Icons.lightbulb,
                        size: 34,
                        warna: Color(0xFFFFF1D6),
                        warnaIcon: Colors.amber,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Info Penting',
                                style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold)),
                            Text(
                                'Tiket dan informasi acara telah\ndikirim ke email kamu.',
                                style: TextStyle(
                                    fontSize: 10, color: Colors.black54)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}