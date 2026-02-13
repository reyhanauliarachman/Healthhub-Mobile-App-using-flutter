import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:ionicons/ionicons.dart';
import 'package:my_project/history/order_history_page.dart';
import 'package:my_project/pages/cart_page.dart';
import 'package:my_project/pages/menu_page.dart';
import 'package:my_project/sign_in_screen/sign_in_screen.dart';
import 'package:my_project/theme/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark));
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = '';
  String phone = '';
  String address = '';
  String email = '';
  late String userId;

  int currentTab = 4;

  @override
  void initState() {
    super.initState();
    _loadUserId();
  }

  Future<void> _loadUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('userId') ?? '';
    if (userId.isNotEmpty) {
      _fetchProfile();
    }
  }

  Future<void> _fetchProfile() async {
    try {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('profiles')
          .doc(userId)
          .get();
      if (doc.exists) {
        setState(() {
          name = doc['name'];
          phone = doc['phone'];
          address = doc['address'];
          email = doc['email'];
        });
      }
    } catch (e) {
      print('Failed to fetch profile: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        title: Text(
          'My Profile',
          style: GoogleFonts.outfit(color: primaryColor, fontSize: 20),
        ),
        elevation: 0,
        backgroundColor: secondaryColor,
        centerTitle: true,
        iconTheme: IconThemeData(color: primaryColor),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            // Gambar Profil
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.grey[300],
                  radius: 60,
                ),
                Padding(
                  padding: const EdgeInsets.all(
                      35.0), // Sesuaikan padding sesuai kebutuhan
                  child: IconButton(
                    icon: const Icon(Icons.camera_alt, color: Colors.grey),
                    onPressed: () {
                      // Tambahkan fungsi unggah gambar
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Detail Profil
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _buildProfileCard('Name', name, Icons.person),
                  const SizedBox(height: 10),
                  _buildProfileCard('Phone Number', phone, Icons.phone),
                  const SizedBox(height: 10),
                  _buildProfileCard('Address', address, Icons.location_on),
                  const SizedBox(height: 10),
                  _buildProfileCard('Email', email, Icons.email),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Tombol Edit Profil
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditProfileScreen(
                      name: name,
                      phone: phone,
                      address: address,
                      email: email,
                      onUpdate: (newName, newPhone, newAddress, newEmail) {
                        setState(() {
                          name = newName;
                          phone = newPhone;
                          address = newAddress;
                          email = newEmail;
                        });
                      },
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(
                "Edit Profile",
                style: GoogleFonts.outfit(color: secondaryColor, fontSize: 18),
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

  Widget _buildProfileCard(String label, String value, IconData icon) {
    return Card(
      color: twocolor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 3,
      child: ListTile(
        leading: Icon(icon, color: primaryColor),
        title: Text(
          label,
          style: GoogleFonts.outfit(fontSize: 16, color: Colors.grey[700]),
        ),
        subtitle: Text(
          value,
          style: GoogleFonts.outfit(fontSize: 18, color: primaryColor),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

class EditProfileScreen extends StatefulWidget {
  final String name;
  final String phone;
  final String address;
  final String email;
  final Function(String, String, String, String) onUpdate;

  const EditProfileScreen({
    Key? key,
    required this.name,
    required this.phone,
    required this.address,
    required this.email,
    required this.onUpdate,
  }) : super(key: key);

  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController emailController;
  late String userId;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    phoneController = TextEditingController(text: widget.phone);
    addressController = TextEditingController(text: widget.address);
    emailController = TextEditingController(text: widget.email);
    _loadUserId();
  }

  Future<void> _loadUserId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('userId') ?? '';
    if (userId.isEmpty) {
      // Handle empty userId appropriately, e.g., show an error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content:
                Text('User ID is not available. Please try logging in again.')),
      );
    }
  }

  void _saveProfile() async {
    if (userId.isNotEmpty) {
      try {
        // Ambil referensi ke dokumen
        DocumentReference docRef =
            FirebaseFirestore.instance.collection('profiles').doc(userId);

        // Ambil dokumen untuk memeriksa apakah dokumen ada
        DocumentSnapshot docSnapshot = await docRef.get();

        if (docSnapshot.exists) {
          // Jika dokumen ada, perbarui dokumen
          await docRef.update({
            'name': nameController.text,
            'phone': phoneController.text,
            'address': addressController.text,
            'email': emailController.text,
          });
        } else {
          // Jika dokumen tidak ada, tambahkan dokumen baru
          await docRef.set({
            'name': nameController.text,
            'phone': phoneController.text,
            'address': addressController.text,
            'email': emailController.text,
          });
        }

        widget.onUpdate(
          nameController.text,
          phoneController.text,
          addressController.text,
          emailController.text,
        );

        Navigator.pop(context);
      } catch (e) {
        print('Failed to save profile: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save profile: $e')),
        );
      }
    } else {
      // Handle case where userId is empty
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('User ID is empty. Unable to update profile.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit profil',
          style: GoogleFonts.outfit(
            color: primaryColor,
          ),
        ),
        elevation: 0,
        backgroundColor: secondaryColor,
        centerTitle: true,
        iconTheme: IconThemeData(
          color: primaryColor,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 50),
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: primaryColor, // Warna saat TextFormField fokus
                      width: 3.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: thirdColor, // Warna saat TextFormField tidak fokus
                      width: 3.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: phoneController,
                decoration: InputDecoration(
                  labelText: "Phone Number",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: primaryColor, // Warna saat TextFormField fokus
                      width: 3.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: thirdColor, // Warna saat TextFormField tidak fokus
                      width: 3.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: addressController,
                decoration: InputDecoration(
                  labelText: "Address",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: primaryColor, // Warna saat TextFormField fokus
                      width: 3.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: thirdColor, // Warna saat TextFormField tidak fokus
                      width: 3.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: primaryColor, // Warna saat TextFormField fokus
                      width: 3.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: thirdColor, // Warna saat TextFormField tidak fokus
                      width: 3.0,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor, // Warna background tombol
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20), // Border circular
                  ),
                  padding: EdgeInsets.symmetric(
                      horizontal: 40, vertical: 15), // Padding dalam tombol
                ),
                child: Text(
                  "Save",
                  style: GoogleFonts.outfit(
                    color: secondaryColor,
                    fontSize: 18,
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
