import 'package:flutter/material.dart';

class ArtisanListScreen extends StatelessWidget {
  final String? metier;
  final String? ville;
  const ArtisanListScreen({super.key, this.metier, this.ville});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Liste (à faire par C)')));
  }
}