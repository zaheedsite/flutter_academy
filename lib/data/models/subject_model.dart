import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/variables.dart';

class SubjectModel {
  final int id;
  final String title;
  final String description;
  final String role;
  final String thumbnail;
  final int jumlahVideo;

  SubjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.role,
    required this.thumbnail,
    required this.jumlahVideo,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    String rawThumbnail = json['thumbnail'] ?? '';

    // Deteksi apakah thumbnail lokal atau URL penuh
    final isFullUrl = rawThumbnail.startsWith('http');
    final fullThumbnailUrl = isFullUrl
        ? rawThumbnail
        : '${Variables.baseUrl}/storage/$rawThumbnail';

    return SubjectModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      role: json['role'],
      thumbnail: fullThumbnailUrl,
      jumlahVideo: json['jumlah_video'] ?? 0,
    );
  }

  static Future<List<SubjectModel>> fetchByRole(String role) async {
    final url = Uri.parse('${Variables.baseUrl}/api/subjects/$role');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body)['data'];
      return data.map((item) => SubjectModel.fromJson(item)).toList();
    } else {
      throw Exception('Gagal memuat data subjects untuk role $role');
    }
  }

  static Future<List<SubjectModel>> fetchStarSellerSubjects() {
    return fetchByRole('star_seller');
  }

  static Future<List<SubjectModel>> fetchMitraUsahaSubjects() {
    return fetchByRole('mitra_usaha');
  }

  static Future<List<SubjectModel>> fetchGuestSubjects() {
    return fetchByRole('guest');
  }
}
