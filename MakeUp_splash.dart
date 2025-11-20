import 'dart:async';
import 'package:flutter/material.dart';

// Nama class sesuai nama file Anda
class MakeUp_splash extends StatefulWidget {
  const MakeUp_splash({super.key});

  @override
  State<MakeUp_splash> createState() => _MakeUp_splashState();
}

class _MakeUp_splashState extends State<MakeUp_splash> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      // Pindah ke rute '/app' (halaman utama)
      Navigator.pushReplacementNamed(context, '/app');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 223, 244), // Warna background off-white
      body: Center(
        child: Image.asset(
          'assets/LogoRona.png', // Pastikan Anda punya logo ini di folder assets
          width: 200,
        ),
      ),
    );
  }
}