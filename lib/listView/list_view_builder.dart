import 'package:flutter/material.dart';
import 'custom_card_product.dart';
import 'product.dart';

void main() {
  runApp(const ListViewBuilder());
}

class ListViewBuilder extends StatelessWidget {
  const ListViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProductListScreen(),
    );
  }
}

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final List<Product> products = Product.generateProducts();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo de Produtos"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ), // AppBar
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length, // número de itens
        itemBuilder: (context, index) {
          final product = products[index];
          return CustomCardProduct(product: product);
          // return CustomCardProduct(product: products[index];
        },
      ), // ListView.builder
    ); // Scaffold
  }
}
