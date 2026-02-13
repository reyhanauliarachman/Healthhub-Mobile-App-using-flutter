import 'package:flutter/material.dart';
// import 'package:my_project/sign_in_screen/components/socal_card.dart';
import 'package:my_project/signup_screen/components/signup_form.dart';
import 'package:my_project/theme/colors.dart';
import 'package:my_project/theme/size_config.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding:
            EdgeInsets.symmetric(horizontal: getProportionateScreenWidth(20)),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: SizeConfig.screenHeight! * 0.08),
              Text(
                "Sign Up",
                style: TextStyle(
                  fontSize: getProportionateScreenWidth(28),
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Complete your details ",
                textAlign: TextAlign.center,
              ),
              SizedBox(height: SizeConfig.screenHeight! * 0.08),
              SignupForm(),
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
              Text(
                "By continuing you confirm that you agree with our \nTerms and Conditions.",
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      ),
    );
  }
}
