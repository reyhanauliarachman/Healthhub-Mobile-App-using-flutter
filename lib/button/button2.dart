import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_project/theme/colors.dart';

class MyButton2 extends StatelessWidget {
  final String text;
  final void Function()? onTap;

  const MyButton2({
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
            color: secondaryColor,
            borderRadius: BorderRadiusDirectional.circular(20)),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // text
            Text(
              text,
              style: GoogleFonts.outfit(color: kTextColor, fontSize: 18),
            ),

            const SizedBox(width: 10),

            // icon
            Icon(
              Icons.add_shopping_cart_outlined,
              color: kTextColor,
            ),
          ],
        ),
      ),
    );
  }
}
