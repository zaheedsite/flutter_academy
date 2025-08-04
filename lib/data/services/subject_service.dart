import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/subject_model.dart';
import 'package:nasanuera_academy/core/constants/variables.dart';

class SubjectService {
  static Future<List<SubjectModel>> fetchSubjectsByRole(String role) async {
    final response = await http.get(Uri.parse('${Variables.baseUrl}/subjects/$role'));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => SubjectModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load subjects by role');
    }
  }
}
