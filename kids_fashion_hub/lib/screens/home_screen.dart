import 'package:flutter/material.dart';
import 'package:kids_fashion_hub/dummy_data.dart';
import 'package:kids_fashion_hub/widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KIDS FASHION Hub'),
        backgroundColor: Colors.pink[100],
      ),
      body: Column(
        children: [
          // Placeholder for the banner carousel
          Container(
            height: 200,
            color: Colors.grey[300],
            child: const Center(
              child: Text('Banner Carousel'),
            ),
          ),
          // Placeholder for the product grid
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: dummyProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(product: dummyProducts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
