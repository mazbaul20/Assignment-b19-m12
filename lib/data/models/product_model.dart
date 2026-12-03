import 'package:flutter/material.dart';

class ProductModel {
  final String id;
  final String name;
  final double price;
  final String category;
  final IconData icon;
  final Color color;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.icon,
    required this.color,
  });
}
