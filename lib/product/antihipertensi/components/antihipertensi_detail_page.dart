import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:my_project/cart/cart_provider.dart';
import 'package:my_project/product/product.dart';
import 'package:my_project/theme/colors.dart';
import 'package:provider/provider.dart';

class AntihipertensiDetailPage extends StatefulWidget {
  final Product product;

  const AntihipertensiDetailPage({super.key, required this.product});

  @override
  State<AntihipertensiDetailPage> createState() =>
      _AntihipertensiDetailPageState();
}

class _AntihipertensiDetailPageState extends State<AntihipertensiDetailPage> {
  int quantityCount = 0;

  void decrementQuantity() {
    setState(() {
      if (quantityCount > 0) {
        quantityCount--;
      }
    });
  }

  void incrementQuantity() {
    setState(() {
      quantityCount++;
    });
  }

  void addToCart() {
    if (quantityCount > 0) {
      // Add the product to the cart
      Provider.of<CartProvider>(context, listen: false)
          .addItem(widget.product, quantityCount);

      // Show confirmation dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
          backgroundColor: const Color(0xFFF5FAFF), // Warna biru muda lembut
          contentPadding: const EdgeInsets.all(20),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Ikon sukses
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.green.withOpacity(0.1),
                child: Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 40,
                ),
              ),
              const SizedBox(height: 15),

              // Pesan utama
              Text(
                "Added to Cart!",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                backgroundColor: Color.fromARGB(255, 93, 159, 213),
              ),
              child: const Text(
                "OK",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final NumberFormat currencyFormat = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.grey[900],
        iconTheme: IconThemeData(
          color: primaryColor,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: ListView(
                children: [
                  // Display the product image
                  Image.network(
                    widget.product.imageUrl.replaceFirst('127.0.0.1',
                        '192.168.18.75'), // Ubah URL untuk emulator
                    loadingBuilder: (BuildContext context, Widget child,
                        ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      } else {
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    (loadingProgress.expectedTotalBytes ?? 1)
                                : null,
                          ),
                        );
                      }
                    },
                    errorBuilder: (BuildContext context, Object error,
                        StackTrace? stackTrace) {
                      debugPrint(
                          'Failed to load image: ${widget.product.imageUrl}');
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error, color: Colors.red, size: 50),
                          SizedBox(height: 10),
                          Text('Failed to load image',
                              style: TextStyle(color: Colors.red)),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  // Display the product name
                  Text(
                    widget.product.name,
                    style: GoogleFonts.roboto(
                      fontSize: 26,
                      fontWeight: FontWeight.w500,
                      color: kTextColor,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Display the description title
                  Text(
                    "Deskripsi",
                    style: GoogleFonts.roboto(
                      color: primaryColor,
                      fontWeight: FontWeight.w400,
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Display the product description
                  Text(
                    widget.product.deskripsiObat,
                    style: GoogleFonts.roboto(
                      color: kTextColor,
                      fontSize: 14,
                      height: 2,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Petunjuk Obat",
                    style: GoogleFonts.roboto(
                      color: primaryColor,
                      fontWeight: FontWeight.w400,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Text(
                    widget.product.petunjuk,
                    style: GoogleFonts.roboto(
                      color: kTextColor,
                      fontSize: 14,
                      height: 2,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),

          // Price + Quantity + Add to Cart button
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(255, 43, 134, 214),
                  const Color.fromARGB(255, 43, 134, 214).withOpacity(0.8)
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ), // Gradien untuk tampilan lebih menarik
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2), // Shadow di bawah Container
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                // Price + Quantity
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Display the product price
                    Text(
                      currencyFormat.format(widget.product.price),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),

                    // Quantity selection
                    Row(
                      children: [
                        // Decrement quantity button
                        Container(
                          decoration: BoxDecoration(
                            color: secondaryColor,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.remove,
                              color: Colors.black,
                            ),
                            onPressed: decrementQuantity,
                          ),
                        ),

                        // Display the current quantity count
                        SizedBox(
                          width: 40,
                          child: Center(
                            child: Text(
                              quantityCount.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),

                        // Increment quantity button
                        Container(
                          decoration: BoxDecoration(
                            color: secondaryColor,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: const Icon(
                              Icons.add,
                              color: Colors.black,
                            ),
                            onPressed: incrementQuantity,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // Add to Cart button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: addToCart,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 5,
                    ),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center, // Teks dan ikon di tengah
                      children: [
                        // Jarak antara ikon dan teks
                        Text(
                          "Add to Cart",
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          Icons
                              .add_shopping_cart_outlined, // Ikon keranjang belanja
                          color: primaryColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
