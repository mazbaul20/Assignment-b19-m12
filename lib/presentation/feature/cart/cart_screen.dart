import 'package:flutter/material.dart';
import 'widgets/cart_item_tile.dart';
import 'widgets/summary_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isCartEmpty = false;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          if (!isCartEmpty)
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.delete_sweep, color: Colors.red),
              label: const Text(
                'Clear Cart',
                style: TextStyle(color: Colors.red),
              ),
            ),
        ],
      ),
      body: isCartEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 90,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Your cart is empty!',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Looks like you haven\'t added anything yet.',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Back to Products'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(12),
                    children: const [
                      CartItemTile(
                        name: 'Wireless Headphones',
                        price: '1200',
                        quantity: '1',
                        total: '1200',
                        icon: Icons.headphones,
                        color: Colors.blue,
                      ),
                      CartItemTile(
                        name: 'Smart Watch',
                        price: '2500',
                        quantity: '1',
                        total: '2500',
                        icon: Icons.watch,
                        color: Colors.teal,
                      ),
                    ],
                  ),
                ),

                SummaryCard(
                  totalItems: '2',
                  subtotal: '3700.00',
                  discount: '370.00',
                  finalTotal: '3330.00',
                ),
                SizedBox(height: 40,)
              ],
            ),
    );
  }
}
