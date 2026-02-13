import 'package:flutter/material.dart';

var primaryColor = const Color.fromARGB(255, 43, 134, 214);
var secondaryColor = const Color.fromARGB(255, 244, 244, 239);
var thirdColor = Color.fromARGB(255, 93, 159, 213);
var fourColor = const Color(0xFF17203A);
var fiveColor = const Color.fromARGB(255, 19, 125, 119);
var sixColor = const Color.fromARGB(255, 73, 74, 81);
var accentColor = Colors.orange;

// color for searchingpage

var onecolor = const Color(0xFFfdb4be);
var twocolor = const Color(0xfffafafa);
var threecolor = Colors.grey;

// ==== intropage ====
const kPrimaryColor = Color(0xFFFF7643);
const sPrimaryColor = Color.fromARGB(255, 156, 178, 198);
const kPrimaryLightColor = Color(0xFFFFECDF);
const kPrimaryGradientColor = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFFFA53E), Color(0xFFFF7643)],
);

const kSecondaryColor = Color(0xFF979797);
const kTextColor = Color(0xFF757575);

const kAnimationDuration = Duration(milliseconds: 200);

// Form Error
final RegExp emailValidatorRegExp =
    RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
const String kEmailNullError = "Please Enter your email";
const String kInvalidEmailError = "Please Enter Valid Email";
const String kPassNullError = "Please Enter your password";
const String kShortPassError = "Password is too short";
const String kMatchPassError = "Passwords don't match";
