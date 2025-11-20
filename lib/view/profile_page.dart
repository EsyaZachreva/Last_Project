import 'package:flutter/material.dart';
import 'package:last_project/widgets/navbar.dart';

class ProfileView extends StatelessWidget {
  static const routeName = '/profile';

  const ProfileView({super.key}); // route name

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const MyNavbar(currentIndex: 2),
      appBar: AppBar(
        title: Text('Profile'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            // Foto Profil
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                  'https://via.placeholder.com/150/0000FF/FFFFFF?text=Profile'),
            ),
            SizedBox(height: 12),
            // Nama & Username
            Text(
              'Esya Audio',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              '@esya_audio',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 12),
            // Bio singkat
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                'Audiophile & Music Lover. Sharing tips, reviews, and everything audio.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
            ),
            SizedBox(height: 20),
            Divider(),
            // Info List
            ListTile(
              leading: Icon(Icons.email),
              title: Text('Email'),
              subtitle: Text('esya.audio@example.com'),
            ),
            ListTile(
              leading: Icon(Icons.phone),
              title: Text('Phone'),
              subtitle: Text('+62 812 3456 7890'),
            ),
            ListTile(
              leading: Icon(Icons.location_city),
              title: Text('Location'),
              subtitle: Text('Malang, Indonesia'),
            ),
            Divider(),
            SizedBox(height: 10),
            // Tombol Edit Profile
            ElevatedButton.icon(
              onPressed: () {
                // dummy action
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Edit Profile clicked!')),
                );
              },
              icon: Icon(Icons.edit),
              label: Text('Edit Profile'),
              style: ElevatedButton.styleFrom(
                padding:
                    EdgeInsets.symmetric(horizontal: 32.0, vertical: 12.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
