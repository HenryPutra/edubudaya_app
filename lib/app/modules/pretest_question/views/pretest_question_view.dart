import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PretestQuestionView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFAC66FF), // Ungu solid sesuai gambar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: 0.2, // 1/5
                  backgroundColor: Colors.grey.shade200,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF6A9BFF),
                  ),
                  minHeight: 10,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              '1/5',
              style: TextStyle(color: Colors.black, fontSize: 14),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          // Kartu Soal
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              children: [
                const Text('🏡', style: TextStyle(fontSize: 40)),
                const SizedBox(height: 15),
                const Text(
                  'Rumah adat mana yang berasal dari Sumatera Barat?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          // Pilihan Jawaban
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              children: [
                _buildOption('A', 'Rumah Gadang', true),
                _buildOption('B', 'Rumah Joglo', false),
                _buildOption('C', 'Rumah Honai', false),
                _buildOption('D', 'Rumah Tongkonan', false),
              ],
            ),
          ),
          // Tombol Jawab
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Container(
              width: double.infinity,
              height: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: const LinearGradient(
                  colors: [Color(0xFF8DE9D5), Color(0xFF6A9BFF)],
                ),
              ),
              child: ElevatedButton(
                onPressed: () => Get.toNamed('/pretest-result'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                ),
                child: const Text(
                  'Jawab',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(String code, String text, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: isSelected
                ? const Color(0xFF8B66FF)
                : Colors.grey.shade300,
            child: Text(
              code,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
          const SizedBox(width: 15),
          Text(
            text,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
