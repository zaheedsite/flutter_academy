import 'package:flutter/material.dart';
import 'package:nasanuera_academy/core/theme/color.dart';
import 'package:nasanuera_academy/presentation/pages/star_member_page.dart';
import 'package:nasanuera_academy/presentation/pages/star_info_page.dart';

class StarSellerPage extends StatefulWidget {
  const StarSellerPage({super.key});

  @override
  State<StarSellerPage> createState() => _StarSellerPageState();
}

class _StarSellerPageState extends State<StarSellerPage> {
  final TextEditingController _referralController = TextEditingController();
  bool _agreed = false;
  bool _isExpanded = false;

  void _handleJoin() {
    final referralCode = _referralController.text.trim();

    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Anda harus menyetujui persyaratan terlebih dahulu.')),
      );
      return;
    }

    if (referralCode != 'N-1000') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kode referral tidak valid. Gunakan N-1000')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const StarMemberPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Star Seller'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Link ke Star Info Page
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StarInfoPage()),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primary),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Belajar Menjadi Star Seller',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 18, color: AppColors.primary),
                  ],
                ),
              ),
            ),

            //Expandable: Academy Class
            GestureDetector(
              onTap: () {
                setState(() => _isExpanded = !_isExpanded);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Academy Class Untuk Star Seller',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(
                      _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
            if (_isExpanded) ...[
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/banner_star.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Academy Class adalah pelatihan eksklusif untuk para Star Seller agar lebih memahami strategi penjualan, pemasaran digital, dan pengembangan usaha. '
                'Materi disampaikan langsung oleh praktisi bisnis dan trainer berpengalaman di bidangnya.',
                style: TextStyle(fontSize: 14, height: 1.6),
                textAlign: TextAlign.justify,
              ),
            ],

            const SizedBox(height: 20),

            //Form Referral
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Join Kelas Star Seller dengan Kode Referral Anda',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary, ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _referralController,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Kode Referral (Cth. N-1000)',
                      hintStyle: const TextStyle(fontSize: 13),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Checkbox(
                        value: _agreed,
                        onChanged: (val) => setState(() => _agreed = val ?? false),
                        visualDensity: VisualDensity.compact,
                      ),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(color: Colors.black87, fontSize: 12),
                            children: [
                              const TextSpan(text: 'Saya setuju dengan kode etik perusahaan\n'),
                              TextSpan(
                                text: 'dan Marketing Plan Perusahaan',
                                style: const TextStyle(
                                  decoration: TextDecoration.underline,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _handleJoin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Join Kelas Star Seller',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
