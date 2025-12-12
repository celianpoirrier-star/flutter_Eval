import 'boisson.dart';

List<Menu> getMenus() {
  return [
    Menu(
      titre: 'Pizza Margherita',
      image: 'assets/images/menus/margherita.jpg',
      prix: 9.90,
      description: 'Sauce tomate, mozzarella, basilic frais',
      categorie: 'Pizzas',
    ),
    Menu(
      titre: 'Pizza Regina',
      image: 'assets/images/menus/regina.jpg',
      prix: 11.50,
      description: 'Sauce tomate, mozzarella, jambon, champignons',
      categorie: 'Pizzas',
    ),
    Menu(
      titre: 'Pizza 4 Fromages',
      image: 'assets/images/menus/4fromages.jpg',
      prix: 12.90,
      description: 'Mozzarella, gorgonzola, chèvre, parmesan',
      categorie: 'Pizzas',
    ),
    Menu(
      titre: 'Pizza Calzone',
      image: 'assets/images/menus/calzone.jpg',
      prix: 13.50,
      description: 'Pizza fermée avec jambon, mozzarella, champignons',
      categorie: 'Pizzas',
    ),
    Menu(
      titre: 'Pizza Végétarienne',
      image: 'assets/images/menus/vegetarienne.jpg',
      prix: 11.90,
      description: 'Légumes de saison grillés, mozzarella',
      categorie: 'Pizzas',
    ),
    
    Menu(
      titre: 'Coca-Cola',
      image: 'assets/images/menus/coca.jpg',
      prix: 2.50,
      description: 'Bouteille 33cl',
      categorie: 'Boissons',
      teneurEnSucre: 10.6, // g/100ml
    ),
    Menu(
      titre: 'Orangina',
      image: 'assets/images/menus/orangina.jpg',
      prix: 2.50,
      description: 'Bouteille 33cl',
      categorie: 'Boissons',
      teneurEnSucre: 9.8, // g/100ml
    ),
    Menu(
      titre: 'Perrier',
      image: 'assets/images/menus/perrier.jpg',
      prix: 2.00,
      description: 'Eau gazeuse 33cl',
      categorie: 'Boissons',
      teneurEnSucre: 0.0, // Eau, pas de sucre
    ),
    
    Menu(
      titre: 'Tiramisu',
      image: 'assets/images/menus/tiramisu.jpg',
      prix: 5.50,
      description: 'Tiramisu maison au café',
      categorie: 'Desserts',
    ),
    Menu(
      titre: 'Panna Cotta',
      image: 'assets/images/menus/pannacotta.jpg',
      prix: 5.00,
      description: 'Panna cotta au coulis de fruits rouges',
      categorie: 'Desserts',
    ),
  ];
}

