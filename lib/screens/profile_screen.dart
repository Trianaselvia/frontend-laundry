import 'package:flutter/material.dart';
import 'edit_profile_screen.dart';
import 'dashboard_screen.dart';
import 'pesanan_screen.dart';
import 'pesan_screen.dart';
import 'ulasan_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4, // profil = index 4
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,

        onTap: (index) {
          if (index == 4) return; // tetap di profil

          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const DashboardScreen()),
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PesananScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PesanScreen()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const UlasanScreen()),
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

      body: Stack(
        children: [
          // Background biru gradasi
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF00AEEF), Color(0xFF9FB8C0)],
              ),
            ),
          ),

          Column(
            children: [
              const SizedBox(height: 70),

              // FOTO PROFIL
              Column(
                children: [
                  Container(
                    width: 130,
                    height: 130,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        "assets/images/avatar.jpg",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Tombol Edit
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const EditProfileScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "Edit",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.green,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // KOTAK PROFIL
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: const [
                    ProfileItem(
                      icon: Icons.person,
                      label: "Nama",
                      value: "Raul",
                    ),
                    SizedBox(height: 18),
                    ProfileItem(
                      icon: Icons.email,
                      label: "Email",
                      value: "arimao@gmail.com",
                    ),
                    SizedBox(height: 18),
                    ProfileItem(
                      icon: Icons.phone,
                      label: "Telepon",
                      value: "08123456789",
                    ),
                    SizedBox(height: 18),
                    ProfileItem(
                      icon: Icons.help_outline,
                      label: "Pusat Bantuan",
                      value: "",
                    ),
                    SizedBox(height: 18),
                    ProfileItem(
                      icon: Icons.settings,
                      label: "Pengaturan",
                      value: "",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ProfileItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 28),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 15)),
            if (value.isNotEmpty)
              Text(value, style: const TextStyle(fontSize: 15)),
          ],
        ),
      ],
    );
  }
}
