import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:ionicons/ionicons.dart';
import 'package:my_project/history/order_tracking_page.dart';
import 'package:my_project/pages/cart_page.dart';
import 'package:my_project/pages/menu_page.dart';
import 'package:my_project/profil/profile_screen.dart';
import 'package:my_project/sign_in_screen/sign_in_screen.dart';
import 'package:my_project/theme/colors.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderHistoryPage extends StatefulWidget {
  @override
  _OrderHistoryPageState createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  List<Map<String, dynamic>> orderHistory = [];

  int currentTab = 0;

  @override
  void initState() {
    super.initState();
    _loadOrderHistory();
  }

  Future<void> _loadOrderHistory() async {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('orders')
          .orderBy('timestamp', descending: true)
          .get();

      List<Map<String, dynamic>> orders = snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return {
          'orderId': data['orderId'] ?? 'Unknown',
          'date': data['date'] ?? 'Unknown',
          'total': data['total']?.toDouble() ?? 0.0,
          'items': data['items'] ?? [],
          'address': data['address'] ?? 'Alamat tidak tersedia',
          'status': data['status']?.toString() ?? 'Pesanan diterima',
        };
      }).toList();

      setState(() {
        orderHistory = orders;
      });
    } catch (e) {
      print('Error mengambil riwayat pesanan: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        foregroundColor: secondaryColor,
        title: Text(
          "Order History",
          style: GoogleFonts.outfit(color: primaryColor),
        ),
        elevation: 0,
        backgroundColor: primaryColor,
        centerTitle: true,
        iconTheme: IconThemeData(
          color: secondaryColor,
        ),
      ),
      body: orderHistory.isEmpty
          ? Center(
              child: Text(
                "Belum ada pesanan",
                style: GoogleFonts.outfit(fontSize: 18, color: kTextColor),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: orderHistory.length,
              itemBuilder: (context, index) {
                final order = orderHistory[index];
                final orderId = order['orderId'] ?? 'Unknown';
                final date = order['date'] != 'Unknown'
                    ? DateFormat('dd MMM yyyy, HH:mm')
                        .format(DateTime.parse(order['date']))
                    : 'Unknown date';
                final total = currencyFormatter.format(order['total']);

                return Card(
                  margin: const EdgeInsets.only(bottom: 16.0),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Order ID: $orderId",
                              style: GoogleFonts.outfit(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: primaryColor,
                              ),
                            ),
                            Icon(
                              Icons.check_circle_outline,
                              color: primaryColor,
                              size: 24,
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Date: $date",
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            color: kTextColor,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Total: $total",
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            color: kTextColor,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Address: ${order['address']}",
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            color: kTextColor,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Status: ${order['status'] ?? 'Status tidak tersedia'}",
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OrderTrackingPage(
                                    orderId: order['orderId']),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Tracking Order',
                            style: TextStyle(color: secondaryColor),
                          ),
                        ),
                        SizedBox(height: 8),
                        Divider(),
                        SizedBox(height: 8),
                        Text(
                          "Items:",
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        ...List.generate(order['items'].length, (itemIndex) {
                          final item = order['items'][itemIndex];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2.0),
                            child: Text(
                              '${item['name']} x ${item['quantity']}',
                              style: GoogleFonts.outfit(
                                fontSize: 14,
                                color: kTextColor,
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                );
              },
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
}
