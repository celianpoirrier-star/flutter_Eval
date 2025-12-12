import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../ui/share/appbar_widget.dart';
import '../ui/share/bottom_navigation_bar_widget.dart';
import '../models/cart.dart';
import 'package:intl/intl.dart';

/// Page de commande - Validation de la commande avec options de livraison et paiement
class CommandePage extends StatefulWidget {
  const CommandePage({super.key});

  @override
  State<CommandePage> createState() => _CommandePageState();
}

class _CommandePageState extends State<CommandePage> {
  String? _modeLivraison = 'Sur place';
  String? _moyenPaiement = 'Carte de crédit';
  final NumberFormat _format = NumberFormat("###.00 €");

  double _calculerTotalHT() {
    final cart = context.watch<Cart>();
    return cart.totalHT;
  }

  double _calculerTVA() {
    return _calculerTotalHT() * 0.20; // TVA à 20%
  }

  double _calculerTotalTTC() {
    return _calculerTotalHT() + _calculerTVA();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<Cart>();
    
    if (cart.isEmpty) {
    return Scaffold(
      appBar: AppBarWidget('Commande'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
                Icons.shopping_cart_outlined,
              size: 100,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 24),
            Text(
                'Votre panier est vide',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 12),
            Text(
                'Ajoutez des articles pour passer commande',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[500],
              ),
            ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBarWidget(1),
      );
    }

    return Scaffold(
      appBar: AppBarWidget('Commande'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Section Livraison
          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Livraison',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
                RadioListTile<String>(
                  title: const Text('Sur place'),
                  value: 'Sur place',
                  groupValue: _modeLivraison,
                  onChanged: (value) {
                    setState(() {
                      _modeLivraison = value;
                    });
                  },
                  activeColor: Colors.red.shade700,
                ),
                RadioListTile<String>(
                  title: const Text('A emporter'),
                  value: 'A emporter',
                  groupValue: _modeLivraison,
                  onChanged: (value) {
                    setState(() {
                      _modeLivraison = value;
                    });
                  },
                  activeColor: Colors.red.shade700,
                ),
                RadioListTile<String>(
                  title: const Text('A domicile'),
                  value: 'A domicile',
                  groupValue: _modeLivraison,
                  onChanged: (value) {
                    setState(() {
                      _modeLivraison = value;
                    });
                  },
                  activeColor: Colors.red.shade700,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Section Moyen de paiement
          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Moyen de paiement',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
                RadioListTile<String>(
                  title: const Text('Carte de crédit'),
                  value: 'Carte de crédit',
                  groupValue: _moyenPaiement,
                  onChanged: (value) {
                    setState(() {
                      _moyenPaiement = value;
                    });
                  },
                  activeColor: Colors.red.shade700,
                ),
                RadioListTile<String>(
                  title: const Text('PayPal'),
                  value: 'PayPal',
                  groupValue: _moyenPaiement,
                  onChanged: (value) {
                    setState(() {
                      _moyenPaiement = value;
                    });
                  },
                  activeColor: Colors.red.shade700,
                ),
                RadioListTile<String>(
                  title: const Text('Sur place'),
                  value: 'Sur place',
                  groupValue: _moyenPaiement,
                  onChanged: (value) {
                    setState(() {
                      _moyenPaiement = value;
                    });
                  },
                  activeColor: Colors.red.shade700,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Récapitulatif
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Récapitulatif',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('TOTAL HT'),
                      Text(
                        _format.format(_calculerTotalHT()),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('TVA'),
                      Text(
                        _format.format(_calculerTVA()),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const Divider(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'TOTAL TTC',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      Text(
                        _format.format(_calculerTotalTTC()),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.red.shade700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Bouton Commander
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Commande validée avec succès !'),
                    backgroundColor: Colors.green.shade600,
                    duration: const Duration(seconds: 3),
                  ),
                );
                // Vider le panier après commande
                cart.clear();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade700,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'COMMANDER',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 16),
        ],
      ),
      bottomNavigationBar: BottomNavigationBarWidget(1),
    );
  }
}

