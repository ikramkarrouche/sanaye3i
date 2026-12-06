import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class GeocodageService {
  static DateTime _derniereRequete = DateTime.fromMillisecondsSinceEpoch(0);

  // Cherche d'abord le quartier, puis la ville seule si le quartier est inconnu
  static Future<LatLng?> coordonnees(String quartier, String ville) async {
    final essais = ['$quartier, $ville, Maroc', '$ville, Maroc'];
    for (final adresse in essais) {
      final resultat = await _chercher(adresse);
      if (resultat != null) return resultat;
    }
    return null;
  }

  static Future<LatLng?> _chercher(String adresse) async {
    // Règle de Nominatim : au maximum une requête par seconde
    final attente = const Duration(milliseconds: 1100) -
        DateTime.now().difference(_derniereRequete);
    if (!attente.isNegative) await Future.delayed(attente);
    _derniereRequete = DateTime.now();

    final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
      'q': adresse,
      'format': 'json',
      'limit': '1',
    });
    try {
      final reponse = await http.get(uri, headers: {
        // Nominatim exige que l'app s'identifie
        'User-Agent': 'Sanaye3i/2.0 (projet etudiant)',
      });
      if (reponse.statusCode != 200) return null;
      final List data = jsonDecode(reponse.body);
      if (data.isEmpty) return null;
      return LatLng(
        double.parse(data[0]['lat']),
        double.parse(data[0]['lon']),
      );
    } catch (_) {
      return null; // pas d'internet ou réponse inattendue
    }
  }
}