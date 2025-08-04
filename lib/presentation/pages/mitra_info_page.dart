import 'package:flutter/material.dart';
import 'package:nasanuera_academy/core/theme/color.dart';

class MitraInfoPage extends StatelessWidget {
  const MitraInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Mitra Usaha'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          color: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: const [
                QASection(
                  question: '1. Menjadi Mitra Usaha, Apa yang Berbeda?',
                  answer:
                      '-Menjadi Mitra Usaha berarti membangun bisnis mini dengan sistem tim yang terstruktur.\n\n'
                      '-Kamu bisa dapat royalti dari omset tim dan bantu Star Seller yang kamu rekrut.\n\n'
                      '-Dapat dukungan langsung dari mentor dan tim pusat untuk berkembang.\n\n'
                      '-Ada insentif, leaderboard, dan kompetisi eksklusif khusus Mitra Usaha.\n\n'
                      '-Jika konsisten, kamu bisa naik level jadi Leader atau bahkan Super Leader!',
                ),
                SizedBox(height: 16),
                QASection(
                  question: '2. Memaksimalkan Tingkat Sebagai Mitra Usaha',
                  answer:
                      '-Optimalkan peranmu sebagai Mitra Usaha dengan aktif merekrut dan membina Star Seller.\n\n'
                      '-Bangun grup komunikasi tim untuk berbagi edukasi, motivasi, dan semangat kolaborasi.\n\n'
                      '-Jadilah role model dengan menunjukkan aktivitas harian yang mudah ditiru tim.\n\n'
                      '-Rutin ikut pelatihan, tetapkan target bulanan, dan manfaatkan tools digital yang tersedia.\n\n'
                      '-Selalu terlibat dalam campaign dan leaderboard agar tim makin solid dan semangat!',
                ),
                SizedBox(height: 16),
                QASection(
                  question: '3. Master Class Nasanuera',
                  answer:
                      '-Masterclass Nasanuera adalah pelatihan eksklusif untuk Mitra Usaha yang ingin naik level.\n\n'
                      '-Materinya aplikatif, dari strategi jualan di WhatsApp hingga cara rekrut dan duplikasi tim.\n\n'
                      '-Kamu juga belajar soal branding pribadi, storytelling, dan manajemen aktivitas harian.\n\n'
                      '-Tiap sesi dilengkapi studi kasus, praktik langsung, dan tanya jawab interaktif.\n\n'
                      '-Targetnya jelas: bantu kamu capai income 10–50 juta per bulan dengan tim yang solid!',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class QASection extends StatelessWidget {
  final String question;
  final String answer;

  const QASection({super.key, required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          answer,
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(0.85),
            height: 1.6,
          ),
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }
}
