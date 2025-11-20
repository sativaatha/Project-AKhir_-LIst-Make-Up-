import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "This Is The Owner!",
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Color(0xFF333333)),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Column(
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/owner.jpeg'),
              ),
              SizedBox(height: 16),
              Text(
                "MS. Sativa",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 24),
              Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "About owner",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8C3A4B), // Warna Berry
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        "Rona didirikan oleh Sativa Atha Azzahra, seorang pencinta kecantikan dengan visi yang jelas: mendefinisikan ulang kemewahan dalam makeup.\n\n"
                        "Bagi Sativa Atha Azzahra, makeup modern haruslah effortless dan intuitif. Ia frustrasi dengan produk yang terasa berat atau terlihat cakey. "
                        "Ia percaya bahwa rutinitas kecantikan harus menjadi momen yang memanjakan diri, bukan tugas yang rumit.\n\n"
                        "Dengan keyakinan itu, ia memulai perjalanan untuk menciptakan Rona. Nama \"Rona\" dipilih karena melambangkan esensi dari makeup itu sendiri—semburat warna yang halus, kilau sehat yang memancar dari dalam, dan keindahan yang autentik.\n\n"
                        "Visi Sativa Atha Azzahra adalah agar Rona tidak hanya menjadi produk di dalam tas makeup Anda, tetapi juga menjadi pengingat harian bahwa Anda berhak untuk tampil dan merasa bersinar setiap saat.",
                        style: TextStyle(
                            fontSize: 15, height: 1.5, color: Colors.black87),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}