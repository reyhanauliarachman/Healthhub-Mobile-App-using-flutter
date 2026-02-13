// import 'package:flutter/material.dart';
// import 'package:my_project/medicine/shop.dart';
// import 'package:my_project/search/components/shop_demam.dart';
// import 'package:my_project/search_sec/components/shop_batuk.dart';
// import 'package:provider/provider.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'payment_page.dart';

// class CheckoutPage extends StatelessWidget {
//   void initiatePayment(BuildContext context) async {
//     final shop = context.read<Shop>();
//     final shopdemam = context.read<ShopDemam>();
//     final shopbatuk = context.read<ShopBatuk>();

//     final totalMedicinePrice = shop.cart.fold<double>(
//       0.0,
//       (sum, medicine) =>
//           sum +
//           (double.tryParse(
//                   medicine.price.replaceAll('Rp', '').replaceAll(',', '')) ??
//               0.0),
//     );
//     final totalObatDemamPrice = shopdemam.cart.fold<double>(
//       0.0,
//       (sum, obatDemam) =>
//           sum +
//           (double.tryParse(
//                   obatDemam.hdemam.replaceAll('Rp', '').replaceAll(',', '')) ??
//               0.0),
//     );
//     final totalObatBatukPrice = shopbatuk.cart.fold<double>(
//       0.0,
//       (sum, obatBatuk) =>
//           sum +
//           (double.tryParse(
//                   obatBatuk.hbatuk.replaceAll('Rp', '').replaceAll(',', '')) ??
//               0.0),
//     );
//     final totalPrice =
//         totalMedicinePrice + totalObatDemamPrice + totalObatBatukPrice;

//     final url = Uri.parse('http://10.0.2.2:8000/api/midtrans/transaction');

//     try {
//       final response = await http.post(
//         url,
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode({
//           'amount': totalPrice,
//           'first_name': 'John', // Ganti dengan data yang sesuai
//           'last_name': 'Doe', // Ganti dengan data yang sesuai
//           'email': 'john.doe@example.com', // Ganti dengan data yang sesuai
//           'phone': '1234567890', // Ganti dengan data yang sesuai
//         }),
//       );

//       print('Response status: ${response.statusCode}');
//       print('Response body: ${response.body}');

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         final snapToken = data['token'];
//         print('Snap Token: $snapToken');

//         // Navigate to PaymentPage
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => PaymentPage(snapToken: snapToken),
//           ),
//         );
//       } else {
//         throw Exception('Failed to create transaction.');
//       }
//     } catch (e) {
//       print('Error: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Checkout'),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () => initiatePayment(context),
//           child: Text('Pay Now'),
//         ),
//       ),
//     );
//   }
// }
