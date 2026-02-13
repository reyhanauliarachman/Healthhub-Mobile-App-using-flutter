import 'package:flutter/material.dart';
import 'package:my_project/theme/size_config.dart';
import 'package:my_project/theme/colors.dart';

class NoAccountText extends StatelessWidget {
  const NoAccountText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "You don't have an account? ",
          style: TextStyle(fontSize: getProportionateScreenWidth(16)),
        ),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/signupscreen'),
          child: Text(
            "Sign Up? ",
            style: TextStyle(
              fontSize: getProportionateScreenWidth(16),
              color: primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
