import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/cart.dart';
import '../ui/share/pizzeria_style.dart';
import '../ui/share/bottom_navigation_bar_widget.dart';

/// Widget Panier - Affiche le panier d'achat
class Panier extends StatelessWidget {
  const Panier({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon panier'),
      ),
      body: Column(
        children: [
          // Liste des articles du panier
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: _CartList(),
            ),
          ),
          // Totaux
          _CartTotal(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBarWidget(2),
    );
  }
}

/// Widget pour afficher la liste des articles du panier
/// Utilise context.watch pour être notifié des changements
class _CartList extends StatelessWidget {
  final format = NumberFormat("###.00 €");

  @override
  Widget build(BuildContext context) {
    var cart = context.watch<Cart>();

    if (cart.isEmpty) {
      return const Center(
        child: Text('Votre panier est vide'),
      );
    }

    return ListView.builder(
      itemCount: cart.itemCount,
      itemBuilder: (context, index) {
        return _buildItem(cart.getCartItem(index), cart);
      },
    );
  }

  /// Construit un item du panier
  Widget _buildItem(CartItem cartItem, Cart cart) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            // Image de la pizza (depuis le web service)
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                cartItem.pizza.image,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[300],
                    child: const Icon(Icons.local_pizza),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            // Informations de la pizza
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cartItem.pizza.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${cartItem.pizza.total.toStringAsFixed(2)}€',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Sous-total: ${cartItem.subtotal.toStringAsFixed(2)}€',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
            // Sélecteur de quantité
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    cart.removeProduct(cartItem.pizza);
                  },
                ),
                Text(
                  '${cartItem.quantity}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    cart.addProduct(cartItem.pizza);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget pour afficher le total du panier
/// Utilise Consumer pour être notifié des changements
class _CartTotal extends StatelessWidget {
  final format = NumberFormat("###.00 €");

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      height: 220,
      child: Consumer<Cart>(
        builder: (context, cart, child) {
          final double total = cart.totalPrice();

          if (total == 0) {
            return Center(
              child: Text(
                'Aucun produit',
                style: PizzeriaStyle.priceStyle,
              ),
            );
          } else {
            return Column(
              children: [
                Table(
                  children: [
                    TableRow(
                      children: [
                        const Text('TOTAL HT'),
                        Text(
                          format.format(cart.totalHT),
                          textAlign: TextAlign.end,
                        ),
                      ],
                    ),
                    TableRow(
                      children: [
                        const Text('TVA'),
                        Text(
                          format.format(cart.tva),
                          textAlign: TextAlign.end,
                        ),
                      ],
                    ),
                    TableRow(
                      children: [
                        const Text(
                          'TOTAL TTC',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          format.format(total),
                          textAlign: TextAlign.end,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Bouton Valider
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/commande');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                    ),
                    child: const Text(
                      'VALIDER LE PANIER',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
