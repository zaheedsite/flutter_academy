import 'package:flutter/material.dart';
import 'package:nasanuera_academy/core/theme/color.dart';

class StarInfoPage extends StatelessWidget {
  const StarInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Star Seller'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          color: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: ListView(
              children: const [
                QASection(
                  question: '1. Apa itu Nasanuera',
                  answer:
                      'Nasanuera adalah ekosistem bisnis digital berbasis komunitas untuk menghasilkan penghasilan dari rumah. '
                      'Siapa saja bisa berjualan produk kebutuhan harian dan kesehatan dengan mudah, cukup lewat smartphone. '
                      'Tersedia produk berkualitas, pelatihan terstruktur, dan berbagai tools digital pendukung. '
                      'Fitur seperti katalog online, auto follow-up, dan dashboard membantu fokus pada penjualan dan tim. '
                      'Tujuan Nasanuera adalah menciptakan penghasilan yang konsisten dan terus berkembang.',
                ),
                SizedBox(height: 16),
                QASection(
                  question: '2. Perbedaan Star Seller dan Mitra Usaha',
                  answer:
                      '-Star Seller dan Mitra Usaha adalah dua tingkatan dalam sistem Nasanuera yang memiliki peran dan keuntungan berbeda.\n\n'
                      '-Dari sisi akses harga, Star Seller mendapatkan harga reseller standar, sedangkan Mitra Usaha memperoleh harga yang lebih murah dan eksklusif.\n\n'
                      '-Dalam hal keuntungan penjualan, Star Seller mendapatkan margin penjualan normal, sementara Mitra Usaha menikmati margin yang lebih tinggi.\n\n'
                      '-Untuk akses materi, Star Seller hanya mendapatkan materi umum, sedangkan Mitra Usaha mendapatkan materi eksklusif serta pelatihan yang lebih intensif.\n\n'
                      '-Peran dalam tim juga berbeda, Star Seller fokus pada penjualan pribadi, sedangkan Mitra Usaha bisa membangun tim dan memperoleh komisi dari kinerja timnya.',
                ),
                SizedBox(height: 16),
                QASection(
                  question: '3. Kenapa Harus Upgrade ke Mitra Usaha',
                  answer:
                      '-Upgrade ke Mitra Usaha adalah langkah cerdas bagi kamu yang ingin serius membangun bisnis bersama Nasanuera.\n\n'
                      '-Dapatkan harga produk lebih murah dan keuntungan penjualan yang lebih besar.\n\n'
                      '-Bangun tim sendiri dan nikmati penghasilan tambahan dari kinerja timmu.\n\n'
                      '-Ikuti pelatihan masterclass eksklusif dan bimbingan langsung dari coach berpengalaman.\n\n'
                      '-Manfaatkan tools digital canggih untuk follow-up, closing, dan raih bonus serta penghargaan lebih tinggi.',
                ),
                SizedBox(height: 16),
                QASection(
                  question: '4. Cara cuan 10 Juta Pertama di Nasanuera',
                  answer:
                      '-Ingin meraih penghasilan 10 juta pertamamu bersama Nasanuera? Yuk, mulai sekarang ambil langkah strategis!\n\n'
                      '-Fokus pada produk yang cepat laku seperti suplemen kesehatan, pembalut herbal, atau minuman detox.\n\n'
                      '-Bangun database calon pembeli tertarget, rutin promosi lewat WhatsApp broadcast dan story setiap hari.\n\n'
                      '-Gunakan sistem auto follow-up dan konten testimoni untuk meningkatkan kepercayaan calon pelanggan.\n\n'
                      '-Ajak orang jadi Star Seller di timmu dan manfaatkan momen promo atau event komunitas untuk percepat penjualan!',
                ),
                SizedBox(height: 16),
                QASection(
                  question: '5. Aktivitas keseharian Seorang Nasanuera User',
                  answer:
                      '-Aktivitas sehari-hari pengguna aktif Nasanuera sangat fleksibel dan bisa disesuaikan dengan waktu luangmu.\n\n'
                      '-Mulai dari mengakses materi promosi, upload konten edukasi, hingga menjawab pertanyaan calon pembeli.\n\n'
                      '-Follow-up prospek, bantu tim yang butuh arahan, dan pantau perkembangan lewat dashboard Nasanuera.\n\n'
                      '-Jangan lupa ikut kelas online atau live session yang penuh ilmu dari para coach dan leader.\n\n'
                      '-Semua ini bisa kamu lakukan sambil jadi ibu rumah tangga, mahasiswa, atau karyawan – fleksibel dan tetap produktif!',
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
