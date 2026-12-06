import 'package:flutter/material.dart';
import '../data/artisan_repository.dart';
import '../services/auth_service.dart';
import 'admin_ajout_artisan_screen.dart';
import 'artisan_list_screen.dart';
import 'favoris_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _repo = ArtisanRepository();
  final _controller = TextEditingController();
  late final Future<bool> _estAdmin;
  List<String> _villes = [];
  String? _villeChoisie;

  static const _categories = <(String, IconData)>[
    ('Plombier', Icons.plumbing),
    ('Électricien', Icons.electrical_services),
    ('Peintre', Icons.format_paint),
    ('Menuisier', Icons.carpenter),
    ('Maçon', Icons.construction),
    ('Climatisation', Icons.ac_unit),
    ('Serrurier', Icons.vpn_key),
    ('Jardinier', Icons.grass),
  ];

  @override
  void initState() {
    super.initState();
    _estAdmin = AuthService.estAdmin();
    _repo.villes().then((v) {
      if (mounted) setState(() => _villes = v);
    }).catchError((e) {
      debugPrint('Erreur de chargement des villes : $e');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _ouvrir(Widget ecran) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ecran));
  }

  void _ouvrirListe({String? metier}) {
    _ouvrir(ArtisanListScreen(
      metier: metier ?? _controller.text.trim(),
      ville: _villeChoisie,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sanaye3i'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Mes favoris',
            onPressed: () => _ouvrir(const FavorisScreen()),
          ),
          FutureBuilder<bool>(
            future: _estAdmin,
            builder: (context, snapshot) {
              if (snapshot.data != true) return const SizedBox.shrink();
              return IconButton(
                icon: const Icon(Icons.add_business),
                tooltip: 'Ajouter un artisan',
                onPressed: () => _ouvrir(const AdminAjoutArtisanScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Se déconnecter',
            onPressed: () => AuthService.deconnexion(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Quel métier ?',
              hintText: 'ex : plombier',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => _ouvrirListe(),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String?>(
            initialValue: _villeChoisie,
            decoration: const InputDecoration(
              labelText: 'Ville',
              border: OutlineInputBorder(),
            ),
            items: [
              const DropdownMenuItem(value: null, child: Text('Toutes les villes')),
              ..._villes.map((v) => DropdownMenuItem(value: v, child: Text(v))),
            ],
            onChanged: (v) => setState(() => _villeChoisie = v),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _ouvrirListe,
            icon: const Icon(Icons.search),
            label: const Text('Rechercher'),
          ),
          const SizedBox(height: 24),
          Text('Catégories', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: _categories.map((c) {
              return Card(
                child: InkWell(
                  onTap: () => _ouvrirListe(metier: c.$1),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(c.$2, size: 36),
                      const SizedBox(height: 8),
                      Text(c.$1, textAlign: TextAlign.center),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}