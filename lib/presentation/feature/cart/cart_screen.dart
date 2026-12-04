import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import 'widgets/cart_item_tile.dart';
import 'widgets/summary_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final items = cartProvider.cartItems.values.toList();
    bool isCartEmpty = items.isEmpty ? true : false;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          if (!isCartEmpty)
            TextButton.icon(
              onPressed: () {
                context.read<CartProvider>().clearCart();
              },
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
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return CartItemTile(
                        name: item.product.name,
                        price: item.product.price.toStringAsFixed(0),
                        quantity: item.quantity.toString(),
                        total: item.totalPrice.toStringAsFixed(0),
                        icon: item.product.icon,
                        color: item.product.color,
                        onIncrement: () {
                          context.read<CartProvider>().incrementQuantity(
                            item.product.id,
                          );
                        },
                        onDecrement: () {
                          context.read<CartProvider>().decrementQuantity(
                            item.product.id,
                          );
                        },
                        onRemove: (){
                          context.read<CartProvider>().removeItem(item.product.id);
                        }
                      );
                    },
                  ),
                ),

                SummaryCard(
                  totalItems: cartProvider.totalItemsCount.toString(),
                  subtotal: cartProvider.subtotal.toStringAsFixed(2),
                  discount: cartProvider.discount.toStringAsFixed(2),
                  finalTotal: cartProvider.finalTotal.toStringAsFixed(2),
                ),
                SizedBox(height: 30),
              ],
            ),
    );
  }
}
