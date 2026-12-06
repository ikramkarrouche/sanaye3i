import 'package:flutter/material.dart';
import '../models/artisan.dart';
import '../utils/phone_launcher.dart';
import '../widgets/bouton_favori.dart';
import '../widgets/carte_artisan.dart';
import '../widgets/horaires.dart';
import '../widgets/note_moyenne.dart';
import '../widgets/section_avis.dart';

class ArtisanDetailScreen extends StatelessWidget {
  final Artisan artisan;
  const ArtisanDetailScreen({super.key, required this.artisan});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(artisan.nom),
        actions: [BoutonFavori(artisanId: artisan.id)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          CircleAvatar(
            radius: 40,
            child: Text(artisan.nom[0], style: const TextStyle(fontSize: 32)),
          ),
          const SizedBox(height: 16),
          Text(artisan.nom,
              textAlign: TextAlign.center, style: theme.textTheme.headlineSmall),
          Text(
            artisan.metier,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium
                ?.copyWith(color: theme.colorScheme.primary),
          ),
          const SizedBox(height: 8),
          Center(child: NoteMoyenne(artisanId: artisan.id)),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.location_on),
            title: Text('${artisan.quartier}, ${artisan.ville}'),
            subtitle: const Text("Zone d'intervention"),
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: Text(artisan.telephone),
            subtitle: const Text('Appuyer pour appeler'),
            onTap: () => appeler(artisan.telephone),
          ),
          const Divider(),
          Text('Services proposés', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(artisan.description),
          const Divider(height: 32),
          Horaires(horaires: artisan.horaires),
          const SizedBox(height: 16),
          CarteArtisan(
            latitude: artisan.latitude,
            longitude: artisan.longitude,
            nom: artisan.nom,
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => appeler(artisan.telephone),
            icon: const Icon(Icons.call),
            label: const Text('Appeler'),
          ),
          const Divider(height: 40),
          SectionAvis(artisanId: artisan.id),
        ],
      ),
    );
  }
}