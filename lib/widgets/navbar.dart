import 'package:flutter/material.dart';
import '../view/crud_page.dart';
import '../view/home_view.dart';
import '../view/profile_page.dart';

class MyNavbar extends StatelessWidget {
  final int currentIndex;

  const MyNavbar({super.key, required this.currentIndex});

  void _go(BuildContext context, int i) {
    if (i == currentIndex) return; // biar ga reload halaman sama

    if (i == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const CrudPage()),
      );
    } else if (i == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeView()),
      );
    } else if (i == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => ProfileView()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (i) => _go(context, i),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.list),
          label: "CRUD",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: "Profile",
        ),
      ],
    );
  }
}
