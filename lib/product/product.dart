import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<Product>> fetchProducts({int minId = 0, int maxId = 100}) async {
  final response = await http.get(Uri.parse(
      'http://192.168.18.75:8000/api/products?min_id=$minId&max_id=$maxId'));

  if (response.statusCode == 200) {
    final Map<String, dynamic> jsonResponse = json.decode(response.body);

    final List<dynamic> productsJson = jsonResponse['data'] as List<dynamic>;

    return productsJson
        .map((json) => Product.fromJson(json as Map<String, dynamic>))
        .toList();
  } else {
    throw Exception('Failed to load products');
  }
}

class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final int stock;
  final String imageUrl;
  final String deskripsiObat;
  final String petunjuk;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.imageUrl,
    required this.deskripsiObat,
    required this.petunjuk,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json.containsKey('price')
          ? double.parse(json['price'].toString())
          : 0.0,
      stock: json['stock'],
      imageUrl: json['image_url'],
      deskripsiObat: json['deskripsi_obat'],
      petunjuk: json['petunjuk'],
    );
  }
}
