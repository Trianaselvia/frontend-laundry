import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'pesan_screen.dart';
import 'ulasan_screen.dart';
import 'profile_screen.dart';

class PesananScreen extends StatefulWidget {
  const PesananScreen({super.key});

  @override
  State<PesananScreen> createState() => _PesananScreenState();
}

class _PesananScreenState extends State<PesananScreen> {
  PageController pageController = PageController();
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // pesanan = index 1
        selectedItemColor: Colors.blueAccent, // ikon + text aktif = biru
        unselectedItemColor: Colors.grey, // ikon + text non-aktif = abu2
        showUnselectedLabels: true,

        onTap: (index) {
          if (index == 1) return; // tetap di pesanan

          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DashboardScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PesanScreen()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => UlasanScreen()),
            );
          } else if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfileScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Beranda",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_outlined),
            label: "Pesanan",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            label: "Pesan",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_border_outlined),
            label: "Ulasan",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profil",
          ),
        ],
      ),

      // Animasi transisi masuk/keluar
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF00AEEF), Color(0xFF9FB8C0)],
                ),
              ),
            ),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                        const Text(
                          "Pesanan Saya",
                          style: TextStyle(
                            fontFamily: "HankenGrotesk",
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // TAB BUTTONS (dengan animasi)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _tabButton("Aktif", 0),
                        _tabButton("Riwayat", 1),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // PAGEVIEW SWIPE KIRI-KANAN
                    Expanded(
                      child: PageView(
                        controller: pageController,
                        onPageChanged: (value) {
                          setState(() {
                            selectedTab = value;
                          });
                        },
                        children: [_aktifList(), _riwayatList()],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //-------------------------------------------------------------------
  // TAB BUTTON
  //-------------------------------------------------------------------
  Widget _tabButton(String label, int index) {
    final active = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() => selectedTab = index);
        pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
        );
      },
      child: Column(
        children: [
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 18,
              color: active ? Colors.white : Colors.white70,
              fontWeight: FontWeight.bold,
            ),
            child: Text(label),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 3,
            width: 80,
            color: active ? Colors.white : Colors.transparent,
          ),
        ],
      ),
    );
  }

  //-------------------------------------------------------------------
  // LIST AKTIF
  //-------------------------------------------------------------------
  Widget _aktifList() {
    final data = [
      {
        "status": "Sedang dikerjakan",
        "jenis": "Cuci Setrika",
        "waktu": "20 Oct 2025 • 10.36",
        "pembayaran": "Belum Dibayar",
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final item = data[index];
        return _orderCard(
          icon: Icons.local_laundry_service,
          title: item["status"]!,
          jenis: item["jenis"]!,
          waktu: item["waktu"]!,
          statusColor: Colors.redAccent,
          statusLabel: item["pembayaran"]!,
        );
      },
    );
  }

  //-------------------------------------------------------------------
  // LIST RIWAYAT
  //-------------------------------------------------------------------
  Widget _riwayatList() {
    final data = [
      {
        "title": "Selesai",
        "jenis": "Cuci Lipat",
        "waktu": "4 Oct 2025 • 10.42",
      },
      {
        "title": "Selesai",
        "jenis": "Cuci Cepat",
        "waktu": "17 Sept 2025 • 12.19",
      },
      {
        "title": "Selesai",
        "jenis": "Cuci Basah",
        "waktu": "2 Oct 2025 • 09.36",
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final item = data[index];
        return _orderCard(
          icon: Icons.local_laundry_service,
          title: item["title"]!,
          jenis: item["jenis"]!,
          waktu: item["waktu"]!,
          statusColor: Colors.green,
          statusLabel: "Selesai",
        );
      },
    );
  }

  //-------------------------------------------------------------------
  // REUSABLE ORDER CARD
  //-------------------------------------------------------------------
  Widget _orderCard({
    required IconData icon,
    required String title,
    required String jenis,
    required String waktu,
    required Color statusColor,
    required String statusLabel,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 38),
          const SizedBox(width: 12),

          // TEXT SECTION
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(jenis, style: const TextStyle(fontSize: 14)),
                Text(
                  waktu,
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          // STATUS
          Text(
            statusLabel,
            style: TextStyle(
              color: statusColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
