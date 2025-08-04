class PdfModel {
  final int id;
  final int subjectId;
  final String title;
  final int pages;
  final String pdfUrl;

  PdfModel({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.pages,
    required this.pdfUrl,
  });

  factory PdfModel.fromJson(Map<String, dynamic> json) {
    return PdfModel(
      id: json['id'],
      subjectId: json['subject_id'],
      title: json['title'],
      pages: json['pages'],           
      pdfUrl: json['pdf_url'],        
    );
  }
}
