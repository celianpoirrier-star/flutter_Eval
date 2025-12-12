class Menu {
  final String titre;
  final String image;
  final double prix;
  final String description;
  final String categorie;
  final double? teneurEnSucre; // En grammes pour 100ml, null si pas une boisson

  Menu({
    required this.titre,
    required this.image,
    required this.prix,
    required this.description,
    required this.categorie,
    this.teneurEnSucre,
  });
  factory Menu.fromJson(Map<String, dynamic> json) {
    return Menu(
      titre: json['titre'] as String,
      image: json['image'] as String,
      prix: (json['prix'] as num).toDouble(),
      description: json['description'] as String,
      categorie: json['categorie'] as String,
      teneurEnSucre: json['teneurEnSucre'] != null ? (json['teneurEnSucre'] as num).toDouble() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'titre': titre,
      'image': image,
      'prix': prix,
      'description': description,
      'categorie': categorie,
      'teneurEnSucre': teneurEnSucre,
    };
  }
}
