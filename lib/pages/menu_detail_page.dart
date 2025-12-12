import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/boisson.dart';
import '../models/panier.dart';

class MenuDetailPage extends StatefulWidget {
  final Menu menu;

  const MenuDetailPage({super.key, required this.menu});

  @override
  State<MenuDetailPage> createState() => _MenuDetailPageState();
}

class _MenuDetailPageState extends State<MenuDetailPage> {
  final Panier _panier = Panier();
  int _quantite = 1;
  bool _avecGlacons = false; // Pour les boissons
  String? _tailleSelectionnee; // Pour les boissons: '33cl', '50cl', '100cl'

  @override
  void initState() {
    super.initState();
    _panier.addListener(_onPanierChanged);
    // Initialiser la taille par défaut pour les boissons
    if (widget.menu.categorie == 'Boissons') {
      _tailleSelectionnee = '33cl';
    }
  }

  @override
  void dispose() {
    _panier.removeListener(_onPanierChanged);
    super.dispose();
  }

  void _onPanierChanged() {
    setState(() {});
  }

  void _incrementer() {
    setState(() {
      if (_quantite < 99) _quantite++;
    });
    HapticFeedback.lightImpact();
  }

  void _decrementer() {
    setState(() {
      if (_quantite > 1) _quantite--;
    });
    HapticFeedback.lightImpact();
  }

  void _ajouterAuPanier() {
    HapticFeedback.mediumImpact();
    
    for (int i = 0; i < _quantite; i++) {
      _panier.ajouter(widget.menu);
    }
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _quantite > 1
                    ? '$_quantite × ${widget.menu.titre} ajoutés au panier !'
                    : '${widget.menu.titre} ajouté au panier !',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Annuler',
          textColor: Colors.white,
          onPressed: () {
            for (int i = 0; i < _quantite; i++) {
              _panier.retirer(widget.menu);
            }
          },
        ),
      ),
    );

    setState(() {
      _quantite = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            backgroundColor: Colors.red.shade700,
            flexibleSpace: FlexibleSpaceBar(
              title: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  widget.menu.titre,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    widget.menu.image,
                    fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.grey.shade300,
                                Colors.grey.shade200,
                              ],
                            ),
                          ),
                          child: Icon(
                            Icons.image_not_supported,
                            size: 100,
                            color: Colors.grey.shade600,
                          ),
                        );
                      },
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.4),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.shade700,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _getCategoryEmoji(widget.menu.categorie),
                              style: const TextStyle(fontSize: 16),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              widget.menu.categorie,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.shade600,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.withValues(alpha: 0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Text(
                          '${widget.menu.prix.toStringAsFixed(2)}€',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Description',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.menu.description,
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // Section spécifique aux boissons
                if (widget.menu.categorie == 'Boissons') ...[
                  _buildBoissonSection(),
                ] else ...[
                  // Section informations pour les autres catégories
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Informations',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(Icons.restaurant, 'Catégorie', widget.menu.categorie),
                        const SizedBox(height: 8),
                        _buildInfoRow(Icons.euro, 'Prix unitaire', '${widget.menu.prix.toStringAsFixed(2)}€'),
                        const SizedBox(height: 8),
                        _buildInfoRow(
                          Icons.access_time,
                          'Préparation',
                          widget.menu.categorie == 'Pizzas' ? '15-20 min' : '5-10 min',
                        ),
                        if (widget.menu.categorie == 'Pizzas') ...[
                          const SizedBox(height: 8),
                          _buildInfoRow(Icons.local_fire_department, 'Cuisson', 'Four à bois'),
                        ],
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _decrementer,
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(16),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          child: Icon(
                            Icons.remove,
                            color: _quantite > 1 ? Colors.red.shade700 : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        border: Border.symmetric(
                          vertical: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                      child: Text(
                        '$_quantite',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _incrementer,
                        borderRadius: const BorderRadius.horizontal(
                          right: Radius.circular(16),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          child: Icon(
                            Icons.add,
                            color: Colors.red.shade700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.red.shade700,
                        Colors.red.shade800,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withValues(alpha: 0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ElevatedButton.icon(
                    onPressed: _ajouterAuPanier,
                    icon: const Icon(Icons.shopping_cart),
                    label: Text(
                      _quantite > 1
                          ? 'Ajouter $_quantite (${(_quantite * _getPrixTotal()).toStringAsFixed(2)}€)'
                          : 'Commander (${_getPrixTotal().toStringAsFixed(2)}€)',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.red.shade700),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  String _getCategoryEmoji(String categorie) {
    switch (categorie) {
      case 'Pizzas':
        return '🍕';
      case 'Boissons':
        return '🥤';
      case 'Desserts':
        return '🍰';
      default:
        return '🍽️';
    }
  }

  // Section spécifique aux boissons
  Widget _buildBoissonSection() {
    final teneurEnSucre = widget.menu.teneurEnSucre ?? 0.0;
    Color sliderColor;
    if (teneurEnSucre < 15) {
      sliderColor = Colors.green;
    } else if (teneurEnSucre < 30) {
      sliderColor = Colors.orange;
    } else {
      sliderColor = Colors.red;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Slider de teneur en sucre
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Teneur en sucre',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: sliderColor,
                  inactiveTrackColor: sliderColor.withValues(alpha: 0.3),
                  thumbColor: sliderColor,
                  overlayColor: sliderColor.withValues(alpha: 0.2),
                  trackHeight: 6,
                ),
                child: Slider(
                  value: teneurEnSucre,
                  min: 0,
                  max: 50,
                  onChanged: null, // Non modifiable
                ),
              ),
              Text(
                '${teneurEnSucre.toStringAsFixed(1)} g/100ml',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        
        // Ingrédients choisis (Glaçons)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SwitchListTile(
            title: const Text('Glaçons'),
            value: _avecGlacons,
            onChanged: (value) {
              setState(() {
                _avecGlacons = value;
              });
            },
            activeColor: Colors.red.shade700,
          ),
        ),
        const Divider(height: 1),
        
        // Quantité (taille)
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Quantité',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              RadioListTile<String>(
                title: const Text('33cl'),
                value: '33cl',
                groupValue: _tailleSelectionnee,
                onChanged: (value) {
                  setState(() {
                    _tailleSelectionnee = value;
                  });
                },
                activeColor: Colors.red.shade700,
              ),
              RadioListTile<String>(
                title: const Text('50cl'),
                value: '50cl',
                groupValue: _tailleSelectionnee,
                onChanged: (value) {
                  setState(() {
                    _tailleSelectionnee = value;
                  });
                },
                activeColor: Colors.red.shade700,
              ),
              RadioListTile<String>(
                title: const Text('100cl'),
                value: '100cl',
                groupValue: _tailleSelectionnee,
                onChanged: (value) {
                  setState(() {
                    _tailleSelectionnee = value;
                  });
                },
                activeColor: Colors.red.shade700,
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        
        // Total
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'TOTAL',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${_getPrixTotal().toStringAsFixed(2)}€',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.red.shade700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Calcul du prix total selon la taille pour les boissons
  double _getPrixTotal() {
    if (widget.menu.categorie == 'Boissons' && _tailleSelectionnee != null) {
      double prixBase = widget.menu.prix;
      switch (_tailleSelectionnee) {
        case '33cl':
          return prixBase * _quantite;
        case '50cl':
          return (prixBase * 1.5) * _quantite;
        case '100cl':
          return (prixBase * 2.5) * _quantite;
        default:
          return prixBase * _quantite;
      }
    }
    return widget.menu.prix * _quantite;
  }
}

