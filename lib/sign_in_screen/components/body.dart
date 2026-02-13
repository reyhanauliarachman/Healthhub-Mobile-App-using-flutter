import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_project/sign_in_screen/components/sign_form.dart';
import 'package:my_project/theme/colors.dart';
// import 'package:my_project/sign_in_screen/components/socal_card.dart';
import 'package:my_project/theme/size_config.dart';
import 'no_account_text.dart';

// ===== HEADER FORM SIGN IN  =====
class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    // Mendapatkan ukuran layar dan menghitung padding di dalam build method
    final double horizontalPadding = getProportionateScreenWidth(20);
    final double textFontSize = getProportionateScreenWidth(28);

    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: SizeConfig.screenHeight! * 0.04),
                Text(
                  "Welcome",
                  style: TextStyle(
                    color: kTextColor,
                    fontSize: textFontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Sign in with email and password",
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: SizeConfig.screenHeight! * 0.08),
                const SignForm(),
                SizedBox(height: SizeConfig.screenHeight! * 0.08),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     SocalCard(
                //       icon: "assets/icons/google-svgrepo-com.svg",
                //       press: () {},
                //     ),
                //     SocalCard(
                //       icon: "assets/icons/facebook2-svgrepo-com.svg",
                //       press: () {},
                //     ),
                //     SocalCard(
                //       icon: "assets/icons/twitter-color-svgrepo-com.svg",
                //       press: () {},
                //     ),
                //   ],
                // ),
                SizedBox(
                  height: getProportionateScreenHeight(20),
                ),
                NoAccountText()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
