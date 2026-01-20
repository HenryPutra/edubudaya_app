import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class ProfilView extends StatelessWidget {
  const ProfilView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FF),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  _buildStatGrid(), // Grid statistik dengan jarak lebih rapat
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                    child: Text(
                      '🏅 Pencapaian',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _buildAchievementGrid(),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                    child: Text(
                      '📊 Aktivitas Belajar',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _buildActivityList(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          _buildBottomNav(),
        ],
      ),
    );
  }

  // Header tetap dengan desain melengkung
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 50, bottom: 40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF6A9BFF), Color(0xFFAC66FF)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(45),
          bottomRight: Radius.circular(45),
        ),
      ),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: EdgeInsets.only(right: 20),
              child: Icon(Icons.menu, color: Colors.white, size: 28),
            ),
          ),
          const CircleAvatar(
            radius: 45,
            backgroundColor: Colors.white,
            child: Text('👦', style: TextStyle(fontSize: 50)),
          ),
          const SizedBox(height: 12),
          const Text(
            'Budi Santoso',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.5)),
            ),
            child: const Text(
              'Level Intermediate',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Grid Statistik dengan jarak yang lebih rapat (Tight Space)
  Widget _buildStatGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 12, // Jarak antar kartu lebih rapat
        mainAxisSpacing: 12,
        childAspectRatio: 1.6, // Disesuaikan agar teks dan icon lebih dekat
        children: [
          _buildStatCard(
            '📚',
            '45',
            'Pelajaran Selesai',
            const Color(0xFF448AFF),
          ),
          _buildStatCard('⭐', '1250', 'Total poin', Colors.orange),
          _buildStatCard('🔥', '7', 'Hari Beruntun', Colors.red),
          _buildStatCard('🏆', '12', 'Badge Terkumpul', Colors.amber),
        ],
      ),
    );
  }

  // Card Statistik yang dioptimalkan spacenya
  Widget _buildStatCard(String icon, String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(10), // Padding dalam dipersempit
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center, // Pusatkan elemen
        children: [
          Text(icon, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 8), // Jarak icon ke teks diperkecil
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                    height: 1.1,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Grid Pencapaian (Achievements)
  Widget _buildAchievementGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      padding: const EdgeInsets.symmetric(horizontal: 25),
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 1.0,
      children: [
        _buildAchievementCard('🎯', 'Pemula', 'Selesaikan 5\npelajaran', true),
        _buildAchievementCard('🗺️', 'Penjelajah', 'Buka 3 kategori', true),
        _buildAchievementCard('🎭', 'Budayawan', 'Skor 90% di kuis', true),
        _buildAchievementCard(
          'ID',
          'Nusantara',
          'Selesaikan semua provinsi',
          false,
        ),
      ],
    );
  }

  Widget _buildAchievementCard(
    String icon,
    String title,
    String desc,
    bool isUnlocked,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isUnlocked ? const Color(0xFFFFF9E5) : const Color(0xFFF0F4F8),
        borderRadius: BorderRadius.circular(20),
        border: isUnlocked ? Border.all(color: Colors.amber.shade200) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 30)),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Text(desc, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          const SizedBox(height: 5),
          Align(
            alignment: Alignment.bottomRight,
            child: Icon(
              isUnlocked ? Icons.check_circle : Icons.lock_outline,
              color: isUnlocked ? Colors.green : Colors.grey,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  // Aktivitas Belajar
  Widget _buildActivityList() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          _buildActivityItem('🏡', 'Rumah Gadang', '2 jam yang lalu'),
          const Divider(),
          _buildActivityItem('💃', 'Tari Saman', '5 jam yang lalu'),
          const Divider(),
          _buildActivityItem('🎵', 'Angklung', 'Kemarin'),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String icon, String title, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F9FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(icon, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  time,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
        ],
      ),
    );
  }

  // Navbar dengan warna Beranda diganti menjadi Biru sesuai permintaan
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
            false,
            () => Get.offNamed(Routes.PERINGKAT),
          ),
          // Profil - Ungu (Tetap Aktif di sini)
          _buildNavItem(
            Icons.person,
            'Profil',
            const Color(0xFF7B61FF),
            true,
            () {},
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
