import 'package:flutter/material.dart';
import 'medicine_tile.dart';
import 'package:my_project/product/product.dart';

class ProductListWidget extends StatelessWidget {
  final List<Product> products;
  final bool isLoading;
  final Function(Product) onProductTap;

  const ProductListWidget({
    Key? key,
    required this.products,
    required this.isLoading,
    required this.onProductTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180, // Height for the list container
      child: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              itemBuilder: (context, index) => MedicineTile(
                product: products[index],
                onTap: () => onProductTap(products[index]),
              ),
            ),
    );
  }
}
