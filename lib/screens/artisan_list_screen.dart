import 'package:flutter/material.dart';
import '../data/artisan_repository.dart';
import '../models/artisan.dart';
import '../utils/phone_launcher.dart';
import 'artisan_detail_screen.dart';

class ArtisanListScreen extends StatelessWidget {
  final String? metier;
  final String? ville;
  const ArtisanListScreen({super.key, this.metier, this.ville});

  @override
  Widget build(BuildContext context) {
    final morceaux = [
      if (metier != null && metier!.isNotEmpty) metier!,
      if (ville != null) ville!,
    ];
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
            return const Center(child: Text('Aucun artisan trouvé'));
          }
          return ListView.builder(
            itemCount: artisans.length,
            itemBuilder: (context, i) {
              final a = artisans[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(child: Text(a.nom[0])),
                  title: Text(a.nom),
                  subtitle: Text('${a.metier} · ${a.ville}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.phone, color: Colors.green),
                    tooltip: 'Appeler',
                    onPressed: () => appeler(a.telephone),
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