import 'package:flutter/material.dart';

/// Widget AppBar personnalisée avec icône panier
class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const AppBarWidget(this.title, {super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      actions: [
        IconButton(
          icon: const Icon(Icons.shopping_cart),
          onPressed: () {
            // Utilisation de la navigation nommée
            Navigator.pushNamed(context, '/panier');
          },
        ),
      ],
    );
  }
}

