import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/pizza.dart';
import '../../models/cart.dart';

/// Bouton "Commander" factorisé avec un style homogène
class BuyButtonWidget extends StatelessWidget {
  final Pizza pizza;
  final String label;

  const BuyButtonWidget({
    super.key,
    required this.pizza,
    this.label = 'Commander',
  });

  @override
  Widget build(BuildContext context) {
    // Obtention de l'objet cart depuis le provider
    // Nous n'écoutons pas les notifications émises
    var cart = Provider.of<Cart>(context, listen: false);
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ElevatedButton.icon(
          onPressed: () {
            print('Commander une pizza');
            cart.addProduct(pizza);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${pizza.title} ajouté au panier !'),
                duration: const Duration(seconds: 2),
                backgroundColor: Colors.green,
              ),
            );
          },
          icon: const Icon(Icons.shopping_cart),
          label: Text(label),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.shade600,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
          ),
        ),
      ],
    );
  }
}


