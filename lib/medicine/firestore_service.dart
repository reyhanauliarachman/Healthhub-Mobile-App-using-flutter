import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_project/medicine/medicine.dart';
// Adjust the path as needed

class FirestoreService {
  final CollectionReference _productsCollection =
      FirebaseFirestore.instance.collection('products');

  Future<void> addMedicine(Medicine medicine) async {
    try {
      await _productsCollection
          .doc('dFQA1U0LO3BNNJIm0pPB')
          .set(medicine.toMap());
    } catch (e) {
      // Handle error
      print(e);
    }
  }

  Future<void> testFirestoreConnection() async {
    try {
      final doc = await _productsCollection.doc('dFQA1U0LO3BNNJIm0pPB').get();
      if (doc.exists) {
        print('Successfully connected to Firestore.');
      } else {
        print('Document does not exist.');
      }
    } catch (e) {
      print('Error connecting to Firestore: $e');
    }
  }

  

  // Add other Firestore operations as needed
}
