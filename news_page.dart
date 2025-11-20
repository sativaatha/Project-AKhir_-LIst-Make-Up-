import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  final CarouselController _controller = CarouselController();


  // Daftar gambar untuk slider
  final List<String> imgList = [
    'assets/model 1.jpeg',
    'assets/model 2.jpeg',
    'assets/berita 1.jpg',
    'assets/berita 2.jpg',
    'assets/berita rona 1.png',
    'assets/berita rona 2.png',
    'assets/berita skintone.jpg',
  ];

  int _current = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          height: 45,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 255, 223, 242),
            borderRadius: BorderRadius.circular(25),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search....',
              prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 10,
              ),
            ),
          ),
        ),
        // Sesuaikan warna Appbar
        backgroundColor: Theme.of(
          context,
        ).colorScheme.secondary.withOpacity(0.3),
        elevation: 0,
      ),
      body: ListView(
        children: [
          SizedBox(height: 16),
          // --- CAROUSEL SLIDER ---
          CarouselSlider(
           
            items: imgList
                .map(
                  (item) => Container(
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(12.0)),
                      child: Image.asset(
                        item,
                        fit: BoxFit.cover,
                        width: 1000,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: const Color.fromARGB(255, 255, 215, 246),
                          child: Center(child: Icon(Icons.image_not_supported)),
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
                
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              aspectRatio: 2.0,
              onPageChanged: (index, reason) {
                setState(() {
                  _current = index;
                });
              },
            ),
          ),

          // --- INDIKATOR TITIK-TITIK ---
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: imgList.asMap().entries.map((entry) {
          //     return GestureDetector(
          //       onTap: () => _controller.animateToItem(entry.key),
          //       child: Container(
          //         width: 8.0,
          //         height: 8.0,
          //         margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
          //         decoration: BoxDecoration(
          //           shape: BoxShape.circle,
          //           color:
          //               (Theme.of(context).brightness == Brightness.dark
          //                       ? Colors.white
          //                       : Color(0xFF8C3A4B))
          //                   .withOpacity(_current == entry.key ? 0.9 : 0.4),
          //         ),
          //       ),
          //     );
          //   }).toList(),
          // ),

          // --- KARTU BERITA ---
          _buildNewsCard(
            context,
            "assets/latte makeup.jpg",
            "\"Latte Makeup\" Masih Mendominasi",
            "Tampilan \"Latte Makeup\" tetap menjadi favorit di kalangan anak gen z",
          ),
          _buildNewsCard(
            context,
            "assets/stawberry makeup.png",
            "Pesona Segar \"Strawberry Makeup\"",
            "\"Strawberry Makeup\" menjadi viral karena tampilan yag segar dan fresh di muka",
          ),
          _buildNewsCard(
            context,
            "assets/skin butter.webp",
            "Era \"My Skin But Better\"",
            "Banyak pengguna makeup kini beralih ke skin butter karena memberikan tampilan yang lebih natural dan bagus",
          ),
          _buildNewsCard(
            context,
            "assets/model 1.jpeg",
            "Era \"My Skin But Better\"",
            "Banyak pengguna makeup kini beralih ke look make up seperti idol idol korea",
          ),
          _buildNewsCard(
            context,
            "assets/berita skintone.jpg",
            "Era \"My Skin But Better\"",
            "Banyak sekali generasi z yang bingung  untuk memilih shade yang cocok. ayo chek skintone mu untuk mendapatkan shade yang di inginkan",
          ),
          _buildNewsCard(
            context,
            "assets/berita rona 1.png",
            "Era \"My Skin But Better\"",
            "Rona makeup menghadirkan berbagai pilihan produk yang sesuai dengan kebutuhan makeupmu sehari hari",
          ),
        ],
      ),
    );
  }

  Widget _buildNewsCard(
    BuildContext context,
    String imagePath,
    String title,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        elevation: 0,
        color: const Color.fromARGB(255, 255, 216, 240),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  imagePath,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
