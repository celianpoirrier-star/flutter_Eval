import 'package:flutter/material.dart';

/// Styles de texte partagés pour l'app Pizzeria
class PizzeriaStyle {
  static const TextStyle headerTextStyle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle subtitleTextStyle = TextStyle(
    fontSize: 16,
    color: Colors.black54,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle priceStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.green,
  );

  static final TextStyle errorTextStyle = headerTextStyle.copyWith(
    color: Colors.red,
    fontSize: 22.0,
  );

  static const TextStyle priceTotalTextStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.green,
  );
}


