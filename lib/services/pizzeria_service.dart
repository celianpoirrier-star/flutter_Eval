import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/pizza.dart';


class PizzeriaService {

  static const int _port = 3000;
  
  static String get uri {
    if (kIsWeb) {

      return 'http://localhost:$_port/api/';
    } else if (Platform.isAndroid) {

      return 'http://10.0.2.2:$_port/api/';
    } else if (Platform.isIOS) {

      return 'http://localhost:$_port/api/';
    } else {
      return 'http://localhost:$_port/api/';
    }
  }

  Future<List<Pizza>> fetchPizzas() async {
    List<Pizza> list = [];

    try {
      final urlString = '${uri}pizzas';
      final url = Uri.parse(urlString);
      
      if (kDebugMode) {
        print('🔗 Tentative de connexion à: $url');
        print('📍 URI de base: $uri');
      }
      
      final response = await http
          .get(url)
          .timeout(const Duration(seconds: 10));

      if (kDebugMode) {
        print('📥 Status Code: ${response.statusCode}');
        if (response.body.isNotEmpty) {
          final preview = response.body.length > 200 
              ? response.body.substring(0, 200) 
              : response.body;
          print('📄 Body (premiers caractères): $preview');
        } else {
          print('📄 Body: (vide)');
        }
      }

      if (response.statusCode == 200) { 
        var json = jsonDecode(utf8.decode(response.bodyBytes));
        for (final value in json) {
          list.add(Pizza.fromJson(value));
        }
        if (kDebugMode) {
          print('✅ éléments récupérés avec succès');
        }
      } else {
        throw Exception('Erreur HTTP ${response.statusCode}: ${response.body}');
      }
    } on SocketException catch (e) {
      throw Exception('Erreur de connexion: Vérifiez que le serveur web est démarré et accessible à ${uri}pizzas\nDétails: ${e.message}');
    } on HttpException catch (e) {
      throw Exception('Erreur HTTP: ${e.message}');
    } on FormatException catch (e) {
      throw Exception('Erreur de format JSON: ${e.message}');
    } catch (e) {
      throw Exception('Erreur inattendue: $e');
    }
    return list;
  }
}

