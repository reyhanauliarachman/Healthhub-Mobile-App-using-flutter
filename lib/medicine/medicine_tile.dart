import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_project/product/product.dart'; // Import Product model
import 'package:my_project/theme/colors.dart';

class MedicineTile extends StatelessWidget {
  final Product product; // Use Product instead of Medicine
  final void Function()? onTap;

  const MedicineTile({
    super.key,
    required this.product,
    required this.onTap,
  });

  String _formatPrice(double price) {
    // Convert price to a string and remove the decimal part if any
    String priceStr = price.toStringAsFixed(0);

    // Check if the length is greater than 2 digits, then add a dot after the first 2 digits
    if (priceStr.length > 2) {
      return 'Rp${priceStr.substring(0, 2)}.${priceStr.substring(2)}'; // Add "Rp" before the price
    }

    return 'Rp$priceStr'; // In case it's less than or equal to 2 digits, return it as is
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 222, 240, 255),
          borderRadius: BorderRadius.circular(10), // Smaller border radius
          border: Border.all(
            color: thirdColor, // Border color
            width: 1.5, // Smaller border width
          ),
        ),
        margin: const EdgeInsets.only(left: 15, right: 10), // Reduced margin
        padding: const EdgeInsets.all(12), // Reduced padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment:
              MainAxisAlignment.start, // Adjusted for more compact layout
          children: [
            // Image
            Image.network(
              product.imageUrl.replaceFirst(
                  '127.0.0.1', '192.168.18.75'), // Use imageUrl from Product
              height: 100, // Reduced image height
              fit: BoxFit.cover, // Adjust fit to cover the area
            ),

            const SizedBox(height: 8), // Reduced space between image and text

            // Text
            Text(
              product.name, // Use name from Product
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: sixColor,
              ), // Smaller font size
              maxLines: 1, // Ensure it fits in one line
              overflow: TextOverflow.ellipsis,
              // Add ellipsis if text overflows
            ),

            const SizedBox(height: 4), // Reduced space between name and price

            // Price Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Price
                Text(
                  _formatPrice(
                      product.price), // Use custom function to format price
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w500,
                    color: primaryColor,
                    fontSize: 12, // Smaller font size
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
