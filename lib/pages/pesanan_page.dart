import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import 'chat_room_page.dart';

class PesananPage extends StatefulWidget {
  const PesananPage({super.key});

  @override
  State<PesananPage> createState() => _PesananPageState();
}

class _PesananPageState extends State<PesananPage> {
  List<Map<String, dynamic>> pesananList = [
    {
      'judul': 'Perbaikan Pipa Bocor',
      'pelanggan': 'Eka Ailyn',
      'tanggal': '18 Okt 2025',
      'status': 'Menunggu Konfirmasi',
      'warna': Colors.orange,
    },
    {
      'judul': 'Perbaikan Pintu Rusak',
      'pelanggan': 'Tara Saputra',
      'tanggal': '15 Okt 2025',
      'status': 'Selesai',
      'warna': Colors.green,
    },
  ];

  void konfirmasiPesanan(int index) {
    setState(() {
      pesananList[index]['status'] = 'Selesai';
      pesananList[index]['warna'] = Colors.green;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pesanan "${pesananList[index]['judul']}" telah dikonfirmasi!',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9800),
        elevation: 1,
        title: const Text(
          'Konfirmasi Pesanan',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pesananList.length,
        itemBuilder: (context, index) {
          final item = pesananList[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['judul'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text('Pelanggan: ${item['pelanggan']}',
                      style: TextStyle(color: Colors.grey[700])),
                  Text('Tanggal: ${item['tanggal']}',
                      style: TextStyle(color: Colors.grey[700])),
                  const SizedBox(height: 12),

                  // Status Badge
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: (item['warna'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        item['status'],
                        style: TextStyle(
                          color: item['warna'],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Tombol Chat
                      TextButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ChatRoomPage(
                                pelanggan: item['pelanggan'],
                                judulPesanan: item['judul'],
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.chat, color: Colors.blue),
                        label: const Text('Chat',
                            style: TextStyle(color: Colors.blue)),
                      ),

                      const SizedBox(width: 8),

                      // Tombol Konfirmasi
                      ElevatedButton(
                        onPressed: item['status'] == 'Selesai'
                            ? null
                            : () => konfirmasiPesanan(index),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('Konfirmasi'),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const BottomNav(currentIndex: 1),
    );
  }
}