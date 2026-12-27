import 'dart:convert';

import 'package:app_hotel_nandite/models/reservation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  // Mettez ici l'adresse de votre API (ex. un projet mockapi.io), sans / à la fin.
  // Tant qu'elle est vide, l'application utilise les chambres ci-dessous.
  static const String baseUrl = '';

  static const List<Chambre> chambresParDefaut = [
    Chambre(nom: 'Standard', prix: 35000),
    Chambre(nom: 'Deluxe', prix: 60000),
    Chambre(nom: 'Suite', prix: 100000),
  ];

  // GET /chambres -> [{"nom": "Standard", "prix": 35000}, ...]
  static Future<List<Chambre>> getChambres() async {
    if (baseUrl.isEmpty) return chambresParDefaut;

    final reponse = await http
        .get(Uri.parse('$baseUrl/chambres'))
        .timeout(const Duration(seconds: 10));

    if (reponse.statusCode != 200) {
      throw Exception('Erreur API : ${reponse.statusCode}');
    }

    final liste = jsonDecode(utf8.decode(reponse.bodyBytes)) as List;
    return liste
        .map((e) => Chambre.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
