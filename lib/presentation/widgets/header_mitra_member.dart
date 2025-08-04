import 'package:flutter/material.dart';

class HeaderMitraUsaha extends StatelessWidget {
  const HeaderMitraUsaha({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 220,
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/mitrausahalogo.jpg'), // Ganti sesuai gambar mitra
          fit: BoxFit.cover,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(60),
          bottomRight: Radius.circular(60),
        ),
        color: Colors.transparent,
      ),
      child: Container(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Selamat Datang',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 255, 255, 255),
                  height: 1.2,
                ),
              ),
              const Text(
                'di Academy Class',
                style: TextStyle(
                  fontSize: 20,
                  color: Color.fromARGB(255, 86, 86, 86),
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 18),

              // 🔷 Label "Mitra Usaha"
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 60,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  'Mitra Usaha',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
