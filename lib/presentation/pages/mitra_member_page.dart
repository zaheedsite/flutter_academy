import 'package:flutter/material.dart';
import 'package:nasanuera_academy/data/models/subject_model.dart';
import 'package:nasanuera_academy/presentation/pages/detail_mitra_page.dart';
import '../widgets/header_mitra_member.dart';
import '../widgets/subject_mitra_card.dart';

class MitraMemberPage extends StatefulWidget {
  const MitraMemberPage({super.key});

  @override
  State<MitraMemberPage> createState() => _MitraMemberPageState();
}

class _MitraMemberPageState extends State<MitraMemberPage> {
  List<SubjectModel> _allSubjects = [];
  String _searchQuery = '';
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchSubjects();
  }

  Future<void> _fetchSubjects() async {
    try {
      final subjects = await SubjectModel.fetchMitraUsahaSubjects();
      setState(() {
        _allSubjects = subjects;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child:
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                ? Center(child: Text('Error: $_error'))
                : Column(
                  children: [
                    const HeaderMitraUsaha(),
                    const SizedBox(height: 12),

                    // 🔍 Search Bar Only (tanpa filter dropdown)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextField(
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value;
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'Cari nama kelas...',
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // 📚 List of Subject Cards
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _filteredSubjects().length,
                        itemBuilder: (context, index) {
                          final subject = _filteredSubjects()[index];

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: SubjectCard(
                              title: subject.title,
                              videoCount: subject.jumlahVideo,
                              imageUrl: subject.thumbnail,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) =>
                                            DetailMitraPage(subject: subject),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
      ),
    );
  }

  List<SubjectModel> _filteredSubjects() {
    if (_searchQuery.isEmpty) return _allSubjects;

    return _allSubjects
        .where(
          (s) =>
              s.title.toLowerCase().contains(_searchQuery.trim().toLowerCase()),
        )
        .toList();
  }
}
