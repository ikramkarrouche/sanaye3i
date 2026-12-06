import 'package:cloud_firestore/cloud_firestore.dart';

class Artisan {
  final String id;
  final String nom;
  final String metier;
  final String telephone;
  final String ville;
  final String quartier;
  final String description;
  final double latitude;
  final double longitude;
  final Map<String, String> horaires;

  const Artisan({
    required this.id,
    required this.nom,
    required this.metier,
    required this.telephone,
    required this.ville,
    required this.quartier,
    required this.description,
    this.latitude = 0,
    this.longitude = 0,
    this.horaires = const {},
  });

  factory Artisan.fromMap(String id, Map<String, dynamic> m) {
    return Artisan(
      id: id,
      nom: m['nom'] ?? '',
      metier: m['metier'] ?? '',
      telephone: m['telephone'] ?? '',
      ville: m['ville'] ?? '',
      quartier: m['quartier'] ?? '',
      description: m['description'] ?? '',
      latitude: (m['latitude'] as num?)?.toDouble() ?? 0,
      longitude: (m['longitude'] as num?)?.toDouble() ?? 0,
      horaires: Map<String, String>.from(m['horaires'] ?? {}),
    );
  }

  factory Artisan.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    return Artisan.fromMap(doc.id, doc.data() ?? {});
  }

  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'metier': metier,
      'telephone': telephone,
      'ville': ville,
      'quartier': quartier,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'horaires': horaires,
    };
  }
}