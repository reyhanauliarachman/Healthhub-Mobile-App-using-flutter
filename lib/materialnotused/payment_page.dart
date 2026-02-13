// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';

// class PaymentPage extends StatelessWidget {
//   final String snapToken;

//   const PaymentPage({required this.snapToken, Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Payment'),
//       ),
//       body: WebView(
//         initialUrl: 'https://app.sandbox.midtrans.com/snap/v2/vtweb/$snapToken',
//         javascriptMode: JavascriptMode.unrestricted,
//       ),
//     );
//   }
