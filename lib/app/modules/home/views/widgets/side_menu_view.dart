import 'package:edubudaya/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SideMenuView extends StatelessWidget {
  const SideMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      // Lebar drawer diatur agar tidak menutupi seluruh layar
      width: Get.width * 0.85,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Column(
        children: [
          const SizedBox(height: 50),
          // --- HEADER: Title & Close Button ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Menu',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close, color: Colors.grey, size: 28),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // --- USER PROFILE CARD (GRADIENT) ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF6A9BFF), // Biru muda
                    Color(0xFFAC66FF), // Ungu
                  ],
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      // Avatar Putih sesuai gambar
                      const CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.white,
                        child: Text('👦', style: TextStyle(fontSize: 40)),
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Budi Santoso',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Level Intermediate',
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  // Box Statistik (Transparan Putih)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem('1250', 'Poin'),
                        _buildStatItem('12', 'Badge'),
                        _buildStatItem('7', 'Streak'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 25),

          // --- LIST MENU ITEMS ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                _buildMenuItem(
                  '📚',
                  'Materi Belajar',
                  () => Get.toNamed(Routes.MATERI_MENU),
                ),
                _buildMenuItem(
                  '📊',
                  'Progres Belajar',
                  () => Get.toNamed(Routes.PROGRES_MENU),
                ),
                _buildMenuItem(
                  '⚙️',
                  'Pengaturan',
                  () => Get.toNamed(Routes.PENGATURAN_MENU),
                ),
                _buildMenuItem(
                  '❓',
                  'Bantuan',
                  () => Get.toNamed(Routes.BANTUAN_MENU),
                ),
                const SizedBox(height: 10),
                _buildMenuItem('🚪', 'Keluar', () {}, isExit: true),
              ],
            ),
          ),

          // --- FOOTER: App Info ---
          Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: Column(
              children: const [
                Text(
                  'EDU BUDAYA',
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.1,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Versi 1.0.0',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                SizedBox(height: 4),
                Text(
                  '2026 universitas harkat Negeri',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper untuk statistik di dalam card
  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  // Helper untuk menu item list
  Widget _buildMenuItem(
    String icon,
    String title,
    VoidCallback onTap, {
    bool isExit = false,
  }) {
    return ListTile(
      leading: Text(icon, style: const TextStyle(fontSize: 24)),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: isExit ? Colors.red : Colors.black87,
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
    );
  }
}
