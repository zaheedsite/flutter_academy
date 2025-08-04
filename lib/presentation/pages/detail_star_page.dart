import 'package:flutter/material.dart';
import 'package:nasanuera_academy/core/theme/color.dart';
import 'package:nasanuera_academy/data/models/subject_model.dart';
import 'package:nasanuera_academy/presentation/pages/materi_page.dart';
import 'package:nasanuera_academy/presentation/pages/playlist_member_page.dart';

class DetailStarPage extends StatelessWidget {
  final SubjectModel subject;

  const DetailStarPage({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text('Detail Kelas'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                subject.thumbnail,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            //Judul
            Text(
              subject.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),

            //Info jumlah video
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${subject.jumlahVideo} Video',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 16),

            //Deskripsi
            Text(
              subject.description,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.6,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 28),

            //Fitur Kelas (non-clickable)
            const Text(
              'Fitur Kelas',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Column(
              children: [
                _featureInfo(
                  icon: Icons.play_circle_fill,
                  text: '${subject.jumlahVideo} Video Pembelajaran',
                ),
                const SizedBox(height: 12),
                _featureInfo(
                  icon: Icons.article_outlined,
                  text: 'Materi PDF Lengkap',
                ),
                const SizedBox(height: 12),
                _featureInfo(
                  icon: Icons.forum_outlined,
                  text: 'Forum Diskusi dan Konsultasi',
                ),
              ],
            ),

            const SizedBox(height: 32),

            //Tombol Playlist
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PlaylistMemberPage(subject: subject),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.play_circle_fill,
                  color: Color.fromARGB(255, 255, 255, 255),
                ),
                label: const Text(
                  'Lihat Playlist',
                  style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 16),

            //Tombol Lihat Materi (dari sebelumnya Konsultasi)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MateriPage(subject: subject),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.menu_book_outlined,
                  color: AppColors.primary,
                ),
                label: const Text(
                  'Lihat Materi',
                  style: TextStyle(color: AppColors.primary),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Widget non-clickable untuk fitur kelas
  static Widget _featureInfo({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primary.withOpacity(0.1),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
