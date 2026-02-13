import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_project/theme/colors.dart';

class Category extends StatefulWidget {
  @override
  _CategoryState createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  // Daftar nama kategori
  final List<String> categoryNames = [
    'Anti\nhistamin',
    'Vitamin',
    'cough\nmedicine',
    'Antasida',
    'Anti\npiretik',
    'Anti\nhipertensi',
    'Anti\naritmia',
    'Antivirus'
  ];

  // Daftar gambar untuk setiap kategori
  final List<String> categoryImages = [
    'assets/images/category/drop-of-liquid.png',
    'assets/images/category/first-aid-kit-outline.png',
    'assets/images/category/heart-outline-with-a-plus-sign-inside.png',
    'assets/images/category/lifeline-in-a-heart-outline.png',
    'assets/images/category/medical-pill-outline.png',
    'assets/images/category/pill.png',
    'assets/images/category/speech-bubbles-with-a-heart-with-a-lifeline.png',
    'assets/images/category/weight.png'
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Row(
            children: [
              Text(
                "All Categories",
                style: GoogleFonts.firaSans(
                  fontWeight: FontWeight.w700,
                  fontSize: 20, // Slightly larger font size for emphasis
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
            ],
          ),
        ),

        // Menambahkan Padding hanya pada sisi kiri dan kanan
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Wrap(
            spacing: 30, // Adjust the horizontal spacing between categories
            runSpacing: 12, // Adjust the vertical spacing between rows
            children: List.generate(
              categoryNames.length, // Menggunakan panjang kategori
              (index) => CategoryProducts(
                press: () {
                  // Navigasi berdasarkan indeks
                  switch (index) {
                    case 0:
                      Navigator.pushNamed(context, '/antihistamin');
                      break;
                    case 1:
                      Navigator.pushNamed(context, '/searchthree');
                      break;
                    case 2:
                      Navigator.pushNamed(context, '/searchtwo');
                      break;
                    case 3:
                      Navigator.pushNamed(context, '/antasida');
                      break;
                    case 4:
                      Navigator.pushNamed(context, '/antipiretik');
                      break;
                    case 5:
                      Navigator.pushNamed(context, '/antihipertensi');
                      break;
                    case 6:
                      Navigator.pushNamed(context, '/antiaritmia');
                      break;
                    case 7:
                      Navigator.pushNamed(context, '/antivirus');
                      break;
                  }
                },
                image: categoryImages[
                    index], // Pass the correct image for each category
                text: categoryNames[
                    index], // Menggunakan nama kategori dari daftar
                backgroundColor:
                    Colors.primaries[index % Colors.primaries.length],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CategoryProducts extends StatelessWidget {
  const CategoryProducts({
    super.key,
    required this.image,
    required this.text,
    required this.press,
    this.backgroundColor = Colors.blue,
  });

  final String image, text;
  final VoidCallback press;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: SizedBox(
        width: 63, // Smaller width for a more compact layout
        child: Column(
          children: [
            Container(
              height: 40, // Smaller container size for the icon
              width: 45,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    backgroundColor.withOpacity(0.7),
                    backgroundColor.withOpacity(0.3),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius:
                    BorderRadius.circular(5), // Slightly smaller radius
                boxShadow: [
                  BoxShadow(
                    color: backgroundColor.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: Image.asset(
                  image,
                  height: 30, // Smaller icon size
                  width: 30,
                ),
              ),
            ),
            const SizedBox(height: 8), // Reduced space between icon and text
            Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 12, // Smaller font size
                fontWeight: FontWeight.w500,
                color: kTextColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
