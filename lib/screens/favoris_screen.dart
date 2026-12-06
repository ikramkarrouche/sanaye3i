import 'package:flutter/material.dart';
import '../data/artisan_repository.dart';
import '../models/artisan.dart';
import '../services/favoris_service.dart';
import '../widgets/bouton_favori.dart';
import 'artisan_detail_screen.dart';

class FavorisScreen extends StatefulWidget {
  const FavorisScreen({super.key});

  @override
  State<FavorisScreen> createState() => _FavorisScreenState();
}

class _FavorisScreenState extends State<FavorisScreen> {
  final _repo = ArtisanRepository();
  late final Stream<List<String>> _flux;

  @override
  void initState() {
    super.initState();
    _flux = FavorisService.ecouterFavoris();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes favoris')),
      body: StreamBuilder<List<String>>(
        stream: _flux,
        builder: (context, snapIds) {
          if (snapIds.hasError) {
            return Center(child: Text('Erreur : ${snapIds.error}'));
          }
          if (!snapIds.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final ids = snapIds.data!;
          if (ids.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Aucun favori pour l\'instant.\nTouchez le cœur d\'un artisan pour l\'ajouter ici.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return FutureBuilder<List<Artisan>>(
            future: _repo.parIds(ids),
            builder: (context, snapArtisans) {
              if (!snapArtisans.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final artisans = snapArtisans.data!;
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
                      trailing: BoutonFavori(artisanId: a.id),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ArtisanDetailScreen(artisan: a)),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}