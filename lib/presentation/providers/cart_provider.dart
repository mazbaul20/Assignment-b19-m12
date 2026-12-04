import 'package:assignment_b19_m12/data/models/product_model.dart';
import 'package:flutter/material.dart';

import '../../data/local_product_data.dart';
import '../../data/models/cart_item_model.dart';

class CartProvider extends ChangeNotifier {
  final List<ProductModel> _products = LocalProductData.products;

  // Bonus work--------------------------------------------
  String _selectedCategory = LocalProductData.categories[0];

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  } //end method

  List<ProductModel> get products {
    return _products.where((product) {
      final matchesCategory =
          _selectedCategory == LocalProductData.categories[0] ||
          product.category == _selectedCategory;
      final matchesSearch = product.name.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesCategory && matchesSearch;
    }).toList();
  } // end method

  String _searchQuery = '';

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  } // end method
  // End Bonus work-----------------------------------------------

  //Category
  final List<String> _categories = LocalProductData.categories;

  List<String> get categories => _categories;

  final Map<String, CartItemModel> _cartItems = {};

  Map<String, CartItemModel> get cartItems => _cartItems;

  void addToCart(ProductModel product) {
    if (_cartItems.containsKey(product.id)) {
      _cartItems[product.id] = CartItemModel(
        product: product,
        quantity: _cartItems[product.id]!.quantity + 1,
      );
    } else {
      _cartItems[product.id] = CartItemModel(product: product, quantity: 1);
    }
    notifyListeners();
  } //end method

  int get totalItemsCount {
    int count = 0;
    _cartItems.forEach((key, item) {
      count += item.quantity;
    });
    return count;
  } //end method

  double get subtotal {
    double total = 0.0;
    _cartItems.forEach((key, item) {
      total += item.totalPrice;
    });
    return total;
  } //end method

  double get discount {
    if (subtotal > 2000) {
      return subtotal * 0.10;
    }
    return 0.0;
  } //end method

  double get finalTotal {
    return subtotal - discount;
  } //end method

  void incrementQuantity(String productId) {
    if (_cartItems.containsKey(productId)) {
      final current = _cartItems[productId]!;
      _cartItems[productId] = CartItemModel(
        product: current.product,
        quantity: current.quantity + 1,
      );
    }
    notifyListeners();
  } //end method

  void decrementQuantity(String productId) {
    if (!_cartItems.containsKey(productId)) return;

    final current = _cartItems[productId]!;
    if (current.quantity > 1) {
      _cartItems[productId] = CartItemModel(
        product: current.product,
        quantity: current.quantity - 1,
      );
    }
    notifyListeners();
  } //end method

  void removeItem(String productId) {
    _cartItems.remove(productId);
    notifyListeners();
  } //end method

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  } //end method
}
