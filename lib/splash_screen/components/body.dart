import 'package:flutter/material.dart';
// import 'package:my_project/button/button3.dart';
import 'package:my_project/theme/size_config.dart';
import 'package:my_project/theme/colors.dart';
import 'splash_content.dart';

class Body extends StatefulWidget {
  const Body({super.key});

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  int currentPage = 0;
  List<Map<String, String>> splashData = [
    {
      "text1": "Welcome to Health Hub",
      "image1":
          'https://lottie.host/47e519ac-0391-488c-ae65-018d8cf9c4ef/Ef25yivyCb.json'
    },
    {
      "text1": "Come on, cure your illness by taking\nthe appropriate medicine",
      "image1":
          'https://lottie.host/f01d15d8-ea22-4f64-9397-7e1930bd50db/bHwbIeEV4x.json'
    },
    {
      "text1": "Healthy body, smooth activities",
      "image1":
          'https://lottie.host/5a6ba0b7-77bc-4275-97d3-8f80ff7aa6f1/lOp1W4Ulo1.json'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: <Widget>[
            Expanded(
              flex: 3,
              child: PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    currentPage = value;
                  });
                },
                itemCount: splashData.length,
                itemBuilder: (context, index) => SplashContent(
                  image1: splashData[index]["image1"] ?? '',
                  text1: splashData[index]["text1"] ?? '',
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: getProportionateScreenWidth(20),
                ),
                child: Column(
                  children: <Widget>[
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        splashData.length,
                        (index) => buildDot(index: index),
                      ),
                    ),
                    const Spacer(flex: 3),
                    SizedBox(
                      width: double.infinity,
                      height: getProportionateScreenHeight(56),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              primaryColor, // Use the primary color as the base
                          foregroundColor: Colors
                              .white, // Text color when the button is pressed
                          shadowColor: Colors.black
                              .withOpacity(0.2), // Subtle shadow effect
                          elevation:
                              5, // Add some elevation to give the button a floating effect
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                30), // More rounded corners for a modern look
                          ),
                        ).copyWith(
                          backgroundColor:
                              MaterialStateProperty.resolveWith<Color>(
                                  (Set<MaterialState> states) {
                            if (states.contains(MaterialState.pressed)) {
                              return primaryColor.withOpacity(
                                  0.8); // Slightly darker color when pressed
                            }
                            return primaryColor; // Default color
                          }),
                        ),
                        onPressed: () {
                          Navigator.pushNamed(context, '/signinscreen');
                        },
                        child: Text(
                          "Started",
                          style: TextStyle(
                            fontSize: getProportionateScreenWidth(18),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  AnimatedContainer buildDot({int index = 0}) {
    return AnimatedContainer(
      duration: kAnimationDuration,
      margin: const EdgeInsets.only(right: 8),
      height: 8,
      width: currentPage == index ? 24 : 8,
      decoration: BoxDecoration(
        color: currentPage == index ? primaryColor : const Color(0xFFD8D8D8),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          if (currentPage == index)
            BoxShadow(
              color: primaryColor.withOpacity(0.4),
              blurRadius: 8,
              spreadRadius: 1,
            ),
        ],
      ),
    );
  }
}
