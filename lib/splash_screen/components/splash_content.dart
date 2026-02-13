import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:my_project/theme/size_config.dart';
import 'package:my_project/theme/colors.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({
    super.key,
    required this.text1,
    required this.image1,
  });
  final String text1, image1;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Spacer(),
        Text(
          "Health Hub",
          style: GoogleFonts.outfit(
            fontSize: getProportionateScreenWidth(40),
            color: primaryColor,
          ),
        ),
        Text(
          text1,
          textAlign: TextAlign.center,
        ),
        Spacer(flex: 2),
        Lottie.network(
          image1,
          height: getProportionateScreenHeight(350),
          width: getProportionateScreenWidth(300),
        ),
      ],
    );
  }
}
