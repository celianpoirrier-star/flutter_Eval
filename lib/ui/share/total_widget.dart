import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/pizza.dart';
import 'pizzeria_style.dart';

/// Affiche le total formaté pour une pizza
class TotalWidget extends StatelessWidget {
  final Pizza pizza;

  const TotalWidget({super.key, required this.pizza});

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(locale: 'fr_FR', symbol: '€');
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black87, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Total', style: PizzeriaStyle.sectionTitle),
          Text(formatter.format(pizza.total), style: PizzeriaStyle.priceStyle),
        ],
      ),
    );
  }
}


