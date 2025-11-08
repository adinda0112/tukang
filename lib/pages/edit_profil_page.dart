import 'package:flutter/material.dart';

class EditProfilPage extends StatefulWidget {
  final String nama;
  final String profesi;
  final String telepon;
  final String email;
  final String alamat;

  const EditProfilPage({
    super.key,
    required this.nama,
    required this.profesi,
    required this.telepon,
    required this.email,
    required this.alamat,
  });

  @override
  State<EditProfilPage> createState() => _EditProfilPageState();
}

class _EditProfilPageState extends State<EditProfilPage> {
  late TextEditingController namaController;
  late TextEditingController profesiController;
  late TextEditingController teleponController;
  late TextEditingController emailController;
  late TextEditingController alamatController;

  @override
  void initState() {
    super.initState();
    namaController = TextEditingController(text: widget.nama);
    profesiController = TextEditingController(text: widget.profesi);
    teleponController = TextEditingController(text: widget.telepon);
    emailController = TextEditingController(text: widget.email);
    alamatController = TextEditingController(text: widget.alamat);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9800),
        elevation: 1,
        title: const Text(
          'Edit Profil',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField('Nama Lengkap', namaController),
            _buildTextField('Profesi', profesiController),
            _buildTextField('Nomor Telepon', teleponController),
            _buildTextField('Email', emailController),
            _buildTextField('Alamat', alamatController, maxLines: 2),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // kirim data hasil edit ke halaman profil
                Navigator.pop(context, {
                  'nama': namaController.text,
                  'profesi': profesiController.text,
                  'telepon': teleponController.text,
                  'email': emailController.text,
                  'alamat': alamatController.text,
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profil berhasil diperbarui!')),
                );
              },
              icon: const Icon(Icons.save, color: Colors.white),
              label: const Text(
                'Simpan Perubahan',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF9800),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}