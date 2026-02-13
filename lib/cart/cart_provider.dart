import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_project/cart/cart_item.dart';
import 'package:my_project/product/product.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _cartItems = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  List<CartItem> get cartItems => _cartItems;

  double get totalPrice {
    return _cartItems.fold(
        0, (sum, item) => sum + item.product.price * item.quantity);
  }

  String? get userId => _auth.currentUser?.uid;

  Future<void> fetchCartItems() async {
    if (userId == null) return;

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('cart')
          .get();

      _cartItems.clear();
      for (var doc in snapshot.docs) {
        final data = doc.data();
        final product = Product(
          id: data['id'],
          name: data['name'],
          description: data['description'],
          price: data['price'],
          stock: data['stock'],
          imageUrl: data['imageUrl'],
          deskripsiObat: data['deskripsiObat'] ?? '',
          petunjuk: data['petunjuk'] ?? '',
        );
        final quantity = data['quantity'] as int;
        _cartItems.add(CartItem(product: product, quantity: quantity));
      }
      notifyListeners();
    } catch (e) {
      print('Error fetching cart items: $e');
    }
  }

  Future<void> addItem(Product product, int quantity) async {
    if (userId == null) return;

    try {
      final existingItemIndex =
          _cartItems.indexWhere((item) => item.product.id == product.id);

      if (existingItemIndex >= 0) {
        _cartItems[existingItemIndex].quantity += quantity;
        await _firestore
            .collection('users')
            .doc(userId)
            .collection('cart')
            .doc(product.id.toString())
            .update({
          'quantity': _cartItems[existingItemIndex].quantity,
        });
      } else {
        _cartItems.add(CartItem(product: product, quantity: quantity));
        await _firestore
            .collection('users')
            .doc(userId)
            .collection('cart')
            .doc(product.id.toString())
            .set({
          'id': product.id,
          'name': product.name,
          'description': product.description,
          'price': product.price,
          'stock': product.stock,
          'imageUrl': product.imageUrl,
          'deskripsiObat': product.deskripsiObat,
          'petunjuk': product.petunjuk,
          'quantity': quantity,
        });
      }
      notifyListeners();
    } catch (e) {
      print('Error adding item to cart: $e');
    }
  }

  Future<void> removeItem(Product product) async {
    if (userId == null) return;

    try {
      _cartItems.removeWhere((item) => item.product.id == product.id);
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('cart')
          .doc(product.id.toString())
          .delete();

      notifyListeners();
    } catch (e) {
      print('Error removing item from cart: $e');
    }
  }

  Future<void> clearCart() async {
    if (userId == null) return;

    try {
      _cartItems.clear();
      final cartCollection =
          _firestore.collection('users').doc(userId).collection('cart');
      final batch = _firestore.batch();

      final snapshot = await cartCollection.get();
      for (var doc in snapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
      notifyListeners();
    } catch (e) {
      print('Error clearing cart: $e');
    }
  }

  int get cartItemCount => _cartItems.length;
}
