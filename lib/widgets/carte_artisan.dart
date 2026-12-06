import 'package:flutter/material.dart';

class CarteArtisan extends StatelessWidget {
  final double latitude;
  final double longitude;
  final String nom;
  const CarteArtisan({super.key, required this.latitude, required this.longitude, required this.nom});

  @override
  Widget build(BuildContext context) => const Text('Carte (à faire par D)');
}
