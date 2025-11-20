import 'package:flutter/material.dart';
import 'package:last_project/view/crud_page.dart';
import 'package:last_project/view/profile_page.dart';
import 'view/splash_screen.dart';
import 'view/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Audio Store',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (BuildContext context) => SplashScreen(),
        '/home': (BuildContext context) => HomeView(),
        '/crud': (BuildContext context) => CrudPage(),
        '/profile': (BuildContext context) => ProfileView(),
      },
    );
  }
}
