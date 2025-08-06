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
    futureVideos = _fetchVideosBySubjectId(2);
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
      backgroundColor: const Color(0xFFF2FFFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
            RoleSelectionCard(),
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
                  vertical: 16,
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

            if (_isExpanded) ...[
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset('assets/banner_star.jpg', fit: BoxFit.cover),
              ),
              const SizedBox(height: 12),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Text(
                  'Academy Class adalah program pelatihan eksklusif berupa video dan materi untuk anda para Star Seller yang ingin naik level dalam berbisnis. '
                  'Pelajari strategi penjualan, pemasaran digital, dan pengembangan usaha langsung dari praktisi dan mentor bisnis yang berpengalaman. ',
                  style: TextStyle(fontSize: 12, height: 1.5),
                  textAlign: TextAlign.justify,
                ),
              ),
            ],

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

                      // Tampilkan videoCard biasa untuk 3 pertama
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

                      // Untuk video ke-4 ke atas — efek terkunci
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
