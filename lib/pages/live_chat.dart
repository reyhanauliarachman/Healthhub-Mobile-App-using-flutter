import 'package:flutter/material.dart';
import 'package:flutter_tawk/flutter_tawk.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_project/theme/colors.dart';

class LiveChat extends StatelessWidget {
  const LiveChat({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      // Jika pengguna belum login, tampilkan pesan atau arahkan ke halaman login
      return Scaffold(
        appBar: AppBar(
          title: const Text('Live Chat'),
          backgroundColor: Colors.blue,
        ),
        body: const Center(
          child: Text('Silakan login untuk menggunakan fitur Live Chat'),
        ),
      );
    }

    // Membuat direct chat link dinamis dengan menambahkan user ID atau parameter lain yang unik
    String directChatLink =
        'https://tawk.to/chat/679b3221825083258e0d6b05/1iir3nlgd?user_id=${user.uid}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Chat'),
        backgroundColor: primaryColor,
      ),
      body: Tawk(
        key: UniqueKey(),
        directChatLink: directChatLink, // Menggunakan direct link dinamis
        visitor: TawkVisitor(
          name: user.displayName ?? user.email ?? 'Pengguna',
          email: user.email ?? 'Email tidak tersedia',
        ),
      ),
    );
  }
}
