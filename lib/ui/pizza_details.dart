import 'package:flutter/material.dart';
import '../models/pizza.dart';
import '../models/option_item.dart';
import 'share/pizzeria_style.dart';
import 'share/total_widget.dart';
import 'share/buy_button_widget.dart';
import 'share/appbar_widget.dart';
import 'share/bottom_navigation_bar_widget.dart';

class PizzaDetails extends StatefulWidget {
  final Pizza pizza;
  const PizzaDetails({super.key, required this.pizza});

  @override
  State<PizzaDetails> createState() => _PizzaDetailsState();
}

class _PizzaDetailsState extends State<PizzaDetails> {
  @override
  Widget build(BuildContext context) {
    final pizza = widget.pizza;
    return Scaffold(
      appBar: AppBarWidget(pizza.title),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Titre + garniture
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(pizza.title, style: PizzeriaStyle.headerTextStyle),
            subtitle: Text(pizza.garniture, style: PizzeriaStyle.subtitleTextStyle),
            leading: const Icon(Icons.local_pizza),
          ),

          // Image (depuis le web service)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              pizza.image,
              height: 240,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 240,
                  width: MediaQuery.of(context).size.width,
                  color: Colors.grey[300],
                  child: Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 240,
                  width: MediaQuery.of(context).size.width,
                  color: Colors.grey[300],
                  child: const Icon(Icons.local_pizza, size: 80, color: Colors.grey),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Sélecteurs
          _buildDropdown(
            label: 'Pâte',
            items: pizza.pates,
            value: pizza.selectedPate,
            onChanged: (o) {
              if (o != null) {
                setState(() => pizza.selectedPate = o);
              }
            },
          ),
          const SizedBox(height: 8),
          _buildDropdown(
            label: 'Taille',
            items: pizza.tailles,
            value: pizza.selectedTaille,
            onChanged: (o) {
              if (o != null) {
                setState(() => pizza.selectedTaille = o);
              }
            },
          ),
          const SizedBox(height: 8),
          _buildDropdown(
            label: 'Sauce',
            items: pizza.sauces,
            value: pizza.selectedSauce,
            onChanged: (o) {
              if (o != null) {
                setState(() => pizza.selectedSauce = o);
              }
            },
          ),

          const SizedBox(height: 16),
          TotalWidget(pizza: pizza),
          const SizedBox(height: 12),
          BuyButtonWidget(
            pizza: pizza,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBarWidget(1),
    );
  }

  Widget _buildDropdown({
    required String label,
    required List<OptionItem> items,
    required OptionItem value,
    required ValueChanged<OptionItem?> onChanged,
  }) {
    return Row(
      children: [
        SizedBox(width: 90, child: Text(label, style: PizzeriaStyle.sectionTitle)),
        const SizedBox(width: 12),
        Expanded(
          child: DropdownButton<OptionItem>(
            value: value,
            isExpanded: true,
            items: items
                .map((e) => DropdownMenuItem<OptionItem>(
                      value: e,
                      child: Text(e.supplement > 0
                          ? '${e.label} (+${e.supplement.toStringAsFixed(2)}€)'
                          : e.label),
                    ))
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}


