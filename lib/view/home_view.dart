import 'package:flutter/material.dart';
import 'package:last_project/widgets/navbar.dart';

class HomeView extends StatelessWidget {
  static const routeName = '/home'; // route name untuk navigator

  final List<Map<String, String>> news = [
    {
      "title": "Review Headphone Terbaru 2025",
      "description": "Headphone ini menghadirkan kualitas suara terbaik dengan bass yang mantap.",
      "image": 'assets/images/headphone.jpeg'
    },
    {
      "title": "Speaker Portable Paling Ngetop",
      "description": "Speaker ini cocok buat party di rumah atau di luar.",
      "image": 'assets/images/spk_portable.jpeg'
    },
    {
      "title": "Mixer Audio untuk Pemula",
      "description": "Pelajari cara mencampur musik dengan mudah menggunakan mixer ini.",
      "image": 'assets/images/mixer_pemula.jpg'
    },
    {
      "title": "Tips Memilih Microphone",
      "description": "Tips memilih microphone terbaik untuk rekaman dan streaming.",
      "image": 'assets/images/tips_pilih_mic.jpg'
    },
  ];

  HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const MyNavbar(currentIndex: 1),
      appBar: AppBar(
        title: Text("Audio News"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: news.length,
        itemBuilder: (context, index) {
          final item = news[index];
          return Card(
            margin: EdgeInsets.all(10),
            elevation: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  item['image']!,
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    item['title']!,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                  child: Text(
                    item['description']!,
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                ),
                SizedBox(height: 8),
              ],
            ),
          );
        },
      ),
    );
  }
}
