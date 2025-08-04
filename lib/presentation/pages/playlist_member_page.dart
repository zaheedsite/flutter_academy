import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:nasanuera_academy/core/theme/color.dart';
import 'package:nasanuera_academy/data/models/subject_model.dart';
import 'package:nasanuera_academy/data/models/video_model.dart';
import 'package:nasanuera_academy/presentation/widgets/video_card.dart';
import 'package:video_player/video_player.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../core/constants/variables.dart';
import 'package:url_launcher/url_launcher.dart';

class PlaylistMemberPage extends StatefulWidget {
  final SubjectModel subject;

  const PlaylistMemberPage({super.key, required this.subject});

  @override
  State<PlaylistMemberPage> createState() => _PlaylistMemberPageState();
}

class _PlaylistMemberPageState extends State<PlaylistMemberPage> {
  List<VideoModel> videos = [];
  VideoModel? selectedVideo;
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  bool _isLoading = true;
  bool _isPlaying = false;
  bool _isInitializing = false;

  @override
  void initState() {
    super.initState();
    _fetchVideos();
  }

  Future<void> _fetchVideos() async {
    final url = Uri.parse(
      '${Variables.baseUrl}/api/subjects/${widget.subject.id}/videos',
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body)['data'];
      setState(() {
        videos = data.map((item) => VideoModel.fromJson(item)).toList();
        if (videos.isNotEmpty) {
          selectedVideo = videos.first;
        }
        _isLoading = false;
      });
    } else {
      throw Exception('Gagal memuat video');
    }
  }

  Future<void> _initializePlayer(VideoModel video) async {
    setState(() {
      _isInitializing = true;
      selectedVideo = video;
    });

    _videoPlayerController?.dispose();
    _chewieController?.dispose();

    _videoPlayerController = VideoPlayerController.network(video.videoUrl);
    await _videoPlayerController!.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController!,
      autoPlay: true,
      looping: false,
      allowFullScreen: true,
      showControls: true,
    );

    setState(() {
      _isInitializing = false;
      _isPlaying = true;
    });
  }

  void _seekBy(Duration offset) {
    final current = _videoPlayerController!.value.position;
    final target = current + offset;
    _videoPlayerController!.seekTo(target);
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.subject.title),
        centerTitle: true,
        backgroundColor: const Color(0xFFF2FFFC),
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      backgroundColor: const Color(0xFFF2FFFC),
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : videos.isEmpty
              ? const Center(
                child: Text(
                  'Belum ada video untuk subject ini.',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
              )
              : SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (!_isPlaying || _isInitializing)
                            Image.network(
                              selectedVideo!.thumbnail,
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          if (_isInitializing)
                            const SizedBox(
                              height: 200,
                              child: Center(child: CircularProgressIndicator()),
                            ),
                          if (_isPlaying &&
                              !_isInitializing &&
                              _chewieController != null)
                            AspectRatio(
                              aspectRatio:
                                  _chewieController!
                                      .videoPlayerController
                                      .value
                                      .aspectRatio,
                              child: Chewie(controller: _chewieController!),
                            ),
                          if (!_isPlaying && !_isInitializing)
                            GestureDetector(
                              onTap: () => _initializePlayer(selectedVideo!),
                              child: const Icon(
                                Icons.play_circle_fill,
                                size: 64,
                                color: AppColors.primary,
                              ),
                            ),
                          if (_isPlaying && !_isInitializing)
                            Positioned.fill(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onDoubleTap:
                                          () => _seekBy(
                                            const Duration(seconds: -10),
                                          ),
                                      child: Container(),
                                    ),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      onDoubleTap:
                                          () => _seekBy(
                                            const Duration(seconds: 10),
                                          ),
                                      child: Container(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            selectedVideo!.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          selectedVideo!.duration,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (selectedVideo!.description.isNotEmpty)
                      Text(
                        selectedVideo!.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    const SizedBox(height: 28),
                    const Text(
                      'Videos',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children:
                          videos.map((v) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: GestureDetector(
                                onTap: () => _initializePlayer(v),
                                child: VideoCard(video: v),
                              ),
                            );
                          }).toList(),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          final Uri url = Uri.parse(
                            'https://wa.me/6288809909099',
                          );
                          try {
                            final launched = await launchUrl(
                              url,
                              mode: LaunchMode.externalApplication,
                            );
                            if (!launched && context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Gagal membuka WhatsApp'),
                                ),
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Terjadi kesalahan: $e'),
                                ),
                              );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          'Konsultasi',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
    );
  }
}
