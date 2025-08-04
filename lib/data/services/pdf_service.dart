import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pdf_model.dart';
import 'package:nasanuera_academy/core/constants/variables.dart';

class PdfService {
  final String baseApi = '${Variables.baseUrl}/api';

  Future<List<PdfModel>> getPdfsBySubject(int subjectId) async {
    final response = await http.get(Uri.parse('$baseApi/pdfs'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> list = data['data'];
      return list
          .map((json) => PdfModel.fromJson(json))
          .where(
            (pdf) => pdf.subjectId == subjectId,
          ) 
          .toList();
    } else {
      throw Exception('Failed to load PDFs');
    }
  }
}
