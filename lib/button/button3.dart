import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_project/theme/colors.dart';

class MyButton3 extends StatelessWidget {
  final String text;
  final void Function()? onTap;

  const MyButton3({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadiusDirectional.circular(20)),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // text
            Text(
              text,
              style: GoogleFonts.outfit(color: secondaryColor, fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
