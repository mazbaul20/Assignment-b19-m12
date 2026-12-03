import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/feature/product_list/product_list_screen.dart';
import 'presentation/providers/cart_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Product Cart App using Provider",
      home: ProductListScreen(),
    );
  }
}
