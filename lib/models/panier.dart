import 'package:flutter/foundation.dart';
import 'boisson.dart';

class Panier extends ChangeNotifier {
  static final Panier _instance = Panier._internal();
  factory Panier() => _instance;
  Panier._internal();

  final Map<Menu, int> _items = {};

  void ajouter(Menu menu) {
    if (_items.containsKey(menu)) {
      _items[menu] = _items[menu]! + 1;
    } else {
      _items[menu] = 1;
    }
    notifyListeners();
  }

  void retirer(Menu menu) {
    if (_items.containsKey(menu)) {
      if (_items[menu]! > 1) {
        _items[menu] = _items[menu]! - 1;
      } else {
        _items.remove(menu);
      }
      notifyListeners();
    }
  }

  void supprimer(Menu menu) {
    _items.remove(menu);
    notifyListeners();
  }

  
  void vider() {
    _items.clear();
    notifyListeners();
  }

  int quantite(Menu menu) {
    return _items[menu] ?? 0;
  }

  int get nombreArticles {
    return _items.values.fold(0, (sum, qty) => sum + qty);
  }

  double get total {
    return _items.entries.fold(
      0.0,
      (sum, entry) => sum + (entry.key.prix * entry.value),
    );
  }

  Map<Menu, int> get items => Map.unmodifiable(_items);

  bool get estVide => _items.isEmpty;

  int get nombreTypesArticles => _items.length;
}

