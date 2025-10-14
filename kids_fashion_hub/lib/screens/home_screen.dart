import 'package:flutter/material.dart';
import 'package:kids_fashion_hub/dummy_data.dart';
import 'package:kids_fashion_hub/screens/admin_dashboard_screen.dart';
import 'package:kids_fashion_hub/screens/login_screen.dart';
import 'package:kids_fashion_hub/widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tapCount = 0;

  void _handleTitleTap() {
    setState(() {
      _tapCount++;
    });

    if (_tapCount >= 5) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
      );
      setState(() {
        _tapCount = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          onTap: _handleTitleTap,
          child: const Text('KIDS FASHION Hub'),
        ),
        backgroundColor: Colors.pink[100],
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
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
