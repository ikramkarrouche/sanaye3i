import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/artisan.dart';

class ArtisanRepository {
  List<Artisan>? _cache;

  Future<List<Artisan>> chargerArtisans() async {
    if (_cache != null) return _cache!;
    final texte = await rootBundle.loadString('assets/data/artisans.json');
    final List data = jsonDecode(texte);
    _cache = data.map((e) => Artisan.fromJson(e)).toList();
    return _cache!;
  }

  Future<List<Artisan>> rechercher({String? metier, String? ville}) async {
    final tous = await chargerArtisans();
    return tous.where((a) {
      final okMetier = metier == null ||
          metier.isEmpty ||
          a.metier.toLowerCase().contains(metier.toLowerCase());
      final okVille = ville == null || ville.isEmpty || a.ville == ville;
      return okMetier && okVille;
    }).toList();
  }

  Future<List<String>> villes() async {
    final tous = await chargerArtisans();
    return tous.map((a) => a.ville).toSet().toList()..sort();
  }

  Future<List<String>> metiers() async {
    final tous = await chargerArtisans();
    return tous.map((a) => a.metier).toSet().toList()..sort();
  }
}