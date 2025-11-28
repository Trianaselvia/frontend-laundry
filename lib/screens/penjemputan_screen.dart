import 'package:clickclean/screens/konfirmasi_penjemputan.dart';
import 'package:flutter/material.dart';

class PenjemputanScreen extends StatefulWidget {
  const PenjemputanScreen({super.key});

  @override
  State<PenjemputanScreen> createState() => _PenjemputanScreenState();
}

class _PenjemputanScreenState extends State<PenjemputanScreen> {
  String? selectedLayanan;
  String? selectedWaktu;

  final List<String> layananList = [
    "Cuci Basah         5k/kg",
    "Cuci Lipat         12k/kg",
    "Cuci Setrika       20k/kg",
    "Setrika Cepat      30k/kg",
  ];

  final List<String> waktuList = [
    "08.00 - 10.00",
    "14.00 - 16.00",
    "19.00 - 21.00",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background putih dengan opacity 15%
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back button + Title
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        "Atur Penjemputan",
                        style: TextStyle(
                          fontFamily: 'HankenGrotesk',
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // FORM CONTAINER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0x26FFFFFF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        _InputBox(
                          icon: Icons.person,
                          title: "Atas Nama",
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: "Raul",
                              border: InputBorder.none,
                            ),
                          ),
                        ),

                        _InputBox(
                          icon: Icons.location_on,
                          title: "Alamat Jemput",
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: "Masukkan alamat untuk jemput",
                              border: InputBorder.none,
                            ),
                          ),
                        ),

                        _InputBox(
                          icon: Icons.local_laundry_service,
                          title: "Jenis Layanan",
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              hint: const Text("Pilih Jenis Layanan"),
                              value: selectedLayanan,
                              items: layananList.map((item) {
                                return DropdownMenuItem(
                                  value: item,
                                  child: Text(item),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  selectedLayanan = value;
                                });
                              },
                            ),
                          ),
                        ),

                        _InputBox(
                          icon: Icons.access_time,
                          title: "Waktu Jemput",
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              hint: const Text("Pilih Waktu"),
                              value: selectedWaktu,
                              items: waktuList.map((item) {
                                return DropdownMenuItem(
                                  value: item,
                                  child: Text(item),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  selectedWaktu = value;
                                });
                              },
                            ),
                          ),
                        ),

                        _InputBox(
                          icon: Icons.credit_card,
                          title: "Metode Pembayaran",
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: "Pilih metode pembayaran",
                              border: InputBorder.none,
                            ),
                          ),
                        ),

                        _InputBox(
                          icon: Icons.local_offer,
                          title: "Promo",
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: "Kode Promo (opsional)",
                              border: InputBorder.none,
                            ),
                          ),
                        ),

                        _InputBox(
                          icon: Icons.note,
                          title: "Catatan",
                          height: 110,
                          child: const TextField(
                            maxLines: 4,
                            decoration: InputDecoration(
                              hintText:
                                  "Misal: Pisahkan pakaian putih dan berwarna",
                              border: InputBorder.none,
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        // TOMBOL KONFIRMASI
                        SizedBox(
                          width: 149,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const KonfirmasiPenjemputanScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF334155),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              "Konfirmasi",
                              style: TextStyle(
                                fontFamily: 'HankenGrotesk',
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InputBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;
  final double height;

  const _InputBox({
    required this.icon,
    required this.title,
    required this.child,
    this.height = 42,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 6),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'HankenGrotesk',
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Container(
            height: height,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFD9D9D9),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white, width: 1),
            ),
            child: Align(alignment: Alignment.centerLeft, child: child),
          ),
        ],
      ),
    );
  }
}
