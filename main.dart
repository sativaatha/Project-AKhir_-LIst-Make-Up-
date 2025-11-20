import 'package:flutter/material.dart';
import 'splash/MakeUp_splash.dart'; // Impor Splash Screen Anda
import 'view/app_shell.dart'; // Impor App Shell (yang akan menampung 3 tab)

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rona Makeup',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFFD9BFA9), // Rose Gold
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFFD9BFA9), // Rose Gold
          primary: Color(0xFFD9BFA9), 
          secondary: Color(0xFFEBC9C5), // Blush Pink
        ),
        scaffoldBackgroundColor: Color(0xFFFCF9F7), // Latar belakang Off-White
        fontFamily: 'Poppins',
        appBarTheme: AppBarTheme(
          // PERBAIKAN WARNA: Dibuat lebih terang sesuai permintaan Anda
          backgroundColor: Color(0xFFEBC9C5), // Blush Pink Solid
          foregroundColor: Color(0xFF333333),
          elevation: 0,
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: Color(0xFF8C3A4B), // Deep Berry
          unselectedItemColor: Colors.grey[400],
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: true,
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => MakeUp_splash(), // File dari folder splash/
        '/app': (context) => AppShell(), // Halaman utama dengan 3 tab
      },
    );
  }
}
