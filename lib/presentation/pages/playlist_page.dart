import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:nasanuera_academy/core/theme/color.dart';
import 'package:video_player/video_player.dart';
import '../../data/models/video_model.dart';
import '../widgets/video_card.dart';

class PlaylistPage extends StatefulWidget {
  final List<VideoModel> videos;
  final VideoModel currentVideo;

  const PlaylistPage({
    super.key,
    required this.videos,
    required this.currentVideo,
  });

  @override
  State<PlaylistPage> createState() => _PlaylistPageState();
}

class _PlaylistPageState extends State<PlaylistPage> {
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  bool _isPlaying = false;
  bool _isLoadingVideo = false;
  late VideoModel selectedVideo;

  @override
  void initState() {
    super.initState();
    selectedVideo = widget.currentVideo;
  }

  Future<void> _initializePlayer(VideoModel video) async {
    setState(() {
      _isLoadingVideo = true;
      _isPlaying = false;
      selectedVideo = video;
    });

    await Future.delayed(const Duration(milliseconds: 500));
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
      _isLoadingVideo = false;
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
    final video = selectedVideo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Video'),
        centerTitle: true,
        backgroundColor: const Color(0xFFF2FFFC),
        elevation: 0,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: const Color(0xFFF2FFFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video player / thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child:
                  _isPlaying && _chewieController != null
                      ? Stack(
                        children: [
                          AspectRatio(
                            aspectRatio:
                                _chewieController!
                                    .videoPlayerController
                                    .value
                                    .aspectRatio,
                            child: Chewie(controller: _chewieController!),
                          ),
                          Positioned.fill(
                            child: Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.translucent,
                                    onDoubleTap:
                                        () => _seekBy(
                                          const Duration(seconds: -10),
                                        ),
                                    child: Container(),
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.translucent,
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
                      )
                      : Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.network(
                            video.thumbnail,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 200,
                                color: Colors.grey[300],
                                child: const Center(
                                  child: Icon(Icons.broken_image),
                                ),
                              );
                            },
                          ),
                          if (_isLoadingVideo)
                            const CircularProgressIndicator()
                          else
                            GestureDetector(
                              onTap: () => _initializePlayer(video),
                              child: const Icon(
                                Icons.play_circle_fill,
                                size: 64,
                                color: AppColors.primary,
                              ),
                            ),
                        ],
                      ),
            ),

            const SizedBox(height: 16),

            // Judul dan durasi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    video.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  video.duration,
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Deskripsi
            if (video.description.isNotEmpty)
              Text(
                video.description,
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
                color: Color(0xFF3ABA6F),
              ),
            ),

            const SizedBox(height: 10),

            // List video
            Column(
              children:
                  widget.videos.asMap().entries.map((entry) {
                    final index = entry.key;
                    final v = entry.value;
                    final isLocked = index >= 3;

                    return Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GestureDetector(
                            onTap: () {
                              if (isLocked) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Daftarkan diri Anda untuk mengakses video ini.',
                                    ),
                                  ),
                                );
                              } else {
                                _initializePlayer(v);
                              }
                            },
                            child: Opacity(
                              opacity: isLocked ? 0.4 : 1.0,
                              child: VideoCard(video: v),
                            ),
                          ),
                        ),
                        if (isLocked)
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Center(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child: Text(
                                    'Daftarkan diri Anda untuk melihat video lainnya',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black87,
                                          offset: Offset(0, 1),
                                          blurRadius: 4,
                                        ),
                                      ],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  }).toList(),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
