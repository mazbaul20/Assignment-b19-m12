import 'package:flutter/material.dart';
import 'models/product_model.dart';

class LocalProductData {
  static const List<String> categories = [
    'All',
    'Electronics',
    'Fashion',
    'Home',
  ];

  static const List<ProductModel> products = [
    ProductModel(
      id: 'p1',
      name: 'Wireless Headphones',
      price: 1200,
      category: 'Electronics',
      icon: Icons.headphones,
      color: Colors.blue,
    ),
    ProductModel(
      id: 'p2',
      name: 'Smart Watch',
      price: 2500,
      category: 'Electronics',
      icon: Icons.watch,
      color: Colors.teal,
    ),
    ProductModel(
      id: 'p3',
      name: 'Running Shoes',
      price: 1800,
      category: 'Fashion',
      icon: Icons.directions_run,
      color: Colors.orange,
    ),
    ProductModel(
      id: 'p4',
      name: 'Leather Backpack',
      price: 1500,
      category: 'Fashion',
      icon: Icons.backpack,
      color: Colors.brown,
    ),
    ProductModel(
      id: 'p5',
      name: 'Coffee Maker',
      price: 3200,
      category: 'Home',
      icon: Icons.coffee_maker,
      color: Colors.deepPurple,
    ),
    ProductModel(
      id: 'p6',
      name: 'Desk Lamp',
      price: 850,
      category: 'Home',
      icon: Icons.lightbulb,
      color: Colors.amber,
    ),
  ];
}
