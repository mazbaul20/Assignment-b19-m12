import 'package:flutter/material.dart';
import '../cart/cart_screen.dart';
import 'widget/product_card.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {
        'name': 'Wireless Headphones',
        'price': '1200',
        'icon': Icons.headphones,
        'color': Colors.blue,
      },
      {
        'name': 'Smart Watch',
        'price': '2500',
        'icon': Icons.watch,
        'color': Colors.teal,
      },
      {
        'name': 'Running Shoes',
        'price': '1800',
        'icon': Icons.directions_run,
        'color': Colors.orange,
      },
      {
        'name': 'Leather Backpack',
        'price': '1500',
        'icon': Icons.backpack,
        'color': Colors.brown,
      },
      {
        'name': 'Coffee Maker',
        'price': '3200',
        'icon': Icons.coffee_maker,
        'color': Colors.deepPurple,
      },
      {
        'name': 'Desk Lamp',
        'price': '850',
        'icon': Icons.lightbulb,
        'color': Colors.amber,
      },
    ];

    final List<String> categories = ['All', 'Electronics', 'Fashion', 'Home'];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Shopping Card App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart, size: 28),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartScreen()),
                    );
                  },
                ),
                Positioned(
                  right: 4,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 20,
                      minHeight: 20,
                    ),
                    child: const Text(
                      '2',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          SizedBox(
            height: 45,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(categories[index]),
                    selected: index == 0,
                    onSelected: (_) {},
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.78,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final item = products[index];
                return ProductCard(
                  name: item['name'],
                  price: item['price'],
                  icon: item['icon'],
                  color: item['color'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
