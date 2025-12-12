# 🍕 Pizzeria EPSI - Application Flutter

Application mobile de pizzeria développée dans le cadre du TD Framework Mobile EPSI.

![Flutter](https://img.shields.io/badge/Flutter-3.35-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.9.2-0175C2?logo=dart)
![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android-lightgrey)

---

## 📱 À propos

Application permettant de commander des pizzas, boissons et desserts avec une interface Material Design moderne aux couleurs italiennes.

**Fonctionnalités :**
- ✅ Liste de 10 produits (5 pizzas, 3 boissons, 2 desserts)
- ✅ **Page de détails** pour chaque produit avec sélection de quantité
- ✅ **Panier fonctionnel** avec ajout/suppression d'articles
- ✅ **Filtrage par catégories** (Pizzas, Boissons, Desserts)
- ✅ **Badge dynamique** affichant le nombre d'articles
- ✅ **Système de commande** complet
- ✅ Design professionnel avec gradient et animations
- ✅ Interface responsive et intuitive
- ✅ Gestion d'images avec placeholder automatique
- ✅ Effets visuels (shadow, ripple, badges, parallaxe)

---

## 🚀 Démarrage rapide

```bash
# 1. Installer les dépendances
flutter pub get

# 2. Lancer un émulateur iOS
open -a Simulator

# OU lancer un émulateur Android
flutter emulators
flutter emulators --launch <emulator_id>

# 3. Lancer l'application
flutter run
```

### Commandes utiles
```bash
r  # Hot reload (rechargement instantané)
R  # Hot restart (redémarrage complet)
q  # Quitter
```

---

## 📁 Structure du projet

```
pizzeria/
├── lib/
│   ├── main.dart                 # Application principale (MyApp, MyHomePage, buildRow)
│   ├── models/
│   │   ├── menu.dart            # Classe Menu (modèle de données)
│   │   ├── menu_data.dart       # Liste de menus codée en dur
│   │   └── panier.dart          # Gestion du panier (Singleton)
│   └── pages/
│       ├── panier_page.dart     # Page du panier
│       └── menu_detail_page.dart # ✨ Page de détails d'un produit (NEW!)
├── assets/
│   └── images/
│       └── menus/               # Images des produits (à ajouter)
├── pubspec.yaml                 # Configuration et dépendances
├── PAGE_DETAILS.md             # ✨ Guide de la page de détails (NEW!)
├── IMAGES_GUIDE.md             # 📸 Guide pour télécharger les images
├── EXEMPLES_CODE.md            # 💻 Exemples de code et extensions
└── README.md                   # 📖 Ce fichier
```

---

## 📚 Documentation

### Pour les étudiants EPSI

| Fichier | Description |
|---------|-------------|
| **[PAGE_DETAILS.md](PAGE_DETAILS.md)** | 📄 **Guide de la page de détails** (NOUVEAU!) |
| **[IMAGES_GUIDE.md](IMAGES_GUIDE.md)** | 📸 Guide complet pour télécharger les images |
| **[EXEMPLES_CODE.md](EXEMPLES_CODE.md)** | 💻 Exemples de code et extensions possibles |
| **[assets/images/menus/README.md](assets/images/menus/README.md)** | 📝 Infos sur les images à ajouter |
| **[assets/images/menus/LIENS_DIRECTS.txt](assets/images/menus/LIENS_DIRECTS.txt)** | 🔗 Liens directs vers les sources d'images |

---

## 🎨 Design

### Thème
- **Couleurs** : Rouge (italien), vert, blanc
- **Typographie** : Material Design avec hiérarchie claire
- **Espacements** : Système cohérent (8, 12, 16px)

### Widgets principaux
- `MaterialApp` - Configuration de l'application
- `Scaffold` - Structure de page
- `ListView.builder` - Liste performante avec lazy loading
- `Container`, `Row`, `Column` - Layout
- `Image.asset` - Affichage d'images avec fallback
- `Card`, `InkWell` - Éléments interactifs
- `FloatingActionButton` - Action rapide

---

## 📸 Images

### 🎯 10 images nécessaires

Les images doivent être placées dans `assets/images/menus/` :

| Nom du fichier | Produit | Type |
|----------------|---------|------|
| `margherita.jpg` | Pizza Margherita | 🍕 Pizza |
| `regina.jpg` | Pizza Regina | 🍕 Pizza |
| `4fromages.jpg` | Pizza 4 Fromages | 🍕 Pizza |
| `calzone.jpg` | Pizza Calzone | 🍕 Pizza |
| `vegetarienne.jpg` | Pizza Végétarienne | 🍕 Pizza |
| `coca.jpg` | Coca-Cola | 🥤 Boisson |
| `orangina.jpg` | Orangina | 🥤 Boisson |
| `perrier.jpg` | Perrier | 🥤 Boisson |
| `tiramisu.jpg` | Tiramisu | 🍰 Dessert |
| `pannacotta.jpg` | Panna Cotta | 🍰 Dessert |

### 📥 Télécharger les images

**👉 Guide complet : [IMAGES_GUIDE.md](IMAGES_GUIDE.md)** *(Liens directs, conseils, optimisation)*

**Sources recommandées :**
- **Unsplash** : https://unsplash.com/s/photos/pizza (Haute qualité)
- **Pexels** : https://www.pexels.com/search/pizza/ (Grande variété)
- **Pixabay** : https://pixabay.com/images/search/pizza/ (Recherche rapide)
- **Foodiesfeed** : https://www.foodiesfeed.com (Spécialisé food)

**Format recommandé :** JPG | **Taille optimale :** 800x800px | **Poids max :** 500 Ko/image

⚠️ **Note** : L'application fonctionne même sans images (placeholder automatique gris).

---

## 🧪 Vérification

```bash
# Analyser le code (aucune erreur ✅)
flutter analyze

# Vérifier l'environnement
flutter doctor

# Voir les appareils connectés
flutter devices
```

---

## 🎯 Objectifs du TD

✅ Structurer un projet Flutter professionnel  
✅ Créer des classes de modèles (Menu)  
✅ Utiliser des widgets stateless (MyHomePage)  
✅ Implémenter ListView.builder  
✅ Gérer des assets (images)  
✅ Appliquer Material Design  
✅ Utiliser Row, Column, Expanded, Container  
✅ Gérer les erreurs (errorBuilder)  
✅ Ajouter du feedback utilisateur (SnackBar, InkWell)  
✅ Tester sur émulateur  

---

## 🚀 Améliorations possibles

- [ ] Gestion d'état (Provider/Riverpod) pour un panier fonctionnel
- [ ] Navigation vers pages de détail/panier
- [ ] Filtres par catégorie et recherche
- [ ] Animations (Hero, AnimatedContainer)
- [ ] Persistance locale (shared_preferences, sqflite)
- [ ] Appel API REST pour les données
- [ ] Tests unitaires et widgets
- [ ] Design responsive adaptatif

---

## 🛠️ Technologies

- **Flutter** 3.35
- **Dart** 3.9.2
- **Material Design** 3
- **Cupertino Icons** 1.0.8

---

## 📱 Compatibilité

- ✅ iOS (Simulateur + Device)
- ✅ Android (Emulateur + Device)
- ✅ macOS (Desktop)
- ⚠️ Web, Linux, Windows (non testés mais compatibles)

---

## 🐛 Problèmes courants

**L'app ne démarre pas ?**
```bash
flutter clean && flutter pub get && flutter run
```

**Images non visibles ?**
1. Vérifier le dossier `assets/images/menus/`
2. Vérifier `pubspec.yaml`
3. Exécuter `flutter pub get`
4. Redémarrer l'app (`R`)

**Pas d'émulateur disponible ?**
```bash
flutter doctor
flutter emulators
```

---

## 📞 Ressources

- [Documentation Flutter](https://docs.flutter.dev/)
- [Widget Catalog](https://docs.flutter.dev/ui/widgets)
- [Cookbook](https://docs.flutter.dev/cookbook)
- [Material Design](https://m3.material.io/)

---

## 🎓 Auteur

Développé pour le **TD Framework Mobile EPSI 2025-2026**

---

## 📄 Licence

Projet pédagogique EPSI - Usage éducatif uniquement

---

**🍕 Bon développement ! 🎉**
