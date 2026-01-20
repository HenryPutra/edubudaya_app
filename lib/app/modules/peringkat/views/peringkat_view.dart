import 'package:edubudaya/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PeringkatView extends StatelessWidget {
  const PeringkatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFFDFFE2,
      ), // Background krem pucat sesuai gambar
      body: Column(
        children: [
          // --- HEADER & PODIUM SECTION ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 30),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFD700),
                  Color(0xFFFFA500),
                ], // Kuning ke Oranye
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                const Text(
                  'Papan Peringkat',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),
                // PODIUM ROW
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildPodium(
                      '🥈',
                      '2100',
                      '👦',
                      100,
                      130,
                    ), // Juara 2 (Kiri)
                    const SizedBox(width: 15),
                    _buildPodium(
                      '🥇',
                      '2450',
                      '👩',
                      110,
                      150,
                    ), // Juara 1 (Tengah)
                    const SizedBox(width: 15),
                    _buildPodium(
                      '🥉',
                      '1890',
                      '👱‍♀️',
                      100,
                      130,
                    ), // Juara 3 (Kanan)
                  ],
                ),
              ],
            ),
          ),

          // --- LIST RANKING SECTION ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              children: [
                _buildRankCard(
                  '#1',
                  '👩',
                  'Siti Aisyah',
                  '2450 poin',
                  '🥇',
                  const Color(0xFFFFEECC),
                ),
                _buildRankCard(
                  '#2',
                  '👦',
                  'Ahmad Rizki',
                  '2100 poin',
                  '🥈',
                  const Color(0xFFE5E5E5),
                ),
                _buildRankCard(
                  '#3',
                  '👱‍♀️',
                  'Lewi Lestari',
                  '1890 poin',
                  '🥉',
                  const Color(0xFFFFE0B2),
                ),
                _buildRankCard(
                  '#4',
                  '👨',
                  'Budi Santoso',
                  '1250 poin',
                  '',
                  const Color(0xFFBBDEFB),
                ),
                _buildRankCard(
                  '#5',
                  '👩',
                  'Rina Putri',
                  '1120 poin',
                  '',
                  const Color(0xFFBBDEFB),
                ),
              ],
            ),
          ),
        ],
      ),
      // --- BOTTOM NAVIGATION BAR (Sesuai Home) ---
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- HELPER WIDGETS ---

  // Widget untuk Podium Juara 1, 2, 3
  Widget _buildPodium(
    String medal,
    String score,
    String avatar,
    double w,
    double h,
  ) {
    return Column(
      children: [
        Text(avatar, style: const TextStyle(fontSize: 40)),
        const SizedBox(height: 5),
        Container(
          width: w,
          height: h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(medal, style: const TextStyle(fontSize: 30)),
              const SizedBox(height: 5),
              Text(
                score,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Widget untuk Kartu List di bawah Podium
  Widget _buildRankCard(
    String rank,
    String avatar,
    String name,
    String points,
    String medal,
    Color rankColor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Circle Rank #
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(color: rankColor, shape: BoxShape.circle),
            child: Center(
              child: Text(
                rank,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Text(avatar, style: const TextStyle(fontSize: 30)),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '⭐ $points',
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
          if (medal.isNotEmpty)
            Text(medal, style: const TextStyle(fontSize: 25)),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Beranda - Warna Biru (Color 0xFF448AFF)
          _buildNavItem(
            Icons.home_outlined,
            'Beranda',
            const Color(0xFF448AFF),
            false,
            () => Get.offNamed(Routes.HOME),
          ),
          // Peringkat - Oranye
          _buildNavItem(
            Icons.emoji_events_outlined,
            'Peringkat',
            const Color(0xFFB86E17),
            true,
            () {},
          ),
          // Profil - Ungu (Tetap Aktif di sini)
          _buildNavItem(
            Icons.person_outline,
            'Profil',
            const Color(0xFF7B61FF),
            false,
            () {
              Get.toNamed(Routes.PROFIL);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    String label,
    Color themeColor,
    bool isActive,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: Get.width / 3,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? themeColor : themeColor.withOpacity(0.4),
              size: 28,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? themeColor : themeColor.withOpacity(0.4),
                fontSize: 12,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
