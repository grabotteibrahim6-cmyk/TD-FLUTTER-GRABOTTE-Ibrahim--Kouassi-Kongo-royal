import 'package:flutter/material.dart';
import 'screens/product_list_screen.dart';

void main() => runApp(const BoutiqueApp());

class BoutiqueApp extends StatelessWidget {
  const BoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const ProductListScreen(),
    );
  }
}