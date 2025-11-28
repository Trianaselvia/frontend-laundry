import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'pesanan_screen.dart';
import 'pesan_screen.dart';
import 'profile_screen.dart';

class UlasanScreen extends StatelessWidget {
  const UlasanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3, // ulasan = index 3
        selectedItemColor: Colors.blueAccent, // ikon + text aktif = biru
        unselectedItemColor: Colors.grey, // ikon + text non-aktif = abu2
        showUnselectedLabels: true,

        onTap: (index) {
          if (index == 3) return; // tetap di pesan

          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DashboardScreen()),
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PesananScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PesanScreen()),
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

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00AEEF), Color(0xFF9FB8C0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    SizedBox(width: 10),
                    const Text(
                      "Ulasan",
                      style: TextStyle(
                        fontFamily: 'HankenGrotesk',
                        fontSize: 24,
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0x33FFFFFF),
                  ),
                  child: const Icon(
                    Icons.star_border_rounded,
                    size: 80,
                    color: Colors.yellow,
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  "Bantu Kami Menjadi Lebih Baik",
                  style: TextStyle(
                    fontFamily: 'HankenGrotesk',
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                const Text(
                  "Berikan rating Anda di Google Play Store.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'HankenGrotesk',
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 40),

                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 20,
                          color: Colors.black26,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.star, color: Colors.yellow),
                        SizedBox(width: 10),
                        Text(
                          "Beri Rating di Play Store",
                          style: TextStyle(
                            fontFamily: 'HankenGrotesk',
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  "Ulasan Anda membantu kami meningkatkan kualitas layanan.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontFamily: 'HankenGrotesk',
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
