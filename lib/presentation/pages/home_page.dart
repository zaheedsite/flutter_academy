import 'package:flutter/material.dart';
import 'package:nasanuera_academy/core/theme/color.dart';
import '../../data/models/video_model.dart';
import '../../data/services/video_service.dart';
import '../widgets/video_card.dart';
import '../widgets/role_selection_card.dart';
import 'playlist_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<VideoModel>> futureVideos;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    futureVideos = _fetchVideosBySubjectId(2); // GANTI ID sesuai kebutuhan
  }

  Future<List<VideoModel>> _fetchVideosBySubjectId(int subjectId) async {
    try {
      return await VideoService.fetchVideosBySubject(subjectId);
    } catch (e) {
      throw Exception('Gagal mengambil video dari subject ID $subjectId: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Academy Class'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      backgroundColor: const Color(0xFFF2FFFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RoleSelectionCard(name: 'Zahid'),
            const SizedBox(height: 24),

            // Toggle Info
            GestureDetector(
              onTap: () => setState(() => _isExpanded = !_isExpanded),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Apa itu Academy Class?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(
                      _isExpanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),

            if (_isExpanded)
              const Padding(
                padding: EdgeInsets.only(top: 12, left: 15, right: 15),
                child: Text(
                  'Nasanuera kini menghadirkan fitur Academy, '
                  'untuk mendukung proses pembelajaran digital secara terstruktur, fleksibel, dan interaktif. Join sekarang untuk mendapatkan video eksklusif lainnya nya...',
                  style: TextStyle(fontSize: 14, height: 1.6),
                  textAlign: TextAlign.justify,
                ),
              ),

            const SizedBox(height: 24),
            const Text(
              'Mengenal Nasanuera',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),

            FutureBuilder<List<VideoModel>>(
              future: futureVideos,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Text('Tidak ada video tersedia.');
                }

                final videos = snapshot.data!;
                return Column(
                  children: [
                    ...videos.asMap().entries.map((entry) {
                      final index = entry.key;
                      final video = entry.value;

                      // Tampilkan videoCard biasa untuk 2 pertama
                      if (index < 3) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) => PlaylistPage(
                                        currentVideo: video,
                                        videos: videos,
                                      ),
                                ),
                              );
                            },
                            child: VideoCard(video: video),
                          ),
                        );
                      }

                      // Untuk video ketiga ke atas — efek terkunci
                      return Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Opacity(
                              opacity: 0.5,
                              child: VideoCard(video: video),
                            ),
                          ),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              child: const Icon(
                                Icons.lock_outline,
                                color: Colors.white,
                                size: 40,
                              ),
                            ),
                          ),
                        ],
                      );
                    }),

                    if (videos.length > 3) ...[
                      const SizedBox(height: 24),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.amber[100],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.amber),
                        ),
                        child: const Text(
                          '🔒 Daftarkan diri Anda sebagai Star Seller atau Mitra Usaha untuk melihat lebih banyak video eksklusif.',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
