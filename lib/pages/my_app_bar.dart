import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_project/pages/live_chat.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Color primaryColor = Colors.blue;
  final Color secondaryColor = const Color.fromARGB(255, 244, 244, 239);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      foregroundColor: secondaryColor,
      elevation: 0,
      backgroundColor: secondaryColor,
      centerTitle: false,
      iconTheme: IconThemeData(
        color: primaryColor,
      ),
      leading: SizedBox.shrink(),
      flexibleSpace: Align(
        alignment: Alignment.bottomLeft,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 27),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Health Hub",
                style: GoogleFonts.outfit(
                  color: primaryColor,
                  fontSize: 30,
                ),
              ),
              IconButton(
                icon: Image.asset(
                  'assets/images/live-chat.png',
                  width: 30, // Ukuran ikon
                  height: 30,
                  color: primaryColor, // Warna ikon
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LiveChat()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
