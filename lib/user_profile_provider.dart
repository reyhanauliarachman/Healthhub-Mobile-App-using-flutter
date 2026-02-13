import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UserProfileProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Method to update user profile
  Future<void> updateProfile(String userId, String name, String phone,
      String address, String email) async {
    try {
      await _firestore.collection('profiles').doc(userId).set({
        'name': name,
        'phone': phone,
        'address': address,
        'email': email,
      }, SetOptions(merge: true)); // Merge data if the document exists
      print('Profile updated successfully.');
    } catch (e) {
      print('Failed to update profile: $e');
    }
  }
}
