import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:ionicons/ionicons.dart';
import 'package:my_project/button/button.dart';
import 'package:my_project/cart/cart_item.dart';
import 'package:my_project/cart/cart_provider.dart';
import 'package:my_project/history/order_history_page.dart';
import 'package:my_project/pages/menu_page.dart';
import 'package:my_project/payment_screen.dart';
import 'package:my_project/product/product.dart';
import 'package:my_project/profil/profile_screen.dart';
import 'package:my_project/sign_in_screen/sign_in_screen.dart';
import 'package:my_project/theme/colors.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final _firstNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  int currentTab = 3;

  @override
  void initState() {
    super.initState();
    Provider.of<CartProvider>(context, listen: false).fetchCartItems();
  }

  void removeProductFromCart(Product product, BuildContext context) {
    Provider.of<CartProvider>(context, listen: false).removeItem(product);
  }

  Future<void> _saveOrderToFirestore(Map<String, dynamic> order) async {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    try {
      order['timestamp'] = FieldValue.serverTimestamp();

      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('orders')
          .add(order);
    } catch (e) {
      print('Error menyimpan pesanan ke Firestore: $e');
    }
  }

  Future<void> _saveOrder(Map<String, dynamic> order) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    List<String> orderHistoryString =
        prefs.getStringList('orderHistory_$uid') ?? [];
    orderHistoryString.add(json.encode(order));

    await prefs.setStringList('orderHistory_$uid', orderHistoryString);
  }

  Future<void> initiatePayment(BuildContext context) async {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final totalPrice = cartProvider.totalPrice;
    final cartItems = cartProvider.cartItems;

    final amountInRupiah = totalPrice.toInt();

    final List<Map<String, dynamic>> items = cartItems.map((cartItem) {
      final product = cartItem.product;
      return {
        'id': product.id.toString(),
        'name': product.name,
        'price': product.price.toInt(),
        'quantity': cartItem.quantity,
      };
    }).toList();

    final url = Uri.parse('http://192.168.18.75:8000/api/midtrans/transaction');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'amount': amountInRupiah,
          'first_name': _firstNameController.text,
          'email': _emailController.text,
          'phone': _phoneController.text,
          'address': _addressController.text,
          'items': items,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        final orderId = data['order_id'] ?? 'Unknown';
        final snapToken = data['token'];
        if (snapToken == null) {
          throw Exception('Snap Token is missing in the response.');
        }

        final newOrder = {
          'orderId': orderId,
          'date': DateTime.now().toIso8601String(),
          'total': totalPrice.toDouble(),
          'items': items,
          'address': _addressController.text,
        };

        await _saveOrderToFirestore(newOrder);
        cartProvider.clearCart();

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PaymentScreen(snapToken: snapToken),
          ),
        );
      } else {
        throw Exception('Failed to create transaction.');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    final totalPrice = cartProvider.totalPrice;

    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        foregroundColor: secondaryColor,
        title: Text(
          "My cart",
          style: GoogleFonts.outfit(
            color: primaryColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        backgroundColor: secondaryColor,
        centerTitle: true,
        iconTheme: IconThemeData(color: primaryColor),
      ),
      body: SingleChildScrollView(
        // Use SingleChildScrollView to scroll both sections together
        child: Column(
          children: [
            const SizedBox(height: 30),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    "Customer Detail",
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: sixColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Detail Pembeli Section
            Container(
              width: double.infinity, // Lebar penuh sesuai dengan parent
              height: 300, // Tinggi container
              margin: const EdgeInsets.symmetric(
                  horizontal: 20.0, vertical: 10), // Margin luar
              decoration: BoxDecoration(
                color: Color.fromARGB(
                    255, 222, 240, 255), // Warna latar belakang container
                borderRadius: BorderRadius.circular(20), // Sudut melengkung
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3), // Warna bayangan
                    spreadRadius: 2, // Radius sebaran
                    blurRadius: 5, // Radius blur
                    offset: Offset(0, 3), // Posisi bayangan (x, y)
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16.0, vertical: 10), // Padding dalam
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 15),
                  _buildTextField(_firstNameController, "Name",
                      prefixIcon: Icons.person_outline),
                  const SizedBox(height: 10),
                  _buildTextField(_emailController, "Email",
                      prefixIcon: Icons.mail_outline),
                  const SizedBox(height: 10),
                  _buildTextField(_phoneController, "Phone Number",
                      prefixIcon: Icons.phone_outlined,
                      inputType: TextInputType.phone),
                  const SizedBox(height: 10),
                  _buildTextField(_addressController, "Address",
                      prefixIcon: Icons.location_on_outlined),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Cart List",
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: sixColor,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Product List Section
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: cartProvider.cartItems.length,
              itemBuilder: (context, index) {
                final CartItem cartItem = cartProvider.cartItems[index];
                final product = cartItem.product;
                final quantity = cartItem.quantity;

                return Card(
                  color: Color.fromARGB(255, 222, 240, 255),
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 16.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gambar Produk
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            product.imageUrl
                                .replaceFirst('127.0.0.1', '192.168.18.75'),
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 16),

                        // Detail Produk
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: sixColor,
                                ),
                              ),
                              Text(
                                'Detail: ${product.description}', // Tambahkan kategori produk
                                style: GoogleFonts.outfit(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                              Text(
                                currencyFormatter.format(product.price),
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Tombol Kontrol Kuantitas
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // Tombol Hapus
                            IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.redAccent),
                              onPressed: () =>
                                  removeProductFromCart(product, context),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove),
                                  onPressed: () {
                                    if (quantity > 1) {
                                      cartProvider.addItem(product, -1);
                                    }
                                  },
                                ),
                                Text(
                                  '$quantity',
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add),
                                  onPressed: () {
                                    cartProvider.addItem(product, 1);
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Total Price and Payment Button Section
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text(
                    'Total : ${currencyFormatter.format(totalPrice)}',
                    style: GoogleFonts.outfit(
                      color: kTextColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  MyButton(
                    text: "Pay Now",
                    onTap: () => initiatePayment(context),
                    backgroundColor: primaryColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ====== BOTTOM APPBAR ======
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            currentTab = 2;
          });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MenuPage()),
          );
        },
        shape: const CircleBorder(),
        backgroundColor: primaryColor,
        child: const Icon(
          Iconsax.home,
          color: Colors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: SafeArea(
        child: BottomAppBar(
          elevation: 5,
          height: 73,
          color: secondaryColor,
          shape: const CircularNotchedRectangle(),
          notchMargin: 5,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Logout Button
              Flexible(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      currentTab = 1; // Update tab index
                    });
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => SignInScreen()),
                    );
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Ionicons.log_out_outline,
                        color: currentTab == 1
                            ? primaryColor
                            : Colors.grey.shade400,
                        size: 28,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Logout',
                        style: TextStyle(
                          color: currentTab == 1
                              ? primaryColor
                              : Colors.grey.shade400,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Orders Button
              Flexible(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      currentTab = 0; // Update tab index
                    });
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => OrderHistoryPage()),
                    );
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Ionicons.file_tray_full_outline,
                        color: currentTab == 0
                            ? primaryColor
                            : Colors.grey.shade400,
                        size: 28,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Orders',
                        style: TextStyle(
                          color: currentTab == 0
                              ? primaryColor
                              : Colors.grey.shade400,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Cart Button
              Flexible(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      currentTab = 3; // Update tab index
                    });
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CartPage()),
                    );
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Ionicons.cart_outline,
                        color: currentTab == 3
                            ? primaryColor
                            : Colors.grey.shade400,
                        size: 28,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Cart',
                        style: TextStyle(
                          color: currentTab == 3
                              ? primaryColor
                              : Colors.grey.shade400,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Profile Button
              Flexible(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      currentTab = 4; // Update tab index
                    });
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProfileScreen()),
                    );
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Ionicons.person_outline,
                        color: currentTab == 4
                            ? primaryColor
                            : Colors.grey.shade400,
                        size: 28,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Profile',
                        style: TextStyle(
                          color: currentTab == 4
                              ? primaryColor
                              : Colors.grey.shade400,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    TextInputType inputType = TextInputType.text,
    IconData? prefixIcon, // Tambahkan ikon opsional
  }) {
    return TextField(
      controller: controller,
      keyboardType: inputType,
      style: GoogleFonts.outfit(
        fontSize: 16,
        color: kTextColor, // Warna teks
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.outfit(
          color: Colors.grey[600],
          fontSize: 14,
        ),
        hintText: 'Enter your $label', // Placeholder interaktif
        hintStyle: GoogleFonts.outfit(
          color: Colors.grey[400],
          fontSize: 14,
        ),
        prefixIcon: prefixIcon != null
            ? Icon(
                prefixIcon,
                color: Colors.grey[600],
              )
            : null, // Ikon di sisi kiri (opsional)
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: primaryColor,
            width: 2.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Colors.grey[400]!,
            width: 1.5,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        fillColor: Colors.white,
        filled: true,
      ),
    );
  }
}
