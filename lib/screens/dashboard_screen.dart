import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/dashboard_service.dart';
import 'pesanan_screen.dart';
import 'penjemputan_screen.dart';
import 'pesan_screen.dart';
import 'ulasan_screen.dart';
import 'promo_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Map<String, dynamic>? dashboardData;
  bool loading = true;
  String? username;

  @override
  void initState() {
    super.initState();
    _initDashboard();
  }

  Future<void> _initDashboard() async {
    final prefs = await SharedPreferences.getInstance();
    username = prefs.getString('username');
    final userId = int.tryParse(prefs.getString('userId') ?? '0') ?? 0;

    try {
      final service = DashboardService();
      final data = await service.fetchDashboard(userId);

      setState(() {
        dashboardData = data['data']; // langsung ambil bagian data dari API
        loading = false;
      });
    } catch (e) {
      debugPrint("❌ Error Dashboard: $e");
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Colors.blueAccent),
        ),
      );
    }

    if (dashboardData == null) {
      return const Scaffold(
        body: Center(child: Text("Gagal memuat data dashboard.")),
      );
    }

    // 🔹 Ambil data dari API
    final displayName = username ?? dashboardData!['username'] ?? 'User';
    final status = dashboardData!['status'] ?? 0;
    final total = dashboardData!['total'] ?? 0;
    final promoList = dashboardData!['promoAktif'] ?? [];

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF00AEEF), Color(0xFF9FB8C0)],
              ),
            ),
          ),

          // Konten utama
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Halo, $displayName!",
                    style: const TextStyle(
                      fontFamily: 'HankenGrotesk',
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Siap laundry hari ini?",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Tombol Jemput Sekarang
                  Center(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TextButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PenjemputanScreen(),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.schedule,
                          color: Colors.white,
                          size: 26,
                        ),
                        label: const Text(
                          "Jemput Sekarang",
                          style: TextStyle(
                            fontFamily: 'HankenGrotesk',
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // STATUS PESANAN
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Status Pesanan",
                          style: TextStyle(
                            fontFamily: 'HankenGrotesk',
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),

                        _RowStatusStepper(status: status),

                        const SizedBox(height: 16),

                        // TAGIHAN
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4F7FB),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Total: ${status >= 2 ? 'Rp$total' : '-'}",
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const Text(
                                "Bayar tunai ke kurir",
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 13,
                                  color: Colors.blueAccent,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // PROMO AKTIF
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PromoScreen(),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blueAccent.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              "Promo Aktif",
                              style: TextStyle(
                                fontFamily: 'HankenGrotesk',
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),

                        if (promoList.isEmpty)
                          const Text(
                            "Belum ada promo saat ini.",
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              color: Colors.black87,
                            ),
                          )
                        else if (promoList.isNotEmpty) ...[
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PromoScreen(),
                                ),
                              );
                            },
                            child: _PromoItem(
                              promoList[0],
                            ), // tampilkan promo pertama saja
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0, // dashboard = index 0
        selectedItemColor: Colors.blueAccent, // ikon + text aktif = biru
        unselectedItemColor: Colors.grey, // ikon + text non-aktif = abu2
        showUnselectedLabels: true,

        onTap: (index) {
          if (index == 0) return; // tetap di dashboard

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PesananScreen()),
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
    );
  }
}

// STEP STATUS
class _RowStatusStepper extends StatelessWidget {
  final int status;
  const _RowStatusStepper({required this.status});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> steps = [
      {"icon": Icons.directions_bike_outlined, "label": "Dijemput"},
      {"icon": Icons.local_laundry_service_outlined, "label": "Diproses"},
      {"icon": Icons.local_shipping_outlined, "label": "Diantar"},
      {"icon": Icons.check_circle_outline, "label": "Selesai"},
    ];

    return Row(
      children: List.generate(steps.length * 2 - 1, (i) {
        if (i.isOdd) {
          // GARIS PENGHUBUNG
          final lineIndex = (i ~/ 2) + 1;
          final active = status >= lineIndex;

          return Expanded(
            child: Container(
              height: 4,
              color: active ? Colors.blueAccent : Colors.grey[300],
            ),
          );
        } else {
          // TITIK + ICON
          final index = i ~/ 2;
          final active = status >= index + 1;

          return Column(
            children: [
              // Circular Indicator
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: active ? Colors.blueAccent : Colors.white,
                  border: Border.all(
                    color: active ? Colors.blueAccent : Colors.grey,
                    width: 2,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  steps[index]["icon"],
                  size: 12,
                  color: active ? Colors.white : Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                steps[index]["label"],
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  color: active ? Colors.black87 : Colors.grey,
                ),
              ),
            ],
          );
        }
      }),
    );
  }
}

Widget _PromoItem(Map<String, dynamic> promo) {
  final kode = promo['kode_promo'] ?? '-';
  final deskripsi = promo['deskripsi'] ?? '';
  final tipe = promo['tipe_diskon'] ?? '';
  final nilai = promo['nilai_diskon']?.toString() ?? '';
  final minKg = promo['minimal_kg']?.toString() ?? '0';

  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFD7EEFF),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.local_offer_outlined,
            color: Colors.blueAccent,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                deskripsi,
                style: const TextStyle(
                  fontFamily: 'HankenGrotesk',
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Kode: $kode (${tipe == 'persen' ? '$nilai%' : 'Rp $nilai'}) - Min: $minKg kg",
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
