import 'package:flutter/material.dart';
import '../models/artisan.dart';

class ArtisanDetailScreen extends StatelessWidget {
  final Artisan artisan;
  const ArtisanDetailScreen({super.key, required this.artisan});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Détail (à faire par D)')));
  }
}