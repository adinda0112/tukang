import 'package:flutter/material.dart';
import 'login_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/logo_tukang.png',
                  width: 120,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Teman Tukang',
                  style: TextStyle(
                    color: Color(0xFFFF9800),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Sudah punya akun?\nMasuk menggunakan:',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 25),

                // 🔸 Login dengan email
                ElevatedButton.icon(
                  icon: const Icon(Icons.email_outlined, color: Colors.white),
                  label: const Text('Alamat Email'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF9800),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginPage(type: 'email'),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 15),
                const Text('atau', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 15),

                // 🔸 Login dengan no telepon
                ElevatedButton.icon(
                  icon: const Icon(Icons.phone_android, color: Colors.white),
                  label: const Text('No. Ponsel'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF9800),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginPage(type: 'phone'),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),
                const Text('Baru ingin mendaftar?', style: TextStyle(fontSize: 15)),
                const Text(
                  'Hubungi Kami',
                  style: TextStyle(
                    color: Color(0xFFFF9800),
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '(Siapkan foto diri, KTP, KK, & Buku Tabungan)',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}