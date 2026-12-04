import 'package:assignment_b19_m12/data/models/product_model.dart';
import 'package:flutter/material.dart';

import '../../data/local_product_data.dart';
import '../../data/models/cart_item_model.dart';

class CartProvider extends ChangeNotifier {
  final List<ProductModel> _products = LocalProductData.products;

  List<ProductModel> get products => _products;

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
}
