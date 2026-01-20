import 'package:edubudaya/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/introduction_controller.dart';

class IntroductionView extends GetView<IntroductionController> {
  const IntroductionView({super.key});

  @override
  Widget build(BuildContext context) {
    // Data untuk carousel sesuai gambar
    final List<Map<String, String>> introData = [
      {
        "image": "🎯", // Ganti dengan Image.asset jika ada file gambarnya
        "title": "Belajar Sesuai\nKemampuanmu",
        "desc": "Aplikasi akan menyesuaikan materi\ndengan level kemampuanmu!",
      },
      {
        "image": "🏆",
        "title": "Kumpulkan Koin &\nBadge",
        "desc": "Selesaikan Tantangan dan\nDapatkan Hadiah Menarik",
      },
      {
        "image": "📚",
        "title": "Budaya 34 Provinsi",
        "desc": "Pelajari rumah adat, tarian, alat musik,\ndan pakaian adat!",
      },
    ];

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF6A9BFF), Color(0xFFAC66FF)],
          ),
        ),
        child: Column(
          children: [
            // PageView untuk Carousel
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: (index) => controller.currentIndex.value = index,
                itemCount: introData.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Ilustrasi Gambar/Icon
                      Text(
                        introData[index]["image"]!,
                        style: const TextStyle(fontSize: 80),
                      ),
                      const SizedBox(height: 40),
                      // Judul
                      Text(
                        introData[index]["title"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Deskripsi
                      Text(
                        introData[index]["desc"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Indikator Titik (Dots)
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  introData.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.only(right: 8),
                    height: 8,
                    width: controller.currentIndex.value == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(
                        controller.currentIndex.value == index ? 1 : 0.5,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),

            // Tombol Lanjut / Ayo Mulai
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if (controller.currentIndex.value < introData.length - 1) {
                      controller.pageController.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    } else {
                      Get.offAllNamed(Routes.PRETEST_LANDING);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFFAC66FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  child: Obx(
                    () => Text(
                      controller.currentIndex.value == introData.length - 1
                          ? 'Ayo Mulai!'
                          : 'Lanjut',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
