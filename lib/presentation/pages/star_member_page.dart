import 'package:flutter/material.dart';
import 'package:nasanuera_academy/data/models/subject_model.dart';
import 'package:nasanuera_academy/presentation/pages/detail_star_page.dart';
import '../widgets/header_star_member.dart';
import '../widgets/subject_star_card.dart';

class StarMemberPage extends StatefulWidget {
  const StarMemberPage({super.key});

  @override
  State<StarMemberPage> createState() => _StarMemberPageState();
}

class _StarMemberPageState extends State<StarMemberPage> {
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
      final subjects = await SubjectModel.fetchStarSellerSubjects();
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
                    const HeaderStarMember(),
                    const SizedBox(height: 12),

                    //Search Bar Only (no filter dropdown)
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
                            vertical: 0,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    //List of Subject Cards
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
                                            DetailStarPage(subject: subject),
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
