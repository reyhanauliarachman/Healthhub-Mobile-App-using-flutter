import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_project/button/button3.dart';
import 'package:my_project/sign_in_screen/components/custom_surfix_icon.dart';
import 'package:my_project/sign_in_screen/components/form_error.dart';
import 'package:my_project/theme/colors.dart';
import 'package:my_project/theme/size_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  late String email;
  late String password;
  String conform_password = ''; // Initialize with an empty string
  final List<String> errors = [];

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          buildEmailFormField(),
          SizedBox(
            height: getProportionateScreenHeight(30),
          ),
          buildPasswordFormField(),
          SizedBox(
            height: getProportionateScreenHeight(30),
          ),
          buildConfPasswordField(),
          FormError(errors: errors),
          SizedBox(
            height: getProportionateScreenHeight(30),
          ),
          MyButton3(
            text: "Sign Up",
            onTap: () async {
              if (_formKey.currentState!.validate()) {
                _formKey.currentState!.save();
                try {
                  UserCredential userCredential = await FirebaseAuth.instance
                      .createUserWithEmailAndPassword(
                    email: email,
                    password: password,
                  );

                  final userId = userCredential.user!.uid;

                  // Save the profile to Firestore
                  await FirebaseFirestore.instance
                      .collection('profiles')
                      .doc(userId)
                      .set({
                    'name': '',
                    'phone': '',
                    'address': '',
                    'email': email,
                  });

                  // Save userId to SharedPreferences
                  SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  await prefs.setString('userId', userId);

                  // Navigate to success screen or another page
                  Navigator.pushNamed(context, '/loginsuccessscreen');
                } on FirebaseAuthException catch (e) {
                  if (e.code == 'email-already-in-use') {
                    setState(() {
                      errors.add("Email already in use");
                    });
                  } else if (e.code == 'weak-password') {
                    setState(() {
                      errors.add("Password is too weak");
                    });
                  }
                }
              }
            },
          ),
        ],
      ),
    );
  }

  TextFormField buildConfPasswordField() {
    return TextFormField(
      obscureText: true,
      onSaved: (newValue) => conform_password = newValue!,
      onChanged: (value) {
        setState(() {
          conform_password = value;
        });
        if (value == password) {
          setState(() {
            errors.remove("Passwords don't match");
          });
        }
      },
      decoration: InputDecoration(
        labelText: "Confirm Password",
        hintText: "Re-enter password",
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: CustomSurffixIcon(svgIcon: "assets/icons/lock2.svg"),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Confirm Password cannot be empty";
        } else if (value != password) {
          setState(() {
            errors.add("Passwords don't match");
          });
          return "Passwords don't match";
        }
        return null;
      },
    );
  }

  TextFormField buildPasswordFormField() {
    return TextFormField(
      obscureText: true,
      onSaved: (newValue) => password = newValue!,
      onChanged: (value) {
        setState(() {
          password = value;
        });
        if (value.isNotEmpty) {
          setState(() {
            errors.remove("Password cannot be empty");
          });
        } else if (value.length >= 8) {
          setState(() {
            errors.remove("Password is too short");
          });
        }
      },
      decoration: InputDecoration(
        labelText: "Password",
        hintText: "Enter your password",
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: CustomSurffixIcon(svgIcon: "assets/icons/lock2.svg"),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          setState(() {
            errors.add("Password cannot be empty");
          });
          return "Password cannot be empty";
        } else if (value.length < 8) {
          setState(() {
            errors.add("Password is too short");
          });
          return "Password is too short";
        }
        return null;
      },
    );
  }

  TextFormField buildEmailFormField() {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      onSaved: (newValue) => email = newValue!,
      onChanged: (value) {
        setState(() {
          email = value;
        });
        if (value.isNotEmpty) {
          setState(() {
            errors.remove("Email cannot be empty");
          });
        } else if (emailValidatorRegExp.hasMatch(value)) {
          setState(() {
            errors.remove("Invalid email");
          });
        }
      },
      decoration: InputDecoration(
        labelText: "Email",
        hintText: "Enter your email",
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: CustomSurffixIcon(svgIcon: "assets/icons/mail.svg"),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          setState(() {
            errors.add("Email cannot be empty");
          });
          return "Email cannot be empty";
        } else if (!emailValidatorRegExp.hasMatch(value)) {
          setState(() {
            errors.add("Invalid email");
          });
          return "Invalid email";
        }
        return null;
      },
    );
  }
}
