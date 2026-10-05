import 'package:flutter/material.dart';
import 'product.dart';

class CustomCardProduct extends StatelessWidget {
  final Product product;

  const CustomCardProduct({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      //width: 160, // largura fixa
        child: Card(
          elevation: 3,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: Icon(product.icon, color: Colors.blue, size: 32),
            title: Text(product.name),
            subtitle: Text("Preço: R\$ ${product.price}"),
            trailing: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${product.name} adicionado ao carrinho!"),
                  ), // SnackBar
                );
              },
              child: const Text("Comprar"),
            ), // ElevatedButton
          ), // ListTile
        ) // Card
    ); // SizeBox
  }
}