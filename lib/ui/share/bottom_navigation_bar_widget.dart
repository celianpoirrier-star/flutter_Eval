import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/cart.dart';
import 'badge_widget.dart';

/// Widget BottomNavigationBar avec badge pour le panier
class BottomNavigationBarWidget extends StatelessWidget {
  final int indexSelected;

  const BottomNavigationBarWidget(this.indexSelected, {super.key});

  @override
  Widget build(BuildContext context) {
    // Utiliser context.watch pour être notifié des changements
    var cart = context.watch<Cart>();
    int totalItems = cart.totalQuantity();

    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: indexSelected,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Accueil',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.add_shopping_cart_outlined),
          label: 'Commande',
        ),
        BottomNavigationBarItem(
          icon: totalItems == 0
              ? const Icon(Icons.shopping_cart_outlined)
              : BadgeWidget(
                  value: totalItems,
                  top: 8,
                  right: 6,
                  child: const Icon(Icons.shopping_cart),
                ),
          label: 'Panier',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profil',
        ),
      ],
      onTap: (index) {
        // Ne pas naviguer si on est déjà sur la page sélectionnée
        if (index == indexSelected) return;
        
        switch (index) {
          case 0:
            // Accueil - retourner à la page d'accueil (pop toutes les routes jusqu'à la première)
            Navigator.of(context).popUntil((route) => route.isFirst);
            break;
          case 1:
            Navigator.pushNamed(context, '/commande');
            break;
          case 2:
            Navigator.pushNamed(context, '/panier');
            break;
          case 3:
            Navigator.pushNamed(context, '/profil');
            break;
        }
      },
    );
  }
}

