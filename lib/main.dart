import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// ====== Warna Global ======
const Color kUngu = Color(0xFF6D3FE0);
const Color kUnguGelap = Color(0xFF4F2BB8);
const Color kUnguMuda = Color(0xFFEDE7FF);
const Color kBackground = Color(0xFFF6F3FF);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LMS Kampus',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kUngu),
        scaffoldBackgroundColor: kBackground,
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

// Data kelas (hanya untuk tampilan)
class Kelas {
  final String judul;
  final String dosen;
  final IconData icon;
  final Color warna;

  const Kelas(this.judul, this.dosen, this.icon, this.warna);
}

// =====================================================
// HALAMAN UTAMA (Header + Isi + Bottom Navigation)
// =====================================================
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _tab = 0; // 0 = Jelajah, 1 = Tersimpan
  bool _loading = false;

  final List<Kelas> _tersimpan = [
    const Kelas('Basis Data', 'Sinta', Icons.storage, Color(0xFF6D3FE0)),
    const Kelas('Pemrograman Flutter', 'Andi', Icons.flutter_dash,
        Color(0xFF1E88E5)),
  ];

  // Tombol "Coba Lagi": tampilkan loading sebentar
  void _coba() {
    setState(() => _loading = true);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _loading = false);
    });
  }

  void _hapus(int index) {
    setState(() => _tersimpan.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const _Header(),
          Expanded(
            child: _tab == 0
                ? JelajahPage(isLoading: _loading, onRetry: _coba)
                : TersimpanPage(daftar: _tersimpan, onHapus: _hapus),
          ),
          _BottomBar(
            tab: _tab,
            jumlah: _tersimpan.length,
            onChanged: (i) => setState(() => _tab = i),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// HEADER UNGU BERGELOMBANG
// =====================================================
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

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return ClipPath(
      clipper: _WaveClipper(),
      child: Container(
        height: 130 + top,
        padding: EdgeInsets.only(top: top + 12, left: 20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [kUnguGelap, kUngu],
          ),
        ),
        child: Align(
          alignment: Alignment.topLeft,
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.school, color: kUngu, size: 22),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LMS Kampus',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15)),
                  Text('Future of Learning',
                      style: TextStyle(color: Colors.white70, fontSize: 10)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================
// TAB JELAJAH : ERROR & LOADING
// =====================================================
class JelajahPage extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onRetry;

  const JelajahPage({super.key, required this.isLoading, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return isLoading ? const _LoadingView() : _ErrorView(onRetry: onRetry);
  }
}

// Tampilan gagal memuat
class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              const Icon(Icons.cloud, size: 130, color: Color(0xFFC9B8F5)),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    color: Colors.redAccent,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Tidak dapat memuat\nkelas dari server',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Periksa koneksi internetmu\ndan coba lagi.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Coba Lagi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: kUngu,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Kelas tersimpan tetap dapat dibuka.',
            style: TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// Tampilan loading
class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.laptop_mac, size: 140, color: Color(0xFFC9B8F5)),
        SizedBox(height: 20),
        CircularProgressIndicator(color: kUngu),
        SizedBox(height: 20),
        Text(
          'Menghubungkan kembali...',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 6),
        Text(
          'Memuat daftar kelas dari server...',
          style: TextStyle(fontSize: 11, color: Colors.grey),
        ),
      ],
    );
  }
}

// =====================================================
// TAB TERSIMPAN : 2 KELAS / 1 KELAS / KOSONG
// =====================================================
class TersimpanPage extends StatelessWidget {
  final List<Kelas> daftar;
  final void Function(int index) onHapus;

  const TersimpanPage({super.key, required this.daftar, required this.onHapus});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Judul + chip jumlah
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Kelas Tersimpan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: kUnguMuda,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('${daftar.length} kelas',
                    style: const TextStyle(
                        fontSize: 10,
                        color: kUngu,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 14),

          Expanded(
            child: daftar.isEmpty
                ? const _EmptyView()
                : ListView(
              children: [
                // 2 kelas -> banner offline, 1 kelas -> banner hijau
                if (daftar.length >= 2)
                  const _InfoBox(
                    warna: Color(0xFFFFF1D6),
                    icon: Icons.wifi,
                    iconWarna: Colors.orange,
                    judul: 'Mode Offline',
                    isi:
                    'Menampilkan informasi kelas\ndari penyimpanan lokal (SQLite).',
                  )
                else
                  const _InfoBox(
                    warna: Color(0xFFDDF5E5),
                    icon: Icons.cloud_done_outlined,
                    iconWarna: Colors.green,
                    judul: 'Disimpan di perangkat',
                    isi:
                    'Informasi kelas favorit tersedia\nmeskipun tanpa internet.',
                  ),
                const SizedBox(height: 12),
                for (int i = 0; i < daftar.length; i++)
                  _KelasCard(kelas: daftar[i], onHapus: () => onHapus(i)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final Color warna;
  final IconData icon;
  final Color iconWarna;
  final String judul;
  final String isi;

  const _InfoBox({
    required this.warna,
    required this.icon,
    required this.iconWarna,
    required this.judul,
    required this.isi,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconWarna, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: iconWarna)),
                const SizedBox(height: 2),
                Text(isi,
                    style: const TextStyle(fontSize: 10, color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KelasCard extends StatelessWidget {
  final Kelas kelas;
  final VoidCallback onHapus;

  const _KelasCard({required this.kelas, required this.onHapus});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          // Gambar kelas (icon sebagai pengganti)
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: kelas.warna,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(kelas.icon, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(kelas.judul,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.person_outline,
                        size: 13, color: Colors.grey),
                    const SizedBox(width: 3),
                    Text(kelas.dosen,
                        style:
                        const TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
          // Tombol Hapus
          InkWell(
            onTap: onHapus,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE5E5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Column(
                children: [
                  Icon(Icons.delete_outline, color: Colors.red, size: 18),
                  Text('Hapus',
                      style: TextStyle(fontSize: 8, color: Colors.red)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Tampilan kosong
class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(Icons.inventory_2, size: 130, color: Color(0xFF9DB8F5)),
              Positioned(
                top: -14,
                right: 10,
                child: Icon(Icons.star_rounded, size: 40, color: Colors.amber),
              ),
            ],
          ),
          SizedBox(height: 20),
          Text(
            'Belum ada kelas\ntersimpan',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Simpan kelas favorit dari tab Jelajah\nagar informasinya tersedia secara offline.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// BOTTOM NAVIGATION (custom)
// =====================================================
class _BottomBar extends StatelessWidget {
  final int tab;
  final int jumlah;
  final ValueChanged<int> onChanged;

  const _BottomBar({
    required this.tab,
    required this.jumlah,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 10, 20, 10 + MediaQuery.of(context).padding.bottom),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Color(0x1A000000), blurRadius: 10, offset: Offset(0, -2)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _NavItem(
              icon: Icons.explore_outlined,
              label: 'Jelajah',
              aktif: tab == 0,
              onTap: () => onChanged(0),
            ),
          ),
          Expanded(
            child: _NavItem(
              icon: Icons.bookmark,
              label: 'Tersimpan ($jumlah)',
              aktif: tab == 1,
              onTap: () => onChanged(1),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool aktif;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.aktif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 70,
            height: 30,
            decoration: BoxDecoration(
              color: aktif ? kUngu : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon,
                size: 18, color: aktif ? Colors.white : Colors.grey),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: aktif ? FontWeight.bold : FontWeight.normal,
              color: aktif ? kUngu : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}