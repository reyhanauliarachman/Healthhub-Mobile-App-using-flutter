import 'package:flutter/material.dart';
import 'package:my_project/theme/colors.dart';
import '../materialnotused/home_body.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: onecolor,
      body: HomeBody(),
    );
  }
}
