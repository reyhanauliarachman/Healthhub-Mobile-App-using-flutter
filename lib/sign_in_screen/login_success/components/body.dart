import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
// import 'package:my_project/button/button3.dart';
import 'package:my_project/theme/size_config.dart';
import 'package:my_project/theme/colors.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: SizeConfig.screenHeight! * 0.04),
        Center(
          child: Lottie.network(
            'https://lottie.host/872cd9ea-e0df-469b-9caa-242f5aca0833/4VueZQPJvI.json',
            height: SizeConfig.screenHeight! * 0.4,
            frameRate: FrameRate.max,
            repeat: false,
          ),
        ),
        SizedBox(height: SizeConfig.screenHeight! * 0.06),
        Text(
          "Login Success!",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: getProportionateScreenWidth(28),
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
        SizedBox(height: SizeConfig.screenHeight! * 0.02),
        const Spacer(),
        SizedBox(
          width: SizeConfig.screenWidth! * 0.8,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: EdgeInsets.symmetric(
                  vertical: getProportionateScreenHeight(16)),
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/menupage');
            },
            child: Text(
              "Enter Home",
              style: TextStyle(
                fontSize: getProportionateScreenWidth(18),
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        SizedBox(height: SizeConfig.screenHeight! * 0.03),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            "Back to Login Page",
            style: TextStyle(
              fontSize: getProportionateScreenWidth(14),
              color: primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
