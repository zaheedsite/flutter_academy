import 'package:nasanuera_academy/core/constants/variables.dart';

class VideoModel {
  final int id;
  final String title;
  final String description;
  final String videoUrl;
  final String duration;
  final String thumbnail;

  VideoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.duration,
    required this.thumbnail,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      videoUrl: json['video_url'],
      duration: json['duration'],
      thumbnail: '${Variables.baseUrl}/storage/${json['thumbnail']}',

    );
  }
}
