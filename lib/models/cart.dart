import 'package:flutter/foundation.dart';
import 'pizza.dart';

/// Classe représentant un article du panier
class CartItem {
  final Pizza pizza;
  int quantity;

  CartItem(this.pizza, [this.quantity = 1]);

  /// Prix total de cet article (pizza * quantité)
  double get subtotal => pizza.total * quantity;
}

/// Classe représentant le panier d'achat
/// Étend ChangeNotifier pour notifier les changements aux widgets
class Cart extends ChangeNotifier {
  List<CartItem> _items = [];

  /// Nombre total d'articles dans le panier
  int totalItems() {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  /// Obtenir un article du panier par index
  CartItem getCartItem(int index) {
    return _items[index];
  }

  /// Nombre d'articles différents dans le panier
  int get itemCount => _items.length;

  /// Ajouter un produit au panier
  void addProduct(Pizza pizza) {
    // Recherche du produit
    int index = findCartItemIndex(pizza.id);
    if (index == -1) {
      // Ajout
      _items.add(CartItem(pizza, 1));
    } else {
      // Incrémente la quantité
      CartItem item = _items[index];
      item.quantity++;
    }
    // Emission d'une notification de changement
    notifyListeners();
  }

  /// Retirer un produit du panier (décrémente la quantité ou supprime)
  void removeProduct(Pizza pizza) {
    // Recherche du produit
    int index = findCartItemIndex(pizza.id);
    if (index != -1) {
      CartItem item = _items[index];
      // Décrémente la quantité
      if (--item.quantity == 0) {
        // Suppression
        _items.removeAt(index);
      }
    }
    // Emission d'une notification de changement
    notifyListeners();
  }

  /// Trouver l'index d'un article dans le panier par son ID
  int findCartItemIndex(int id) {
    for (int i = 0; i < _items.length; i++) {
      if (_items[i].pizza.id == id) {
        return i;
      }
    }
    return -1;
  }

  /// Total HT (Hors Taxes)
  double get totalHT {
    return _items.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  /// TVA (20%)
  double get tva {
    return totalHT * 0.20;
  }

  /// Total TTC (Toutes Taxes Comprises)
  double get totalTTC {
    return totalHT + tva;
  }

  /// Vérifier si le panier est vide
  bool get isEmpty => _items.isEmpty;

  /// Vider le panier
  void clear() {
    _items.clear();
    notifyListeners();
  }

  /// Nombre total d'articles (pour le badge)
  int totalQuantity() {
    return totalItems();
  }

  /// Prix total (pour l'affichage)
  double totalPrice() {
    return totalTTC;
  }
}

