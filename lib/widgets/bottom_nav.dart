import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/pesanan_page.dart';
import '../pages/chat_page.dart';
import '../pages/profil_page.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  const BottomNav({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: const Color(0xFFFF9800),
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        if (index == currentIndex) return;
        Widget nextPage;
        switch (index) {
          case 0:
            nextPage = const HomePage();
            break;
          case 1:
            nextPage = const PesananPage();
            break;
          case 2:
            nextPage = const ChatPage();
            break;
          default:
            nextPage = const ProfilPage();
        }
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => nextPage),
        );
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Pesanan'),
        BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
      ],
    );
  }
}