// import 'package:flutter/material.dart';

// class UserInfoForm extends StatefulWidget {
//   final Function(String name, String address, String phone) onSubmit;

//   UserInfoForm({required this.onSubmit});

//   @override
//   _UserInfoFormState createState() => _UserInfoFormState();
// }

// class _UserInfoFormState extends State<UserInfoForm> {
//   final _nameController = TextEditingController();
//   final _addressController = TextEditingController();
//   final _phoneController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         TextField(
//           controller: _nameController,
//           decoration: InputDecoration(labelText: 'Name'),
//         ),
//         TextField(
//           controller: _addressController,
//           decoration: InputDecoration(labelText: 'Address'),
//         ),
//         TextField(
//           controller: _phoneController,
//           decoration: InputDecoration(labelText: 'Phone'),
//           keyboardType: TextInputType.phone,
//         ),
//         SizedBox(height: 20),
//         ElevatedButton(
//           onPressed: () {
//             final name = _nameController.text;
//             final address = _addressController.text;
//             final phone = _phoneController.text;
//             widget.onSubmit(name, address, phone);
//           },
//           child: Text('Submit'),
//         ),
//       ],
//     );
//   }
// }
