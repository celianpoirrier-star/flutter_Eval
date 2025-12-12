import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/cart.dart';
import 'pages/home_page.dart';
import 'pages/panier_pizza_page.dart';
import 'pages/commande_page.dart';
import 'pages/profil_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Cart(),
      child: const MyApp(),
    ),
  );
}

/// Widget racine de l'application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pizzeria EPSI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Thème inspiré des couleurs italiennes (rouge, vert, blanc)
        primarySwatch: Colors.red,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          primary: Colors.red.shade700,
        ),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.red.shade700,
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
        ),
      ),
      home: const MyHomePage(),
      // Navigation nommée
      routes: {
        '/panier': (context) => const Panier(),
        '/commande': (context) => const CommandePage(),
        '/profil': (context) => const ProfilPage(),
      },
    );
  }
}

/// Widget principal
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomePage();
  }
}
