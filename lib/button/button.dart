import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:my_project/theme/colors.dart';

class MyButton extends StatelessWidget {
  final String text;
  final void Function()? onTap;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;

  const MyButton({
    super.key,
    required this.text,
    required this.onTap,
    this.backgroundColor = Colors.blue, // Default background color
    this.textColor = Colors.white, // Default text color
    this.icon, // Optional icon
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text
            Text(
              text,
              style: GoogleFonts.outfit(
                color: textColor,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (icon != null) ...[
              const SizedBox(width: 10), // Spacing
              Icon(
                icon,
                color: textColor,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
