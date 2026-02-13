import 'package:another_carousel_pro/another_carousel_pro.dart';
import 'package:flutter/material.dart';
import 'package:my_project/theme/colors.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductSlider extends StatefulWidget {
  const ProductSlider({Key? key}) : super(key: key);

  @override
  _ProductSliderState createState() => _ProductSliderState();
}

class _ProductSliderState extends State<ProductSlider> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row untuk teks "Upcoming Events" dan gambar di sebelahnya
          Row(
            children: [
              // Teks "Upcoming Events"
              Text(
                "Upcoming Event",
                style: GoogleFonts.firaSans(
                  fontWeight: FontWeight.w700,
                  fontSize:
                      20, // Ukuran font sedikit lebih besar untuk penekanan
                  color: sixColor,
                  shadows: [
                    Shadow(
                      offset: Offset(0, 3),
                      blurRadius: 6,
                      color: Colors.black.withOpacity(0.1),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5), // Jarak antara teks dan gambar
              // Gambar di sebelah teks
              Image.asset(
                'lib/images/campfire.png', // Path ke logo API Anda
                height: 22, // Ukuran logo
                width: 22,
              ),
            ],
          ),
          const SizedBox(height: 10), // Jarak antara text dan slider

          // Slider Container
          SizedBox(
            height: 180, // Sesuaikan tinggi slider
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15), // Radius border
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1), // Warna bayangan
                    blurRadius: 10,
                    offset: const Offset(0, 4), // Posisi bayangan
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Stack(
                  children: [
                    AnotherCarousel(
                      images: const [
                        AssetImage('assets/images/slider1.png'),
                        AssetImage('assets/images/slider2.png'),
                        AssetImage('assets/images/slider3.png'),
                      ],
                      dotBgColor: Colors.transparent,
                      dotIncreasedColor: primaryColor,
                      dotColor: Colors.white.withOpacity(0.6),
                      borderRadius:
                          false, // Border sudah ditangani oleh ClipRRect
                      animationCurve: Curves.easeInOut,
                      animationDuration: const Duration(milliseconds: 1000),
                      radius: null,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
