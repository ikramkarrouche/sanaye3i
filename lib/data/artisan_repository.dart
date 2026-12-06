import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import '../models/artisan.dart';

class ArtisanRepository {
  final _col = FirebaseFirestore.instance.collection('artisans');

  Future<List<Artisan>> chargerArtisans() async {
    final snap = await _col.get();
    final liste = snap.docs.map((d) => Artisan.fromFirestore(d)).toList();
    liste.sort((a, b) => a.nom.compareTo(b.nom));
    return liste;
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

  Future<List<Artisan>> parIds(List<String> ids) async {
    final tous = await chargerArtisans();
    return ids
        .map((id) => tous.where((a) => a.id == id))
        .where((r) => r.isNotEmpty)
        .map((r) => r.first)
        .toList();
  }

  Future<void> ajouterArtisan(Artisan a) async {
    await _col.add(a.toMap());
  }

  // À utiliser une seule fois (étape 5) pour copier le JSON dans Firestore.
  Future<int> importerDepuisJson() async {
    final texte = await rootBundle.loadString('assets/data/artisans.json');
    final List data = jsonDecode(texte);
    final lot = FirebaseFirestore.instance.batch();
    for (final e in data) {
      final m = Map<String, dynamic>.from(e);
      final id = m.remove('id').toString();
      lot.set(_col.doc(id), m);
    }
    await lot.commit();
    return data.length;
  }
}