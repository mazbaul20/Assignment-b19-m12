import 'package:assignment_b19_m12/data/models/product_model.dart';
import 'package:flutter/material.dart';

import '../../data/local_product_data.dart';

class CartProvider extends ChangeNotifier {
  final List<ProductModel> _products = LocalProductData.products;

  List<ProductModel> get products => _products;

  //Category
  final List<String> _categories = LocalProductData.categories;
  List<String> get categories => _categories;
}
