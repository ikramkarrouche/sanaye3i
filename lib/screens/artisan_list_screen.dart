import 'package:flutter/material.dart';

import '../data/artisan_repository.dart';
import '../models/artisan.dart';
import '../utils/phone_launcher.dart';
import '../widgets/bouton_favori.dart';
import '../widgets/note_moyenne.dart';
import 'artisan_detail_screen.dart';

class ArtisanListScreen extends StatelessWidget {
  final String? metier;
  final String? ville;
  const ArtisanListScreen({super.key, this.metier, this.ville});

  @override
  Widget build(BuildContext context) {
    final morceaux = [?metier, ?ville];
    final titre = morceaux.isEmpty ? 'Tous les artisans' : morceaux.join(' · ');

    return Scaffold(
      appBar: AppBar(title: Text(titre)),
      body: FutureBuilder<List<Artisan>>(
        future: ArtisanRepository().rechercher(metier: metier, ville: ville),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }
          final artisans = snapshot.data!;
          if (artisans.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.manage_search,
                      size: 72,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Aucun artisan trouvé',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Essayez une autre ville ou une autre catégorie.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.builder(
            itemCount: artisans.length,
            itemBuilder: (context, i) {
              final a = artisans[i];
              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                child: ListTile(
                  isThreeLine: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundColor: const Color(0xFFE7F2F7),
                    child: Text(
                      a.nom[0].toUpperCase(),
                      style: const TextStyle(
                        color: Color(0xFF0A2148),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  title: Text(
                    a.nom,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 3),
                      Text(
                        '${a.metier}  ·  ${a.ville}',
                        style: const TextStyle(color: Color(0xFF607487)),
                      ),
                      const SizedBox(height: 2),
                      NoteMoyenne(artisanId: a.id),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      BoutonFavori(artisanId: a.id),
                      IconButton(
                        icon: const Icon(
                          Icons.call_rounded,
                          color: Color(0xFF218565),
                        ),
                        tooltip: 'Appeler',
                        onPressed: () => appeler(a.telephone),
                      ),
                    ],
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ArtisanDetailScreen(artisan: a),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
