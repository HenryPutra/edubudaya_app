import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryDetailView extends StatelessWidget {
  const CategoryDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil data dari argument saat klik di Home
    final String title = Get.arguments['title'] ?? "Kategori";
    final Color themeColor = Get.arguments['color'] ?? Colors.blue;
    final String progressText = Get.arguments['progress'] ?? "0/0";
    final double percent = Get.arguments['percent'] ?? 0.0;

    return Scaffold(
      backgroundColor: const Color(
        0xFFF5F9FF,
      ), // Abu-abu sangat muda sesuai gambar
      body: Column(
        children: [
          // --- HEADER DINAMIS ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: 50,
              bottom: 30,
              left: 10,
              right: 25,
            ),
            decoration: BoxDecoration(
              color: themeColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    Expanded(
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40), // Penyeimbang arrow back
                  ],
                ),
                const SizedBox(height: 20),
                // Glassmorphism Progress Bar
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Progress",
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                          Text(
                            progressText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: percent,
                          minHeight: 8,
                          backgroundColor: Colors.white.withOpacity(0.3),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // --- LIST ITEM MATERI ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(25),
              children: [
                _buildMateriItem(
                  "Rumah Gadang",
                  "Sumatera Barat",
                  "Basic",
                  Colors.green,
                  "🏡",
                ),
                _buildMateriItem(
                  "Rumah Joglo",
                  "Jawa Tengah",
                  "Basic",
                  Colors.green,
                  "🏠",
                ),
                _buildMateriItem(
                  "Rumah Honai",
                  "Papua",
                  "Intermediate",
                  Colors.orange,
                  "🛖",
                ),
                _buildMateriItem(
                  "Rumah Limas",
                  "Sumatera Selatan",
                  "Advanced",
                  Colors.redAccent,
                  "🏘️",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget Helper untuk Card Item sesuai gambar
  Widget _buildMateriItem(
    String name,
    String prov,
    String level,
    Color levelCol,
    String icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Emoji Container
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F9FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(icon, style: const TextStyle(fontSize: 24)),
          ),
          const SizedBox(width: 15),
          // Text Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  prov,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 6),
                // Badge Level
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: levelCol.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    level,
                    style: TextStyle(
                      color: levelCol,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}
