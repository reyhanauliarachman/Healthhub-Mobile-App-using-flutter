import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:my_project/button/button.dart';
import 'package:my_project/theme/colors.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const SizedBox(height: 25),

            // shop name
            Text(
              "HEALTH HUB",
              style: GoogleFonts.oswald(
                fontSize: 50,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 1),

            // icon
            Padding(
              padding: const EdgeInsets.all(50.0),
              child: Lottie.network(
                'https://lottie.host/615ea3d3-ca9d-4b62-9cc7-cc31be2784b9/WuMMZa5tLc.json',
                width: 400,
                height: 400,
              ),
            ),

            // title
            Text(
              "Find a Medicine Easily",
              textAlign: TextAlign.center,
              style: GoogleFonts.oswald(
                fontSize: 45,
                color: fourColor,
              ),
            ),

            const SizedBox(height: 1),

            // subtitle
            Text(
              "immediately find the medicine you are looking?",
              textAlign: TextAlign.center,
              style: GoogleFonts.darkerGrotesque(
                fontSize: 20,
                color: Colors.grey[500],
                height: 2,
              ),
            ),

            const SizedBox(height: 1),

            //get started button
            MyButton(
              text: "Get Started",
              onTap: () {
                // go to menu page
                Navigator.pushNamed(context, '/menupage');
              },
            )
          ],
        ),
      ),
    );
  }
}
