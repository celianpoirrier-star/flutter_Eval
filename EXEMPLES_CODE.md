# 💻 EXEMPLES DE CODE - Pizzeria App

Guide pratique avec des exemples de code pour étendre et personnaliser l'application.

---

## 📝 TABLE DES MATIÈRES

1. [Ajouter un nouveau menu](#1-ajouter-un-nouveau-menu)
2. [Modifier les couleurs](#2-modifier-les-couleurs)
3. [Filtrer les menus par catégorie](#3-filtrer-les-menus-par-catégorie)
4. [Ajouter une barre de recherche](#4-ajouter-une-barre-de-recherche)
5. [Créer une page de détail](#5-créer-une-page-de-détail)
6. [Gérer un panier (simple)](#6-gérer-un-panier-simple)
7. [Ajouter des animations](#7-ajouter-des-animations)
8. [Sauvegarder les favoris](#8-sauvegarder-les-favoris)

---

## 1. Ajouter un nouveau menu

### Fichier : `lib/models/menu_data.dart`

```dart
List<Menu> getMenus() {
  return [
    // ... menus existants ...
    
    // NOUVEAU MENU
    Menu(
      titre: 'Pizza Napolitaine',
      image: 'assets/images/menus/napolitaine.jpg',
      prix: 10.90,
      description: 'Anchois, câpres, olives noires, origan',
      categorie: 'Pizzas',
    ),
  ];
}
```

**💡 N'oubliez pas** d'ajouter l'image correspondante dans `assets/images/menus/` !

---

## 2. Modifier les couleurs

### Fichier : `lib/main.dart`

#### Changer la couleur principale

```dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.blue,  // ← Changez ici
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,     // ← Et ici
          primary: Colors.blue.shade700,
        ),
        // ...
      ),
    );
  }
}
```

#### Changer la couleur de fond

```dart
body: Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Colors.blue.shade50,  // ← Changez ici
        Colors.white,
      ],
    ),
  ),
  // ...
),
```

---

## 3. Filtrer les menus par catégorie

### Fichier : `lib/main.dart`

```dart
class MyHomePage extends StatelessWidget {
  final String title;
  final String? filtre; // null = tout afficher

  const MyHomePage({
    super.key,
    required this.title,
    this.filtre,
  });

  @override
  Widget build(BuildContext context) {
    // Récupération des menus
    final List<Menu> tousLesMenus = getMenus();
    
    // Filtrage par catégorie
    final List<Menu> menus = filtre == null
        ? tousLesMenus
        : tousLesMenus.where((m) => m.categorie == filtre).toList();

    return Scaffold(
      // ... reste du code ...
    );
  }
}
```

### Utilisation

```dart
// Afficher toutes les catégories
home: const MyHomePage(title: '🍕 Pizzeria EPSI'),

// Afficher uniquement les pizzas
home: const MyHomePage(title: '🍕 Nos Pizzas', filtre: 'Pizzas'),

// Afficher uniquement les boissons
home: const MyHomePage(title: '🥤 Nos Boissons', filtre: 'Boissons'),
```

---

## 4. Ajouter une barre de recherche

### Créer un nouveau fichier : `lib/widgets/search_bar_widget.dart`

```dart
import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final Function(String) onSearch;

  const SearchBarWidget({super.key, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Rechercher un produit...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        onChanged: onSearch,
      ),
    );
  }
}
```

### Utiliser dans MyHomePage

```dart
import 'widgets/search_bar_widget.dart';

class MyHomePage extends StatefulWidget {
  // ... convertir en StatefulWidget ...
}

class _MyHomePageState extends State<MyHomePage> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final List<Menu> tousLesMenus = getMenus();
    
    // Filtrage par recherche
    final List<Menu> menus = tousLesMenus.where((menu) {
      return menu.titre.toLowerCase().contains(_searchQuery.toLowerCase()) ||
             menu.description.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(/* ... */),
      body: Column(
        children: [
          SearchBarWidget(onSearch: (query) {
            setState(() {
              _searchQuery = query;
            });
          }),
          Expanded(
            child: ListView.builder(
              itemCount: menus.length,
              itemBuilder: (context, index) {
                return buildRow(
                  context: context,
                  menu: menus[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## 5. Créer une page de détail

### Créer : `lib/pages/menu_detail_page.dart`

```dart
import 'package:flutter/material.dart';
import '../models/menu.dart';

class MenuDetailPage extends StatelessWidget {
  final Menu menu;

  const MenuDetailPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(menu.titre),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image grande
            Image.asset(
              menu.image,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.image, size: 100),
                );
              },
            ),
            
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre
                  Text(
                    menu.titre,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Catégorie
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.shade700,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      menu.categorie,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Prix
                  Text(
                    '${menu.prix.toStringAsFixed(2)}€',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade700,
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    menu.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${menu.titre} ajouté au panier !')),
              );
              Navigator.pop(context);
            },
            icon: const Icon(Icons.shopping_cart),
            label: const Text('Ajouter au panier'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
              textStyle: const TextStyle(fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}
```

### Naviguer vers la page de détail

Dans `buildRow()`, modifier `onTap` :

```dart
InkWell(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MenuDetailPage(menu: menu),
      ),
    );
  },
  // ... reste du code ...
)
```

---

## 6. Gérer un panier (simple)

### Créer : `lib/models/panier.dart`

```dart
import 'menu.dart';

class Panier {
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
  }

  void retirer(Menu menu) {
    if (_items.containsKey(menu)) {
      if (_items[menu]! > 1) {
        _items[menu] = _items[menu]! - 1;
      } else {
        _items.remove(menu);
      }
    }
  }

  void vider() {
    _items.clear();
  }

  int get nombreArticles => _items.values.fold(0, (sum, qty) => sum + qty);

  double get total => _items.entries
      .fold(0.0, (sum, entry) => sum + (entry.key.prix * entry.value));

  Map<Menu, int> get items => Map.unmodifiable(_items);
}
```

### Utilisation

```dart
// Ajouter au panier
IconButton(
  icon: const Icon(Icons.add_shopping_cart),
  onPressed: () {
    Panier().ajouter(menu);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${menu.titre} ajouté ! Total: ${Panier().nombreArticles}'),
      ),
    );
  },
)
```

---

## 7. Ajouter des animations

### Animation de scale au clic

```dart
class _MenuItemState extends State<MenuItemWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: buildRow(
          context: context,
          menu: widget.menu,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

### Hero animation pour les images

Dans `buildRow()` :

```dart
Hero(
  tag: 'menu-${menu.titre}',
  child: Image.asset(
    menu.image,
    width: 100,
    height: 100,
    fit: BoxFit.cover,
  ),
)
```

Dans `MenuDetailPage` :

```dart
Hero(
  tag: 'menu-${menu.titre}',
  child: Image.asset(
    menu.image,
    width: double.infinity,
    height: 300,
    fit: BoxFit.cover,
  ),
)
```

---

## 8. Sauvegarder les favoris

### Ajouter la dépendance dans `pubspec.yaml`

```yaml
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: ^2.2.2
```

### Créer : `lib/services/favoris_service.dart`

```dart
import 'package:shared_preferences/shared_preferences.dart';

class FavorisService {
  static const String _key = 'favoris';

  Future<void> ajouter(String menuTitre) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> favoris = prefs.getStringList(_key) ?? [];
    
    if (!favoris.contains(menuTitre)) {
      favoris.add(menuTitre);
      await prefs.setStringList(_key, favoris);
    }
  }

  Future<void> retirer(String menuTitre) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> favoris = prefs.getStringList(_key) ?? [];
    
    favoris.remove(menuTitre);
    await prefs.setStringList(_key, favoris);
  }

  Future<bool> estFavori(String menuTitre) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> favoris = prefs.getStringList(_key) ?? [];
    return favoris.contains(menuTitre);
  }

  Future<List<String>> obtenirTous() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }
}
```

### Utilisation

```dart
IconButton(
  icon: Icon(
    estFavori ? Icons.favorite : Icons.favorite_border,
    color: estFavori ? Colors.red : null,
  ),
  onPressed: () async {
    final service = FavorisService();
    if (estFavori) {
      await service.retirer(menu.titre);
    } else {
      await service.ajouter(menu.titre);
    }
    setState(() {
      estFavori = !estFavori;
    });
  },
)
```

---

## 🎯 Exercices pratiques

### Exercice 1 : Ajouter une catégorie "Entrées"
1. Ajouter 3 menus dans la catégorie "Entrées" dans `menu_data.dart`
2. Tester l'affichage

### Exercice 2 : Compter les items par catégorie
1. Créer une fonction qui compte le nombre d'items par catégorie
2. Afficher ces statistiques dans l'en-tête

### Exercice 3 : Tri des menus
1. Ajouter un bouton pour trier par prix (croissant/décroissant)
2. Ajouter un bouton pour trier par nom (alphabétique)

### Exercice 4 : Mode sombre
1. Implémenter un ThemeData pour le mode sombre
2. Ajouter un bouton pour basculer entre clair/sombre

### Exercice 5 : Animation de liste
1. Animer l'apparition des éléments de la liste
2. Utiliser AnimatedList ou des animations personnalisées

---

## 📚 Ressources pour aller plus loin

- **State Management** : [Provider](https://pub.dev/packages/provider), [Riverpod](https://pub.dev/packages/riverpod)
- **Navigation** : [go_router](https://pub.dev/packages/go_router)
- **HTTP** : [dio](https://pub.dev/packages/dio)
- **Base de données** : [sqflite](https://pub.dev/packages/sqflite)
- **Animations** : [Flutter Animations](https://docs.flutter.dev/ui/animations)

---

**💡 Conseil** : Testez chaque exemple individuellement avant de les combiner !

*Bon code ! 🚀*

