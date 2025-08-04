import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:nasanuera_academy/core/constants/variables.dart';
import '../models/video_model.dart';

class VideoService {
  // Ambil semua video dari endpoint: /api/videos
  static Future<List<VideoModel>> fetchVideos() async {
    final url = Uri.parse('${Variables.baseUrl}/api/videos');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List data = body['data'];
      return data.map((item) => VideoModel.fromJson(item)).toList();
    } else {
      throw Exception('Gagal mengambil semua video');
    }
  }

  // Ambil video berdasarkan ID subjek dari endpoint: /api/subjects/{id}/videos
  static Future<List<VideoModel>> fetchVideosBySubject(int subjectId) async {
    final url = Uri.parse('${Variables.baseUrl}/api/subjects/$subjectId/videos');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List data = body['data'];
      return data.map((item) => VideoModel.fromJson(item)).toList();
    } else {
      throw Exception('Gagal mengambil video untuk subjek ID $subjectId');
    }
  }
}
