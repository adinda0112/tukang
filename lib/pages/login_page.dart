import 'package:flutter/material.dart';
import 'home_page.dart';
import 'splash_page.dart';

class LoginPage extends StatelessWidget {
  final String type; // 'email' atau 'phone'

  const LoginPage({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final inputController = TextEditingController();
    final passwordController = TextEditingController();
    final isEmail = type == 'email';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const SplashPage()),
            );
          },
        ),
        title: Text(
          isEmail ? 'Login dengan Email' : 'Login dengan No. Ponsel',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        child: Column(
          children: [
            // 🔸 Ganti ikon dengan logo gambar
            Image.asset(
              'assets/images/logo_temantukang.png',
              width: MediaQuery.of(context).size.width * 0.5,
            ),
            const SizedBox(height: 20),

            const Text(
              'Selamat Datang!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Masuk untuk melanjutkan',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 40),

            // Input Email / No. Ponsel
            TextField(
              controller: inputController,
              keyboardType: isEmail
                  ? TextInputType.emailAddress
                  : TextInputType.phone,
              decoration: InputDecoration(
                labelText: isEmail ? 'Alamat Email' : 'Nomor Telepon',
                prefixIcon: Icon(
                  isEmail ? Icons.email_outlined : Icons.phone_android,
                  color: Colors.orange,
                ),
                filled: true,
                fillColor: Colors.orange.withOpacity(0.05),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Input Password
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Kata Sandi',
                prefixIcon: const Icon(
                  Icons.lock_outline,
                  color: Colors.orange,
                ),
                filled: true,
                fillColor: Colors.orange.withOpacity(0.05),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Tombol Login
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const HomePage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                child: const Text(
                  'Masuk',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
