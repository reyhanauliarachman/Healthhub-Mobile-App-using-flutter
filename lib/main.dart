import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:my_project/cart/cart_provider.dart';
import 'package:my_project/pages/rekomendasi_obat_page.dart';
import 'package:my_project/payment_screen.dart';
import 'package:my_project/product/add_product_screen.dart';
import 'package:my_project/product/antasida/antasida.dart';
import 'package:my_project/product/antiaritmia/antiaritmia.dart';
import 'package:my_project/product/antihipertensi/antihipertensi.dart';
import 'package:my_project/product/antihistamin/antihistamin.dart';
import 'package:my_project/product/antipiretik/antipiretik.dart';
import 'package:my_project/product/antivirus/antivirus.dart';
import 'package:my_project/product/products_screen.dart';
import 'package:my_project/search/search_one.dart';
import 'package:my_project/search_sec/search_two.dart';
import 'package:my_project/search_three/search_three.dart';
import 'package:my_project/side_menu/side_menu.dart';
import 'package:my_project/firebase_options.dart';
import 'package:my_project/pages/cart_page.dart';
import 'package:my_project/profil/profile_screen.dart';
import 'package:my_project/sign_in_screen/forgot_password/forgot_password_screen.dart';
import 'package:my_project/sign_in_screen/login_success/login_success_screen.dart';
import 'package:my_project/sign_in_screen/sign_in_screen.dart';
import 'package:my_project/signup_screen/signup_screen.dart';
import 'package:my_project/splash_screen/splash_screen.dart';
import 'package:my_project/user_profile_provider.dart';
import 'package:provider/provider.dart';
import 'pages/menu_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => CartProvider(),
          child: MyApp(),
        ),
        ChangeNotifierProvider(create: (_) => UserProfileProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  get snapToken => null;

  get onSubmit => null;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      routes: {
        '/splashscreen': (context) => const SplashScreen(),
        '/signinscreen': (context) => const SignInScreen(),
        '/signupscreen': (context) => const SignupScreen(),
        '/forgotpasswordscreen': (context) => const ForgotPasswordScreen(),
        '/loginsuccessscreen': (context) => const LoginSuccessScreen(),
        '/menupage': (context) => const MenuPage(),
        '/searchone': (context) => const SearchOne(),
        '/searchtwo': (context) => const SearchTwo(),
        '/searchthree': (context) => const SearchThree(),
        '/antihistamin': (context) => const Antihistamin(),
        '/antasida': (context) => const Antasida(),
        '/antipiretik': (context) => const Antipiretik(),
        '/antihipertensi': (context) => const Antihipertensi(),
        '/antiaritmia': (context) => const Antiaritmia(),
        '/antivirus': (context) => const Antivirus(),
        '/sidemenu': (context) => const SideMenu(),
        '/cartpage': (context) => const CartPage(),
        '/profilescreen': (context) => const ProfileScreen(),
        '/addproductscreen': (context) => AddProductScreen(),
        '/productsscreen': (context) => ProductsScreen(),
        '/rekomendasiobatpage': (context) => RekomendasiObatPage(),
        'paymentscreen': (context) => PaymentScreen(snapToken: snapToken),
      },
    );
  }
}
