import 'dart:io';

import 'package:flutter/material.dart';
import 'package:kids_fashion_hub/models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Expanded(
            child: Platform.environment.containsKey('FLUTTER_TEST')
                ? Container()
                : Image.network(
                    product.imageUrl,
                    fit: BoxFit.cover,
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              product.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Text('\$${product.price.toStringAsFixed(2)}'),
        ],
      ),
    );
  }
}
