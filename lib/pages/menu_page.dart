import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:my_project/history/order_history_page.dart';
import 'package:my_project/medicine/product_list_widget.dart';
import 'package:my_project/pages/my_app_bar.dart';
// import 'package:my_project/pages/rekomendasi_obat_page.dart';
import 'package:my_project/product/product.dart';
import 'package:my_project/search/search_one.dart';
import 'package:my_project/search_sec/search_two.dart';
import 'package:my_project/search_three/search_three.dart';
// import 'package:my_project/side_menu/side_menu.dart';
import 'package:my_project/pages/cart_page.dart';
import 'package:my_project/pages/category.dart';
import 'package:my_project/pages/slider.dart';
import 'package:my_project/profil/profile_screen.dart';
import 'package:my_project/sign_in_screen/sign_in_screen.dart';
import 'package:my_project/splash_screen/splash_screen.dart';
import 'package:rive/rive.dart';
import 'package:my_project/medicine/medicine_details_page.dart';
import 'package:my_project/theme/colors.dart';
// import '../medicine/medicine_tile.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter/material.dart' as flutter_material;

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int currentTab = 2;
  final TextEditingController _searchController = TextEditingController();

  // List to hold products
  List<Product> products = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() async {
    try {
      List<Product> fetchedProducts = await fetchProducts(minId: 31, maxId: 36);
      setState(() {
        products = fetchedProducts;
        isLoading = false;
      });
    } catch (e) {
      print('Error fetching products: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  void navigateToProductDetails(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MedicineDetailsPage(product: product),
      ),
    );
  }

  late SMIBool isSideBarClosed;
  bool isSideMenuClosed = true;

  void _performSearch() {
    final query = _searchController.text.trim().toLowerCase();
    print('Search query: $query');
    if (query == 'obat demam') {
      print('Navigating to SearchOne page');
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SearchOne()),
      );
    } else if (query == 'obat batuk') {
      print('Navigating to SearchOne page for obat batuk');
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SearchTwo()),
      );
    } else if (query == 'vitamin') {
      print('Navigating to SearchOne page for obat batuk');
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SearchThree()),
      );
    } else {
      // Handle other search queries or show a message
      print('No match found for query: $query');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: MyAppBar(),

      // ====== navbar ======
      // drawer: Stack(
      //   children: [
      //     Positioned(
      //       width: 288,
      //       height: MediaQuery.of(context).size.height,
      //       child: const SideMenu(),
      //     ),
      //   ],
      // ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // ====== SEARCH BAR ======
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 60,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black26, blurRadius: 10, spreadRadius: 1),
                  ],
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                child: Row(
                  children: [
                    const SizedBox(width: 15),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: const InputDecoration(
                            hintText: "Search here...",
                            border: InputBorder.none,
                            hintStyle: TextStyle(color: kTextColor)),
                      ),
                    ),
                    IconButton(
                      onPressed: _performSearch,
                      icon: const Icon(Ionicons.search, color: kTextColor),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    offset: Offset(5, 5),
                    blurRadius: 20,
                    spreadRadius: 4,
                  ),
                  BoxShadow(
                    color: Colors.white.withOpacity(0.3),
                    offset: Offset(-5, -5),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: Stack(
                children: [
                  // Content (text) at the top
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hello there 👋',
                          style: GoogleFonts.outfit(
                            textStyle: TextStyle(
                              color: secondaryColor.withOpacity(0.9),
                              fontWeight: FontWeight.w700,
                              fontSize: 24,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'how’s everything going\n',
                                style: GoogleFonts.outfit(
                                  textStyle: TextStyle(
                                    color: secondaryColor.withOpacity(0.8),
                                    fontWeight: FontWeight.w700,
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              TextSpan(
                                text: 'for you today?',
                                style: GoogleFonts.outfit(
                                  textStyle: TextStyle(
                                    color: secondaryColor.withOpacity(0.7),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  ),
                  // Image at the bottom-right
                  Align(
                    alignment: Alignment.bottomRight,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: flutter_material.Image.asset(
                        'assets/images/pngwing.png',
                        height: 140, // Adjust height as needed
                        width: 130,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              height: 150,
            ),

            const SizedBox(height: 10),

            // ====== CATEGORY ======
            Category(),

            const SizedBox(height: 10),

            // ====== PRODUCT SLIDER ======
            const ProductSlider(),

            const SizedBox(height: 10),

            // ====== MEDICINE TILES ======
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Recent",
                        style: GoogleFonts.firaSans(
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                          color: sixColor, // Warna utama teks
                          shadows: [
                            Shadow(
                              offset: Offset(0, 3),
                              blurRadius: 6,
                              color: Colors.black
                                  .withOpacity(0.1), // Bayangan halus
                            ),
                          ],
                        ),
                      ),
                      // TextButton(
                      //   onPressed: () {
                      //     // Action untuk "View All" button
                      //     Navigator.pushNamed(context, '/rekomendasiobatpage');
                      //   },
                      //   child: Text(
                      //     "View All",
                      //     style: GoogleFonts.firaSans(
                      //       fontWeight: FontWeight.w600,
                      //       fontSize: 16,
                      //       color: Colors.blue, // Warna tombol
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                  const SizedBox(height: 5), // Spasi antara teks dan list
                  ProductListWidget(
                    products: products,
                    isLoading: isLoading,
                    onProductTap: navigateToProductDetails,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 20),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.start,
            //     crossAxisAlignment:
            //         CrossAxisAlignment.baseline, // Gunakan baseline alignment
            //     textBaseline:
            //         TextBaseline.alphabetic, // Pastikan baseline digunakan
            //     children: [
            //       const SizedBox(width: 10),
            //       Text(
            //         "Article",
            //         style: GoogleFonts.firaSans(
            //           fontWeight: FontWeight.w700,
            //           color: sixColor,
            //           fontSize: 19,
            //         ),
            //         textAlign: TextAlign.left,
            //       ),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),

      // ====== BOTTOM APPBAR ======
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            currentTab = 2;
          });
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
                      MaterialPageRoute(builder: (context) => SplashScreen()),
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
