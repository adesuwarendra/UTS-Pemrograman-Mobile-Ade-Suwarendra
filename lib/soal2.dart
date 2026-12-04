
import 'package:flutter/material.dart';

void main() {
  runApp(const LMSApp());
}

// ==========================================
// WARNA APLIKASI
// ==========================================

const Color primaryPurple = Color(0xFF6935D3);
const Color darkPurple = Color(0xFF4220A0);
const Color lightPurple = Color(0xFFF1EDFF);
const Color backgroundColor = Color(0xFFF8F6FF);
const Color softPurple = Color(0xFFE5DCFF);

// ==========================================
// MAIN APPLICATION
// ==========================================

class LMSApp extends StatelessWidget {
  const LMSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LMS Kampus',
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: backgroundColor,
      ),
      home: const LMSHome(),
    );
  }
}

// ==========================================
// HALAMAN UTAMA
// ==========================================

class LMSHome extends StatefulWidget {
  const LMSHome({super.key});

  @override
  State<LMSHome> createState() => _LMSHomeState();
}

class _LMSHomeState extends State<LMSHome> {

  // Indeks halaman
  int currentPage = 0;

  // Navigasi halaman
  void changePage(int page) {
    setState(() {
      currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: IndexedStack(
          index: currentPage,
          children: [
            errorPage(),
            reconnectPage(),
            savedClassesPage(),
            oneClassPage(),
            emptyClassesPage(),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // HEADER APLIKASI
  // ==========================================

  Widget appHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 15,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF7950E5),
            Color(0xFF5125BA),
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),

      child: Row(
        children: [
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.school,
              color: Colors.white,
              size: 22,
            ),
          ),

          const SizedBox(width: 10),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LMS Kampus',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  'Learning Management System',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.notifications_none,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  // ==========================================
  // BOTTOM NAVIGATION
  // ==========================================

  Widget bottomNavigation() {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFEAE6F4),
          ),
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          navigationItem(
            Icons.home_outlined,
            'Beranda',
            0,
          ),

          navigationItem(
            Icons.bookmark_border,
            'Tersimpan',
            2,
          ),
        ],
      ),
    );
  }

  Widget navigationItem(
      IconData icon,
      String title,
      int page,
      ) {
    bool active = currentPage == page ||
        (page == 2 && currentPage == 3) ||
        (page == 2 && currentPage == 4);

    return InkWell(
      onTap: () => changePage(page),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: active ? primaryPurple : Colors.grey,
            size: 22,
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 10,
              color: active ? primaryPurple : Colors.grey,
              fontWeight: active
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // HALAMAN 1
  // GAGAL MEMUAT KELAS
  // ==========================================

  Widget errorPage() {
    return Column(
      children: [
        appHeader(),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // ILUSTRASI ERROR
                Container(
                  width: 220,
                  height: 190,
                  decoration: BoxDecoration(
                    color: lightPurple,
                    shape: BoxShape.circle,
                  ),

                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(
                        Icons.cloud_outlined,
                        size: 125,
                        color: Color(0xFF9875ED),
                      ),

                      Positioned(
                        bottom: 30,
                        right: 35,
                        child: Container(
                          width: 55,
                          height: 55,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.redAccent,
                            size: 35,
                          ),
                        ),
                      ),

                      const Positioned(
                        top: 30,
                        right: 25,
                        child: Icon(
                          Icons.wifi_off,
                          color: Colors.deepOrange,
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  'Tidak dapat memuat\nkelas dari server',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF28213E),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Periksa koneksi internet Anda\n'
                      'dan coba kembali.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 25),

                // TOMBOL COBA LAGI
                purpleButton(
                  text: 'Coba Lagi',
                  icon: Icons.refresh,
                  onTap: () => changePage(1),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Pastikan perangkat terhubung ke internet',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),

        bottomNavigation(),
      ],
    );
  }

  // ==========================================
  // HALAMAN 2
  // MENGHUBUNGKAN KEMBALI
  // ==========================================

  Widget reconnectPage() {
    return Column(
      children: [
        appHeader(),

        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // ILUSTRASI BUKU
              Container(
                width: 230,
                height: 220,
                decoration: BoxDecoration(
                  color: lightPurple,
                  shape: BoxShape.circle,
                ),

                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Icon(
                      Icons.school,
                      color: primaryPurple,
                      size: 110,
                    ),

                    const Positioned(
                      bottom: 30,
                      right: 25,
                      child: Icon(
                        Icons.menu_book,
                        color: Color(0xFFFFB74D),
                        size: 55,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Menghubungkan kembali...',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Sedang mengambil data kelas Anda',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),

              const SizedBox(height: 25),

              const SizedBox(
                width: 130,
                child: LinearProgressIndicator(
                  backgroundColor: softPurple,
                  color: primaryPurple,
                  minHeight: 5,
                ),
              ),

              const SizedBox(height: 30),

              purpleButton(
                text: 'Lihat Kelas',
                icon: Icons.arrow_forward,
                onTap: () => changePage(2),
              ),
            ],
          ),
        ),

        bottomNavigation(),
      ],
    );
  }

  // ==========================================
  // HALAMAN 3
  // DUA KELAS TERSIMPAN
  // ==========================================

  Widget savedClassesPage() {
    return Column(
      children: [
        appHeader(),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // JUDUL
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Kelas Tersimpan',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: softPurple,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '2 Kelas',
                        style: TextStyle(
                          fontSize: 10,
                          color: primaryPurple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // KELAS BASIS DATA
                courseCard(
                  title: 'Basis Data',
                  subtitle: 'IF13AM13',
                  icon: Icons.storage,
                  color: const Color(0xFF6742D9),
                  onDelete: () => changePage(3),
                ),

                const SizedBox(height: 14),

                // KELAS PEMROGRAMAN FLUTTER
                courseCard(
                  title: 'Pemrograman Flutter',
                  subtitle: 'IF13AM13',
                  icon: Icons.code,
                  color: const Color(0xFF2878D8),
                  onDelete: () => changePage(3),
                ),

                const Spacer(),

                // ILUSTRASI BAWAH
                Center(
                  child: Icon(
                    Icons.auto_stories,
                    size: 85,
                    color: softPurple,
                  ),
                ),

                const SizedBox(height: 15),

                // TOMBOL DEMO
                purpleButton(
                  text: 'Lanjutkan',
                  icon: Icons.arrow_forward,
                  onTap: () => changePage(3),
                ),
              ],
            ),
          ),
        ),

        bottomNavigation(),
      ],
    );
  }

  // ==========================================
  // HALAMAN 4
  // SATU KELAS TERSIMPAN
  // ==========================================

  Widget oneClassPage() {
    return Column(
      children: [
        appHeader(),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Kelas Tersimpan',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: softPurple,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '1 Kelas',
                        style: TextStyle(
                          color: primaryPurple,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                courseCard(
                  title: 'Pemrograman Flutter',
                  subtitle: 'IF13AM13',
                  icon: Icons.code,
                  color: const Color(0xFF2878D8),
                  onDelete: () => changePage(4),
                ),

                const Spacer(),

                Center(
                  child: Icon(
                    Icons.auto_stories,
                    size: 85,
                    color: softPurple,
                  ),
                ),

                const SizedBox(height: 15),

                purpleButton(
                  text: 'Lanjutkan',
                  icon: Icons.arrow_forward,
                  onTap: () => changePage(4),
                ),
              ],
            ),
          ),
        ),

        bottomNavigation(),
      ],
    );
  }

  // ==========================================
  // HALAMAN 5
  // BELUM ADA KELAS TERSIMPAN
  // ==========================================

  Widget emptyClassesPage() {
    return Column(
      children: [
        appHeader(),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // ILUSTRASI KOTAK HADIAH
                SizedBox(
                  width: 230,
                  height: 210,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 170,
                        height: 140,
                        decoration: BoxDecoration(
                          color: lightPurple,
                          shape: BoxShape.circle,
                        ),
                      ),

                      const Icon(
                        Icons.card_giftcard,
                        color: primaryPurple,
                        size: 115,
                      ),

                      const Positioned(
                        top: 25,
                        right: 35,
                        child: Icon(
                          Icons.star,
                          color: Color(0xFFFFB52E),
                          size: 35,
                        ),
                      ),

                      const Positioned(
                        bottom: 25,
                        left: 30,
                        child: Icon(
                          Icons.auto_awesome,
                          color: Color(0xFFAC8BF2),
                          size: 25,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Belum ada kelas\ntersimpan',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Kelas yang Anda simpan akan muncul\n'
                      'di halaman ini.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 25),

                purpleButton(
                  text: 'Cari Kelas',
                  icon: Icons.search,
                  onTap: () => changePage(0),
                ),
              ],
            ),
          ),
        ),

        bottomNavigation(),
      ],
    );
  }

  // ==========================================
  // KOMPONEN KARTU KELAS
  // ==========================================

  Widget courseCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onDelete,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        children: [

          // ICON KELAS
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 27,
            ),
          ),

          const SizedBox(width: 12),

          // INFORMASI KELAS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          // TOMBOL HAPUS
          InkWell(
            onTap: onDelete,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEEEE),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(
                Icons.delete_outline,
                size: 18,
                color: Colors.redAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // KOMPONEN TOMBOL UNGU
  // ==========================================

  Widget purpleButton({
    required String text,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 220,
      height: 45,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(
          icon,
          size: 17,
          color: Colors.white,
        ),
        label: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryPurple,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
    );
  }
}
