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

  static const _categories = <(String, IconData, Color)>[
    ('Plombier', Icons.plumbing, Color(0xFF00AFCB)),
    ('Électricien', Icons.electrical_services, Color(0xFFE5A000)),
    ('Peintre', Icons.format_paint, Color(0xFF8264B2)),
    ('Menuisier', Icons.carpenter, Color(0xFFB36B3E)),
    ('Maçon', Icons.construction, Color(0xFF547B66)),
    ('Climatisation', Icons.ac_unit, Color(0xFF4F83C2)),
    ('Serrurier', Icons.vpn_key, Color(0xFF58677E)),
    ('Jardinier', Icons.grass, Color(0xFF4D9962)),
  ];

  @override
  void initState() {
    super.initState();
    _estAdmin = AuthService.estAdmin();
    _repo
        .villes()
        .then((v) {
          if (mounted) setState(() => _villes = v);
        })
        .catchError((e) {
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
    _ouvrir(
      ArtisanListScreen(
        metier: metier ?? _controller.text.trim(),
        ville: _villeChoisie,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Image.asset('assets/images/sanaye3i_logo.png'),
            ),
            const SizedBox(width: 10),
            const Text('Sanaye3i'),
          ],
        ),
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
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF081B3A), Color(0xFF087F98)],
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x2612385C),
                  blurRadius: 18,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    '✦  SANAYE3I, À VOTRE SERVICE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Un artisan fiable,\nprès de chez vous.',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Trouvez le bon professionnel pour vos travaux.',
                  style: TextStyle(color: Color(0xFFE6F4FA), height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'De quoi avez-vous besoin ?',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: const Color(0xFF0A2148),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Métier ou service',
                      hintText: 'Ex. plombier, électricien...',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onSubmitted: (_) => _ouvrirListe(),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String?>(
                    initialValue: _villeChoisie,
                    decoration: const InputDecoration(
                      labelText: 'Ville',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('Toutes les villes'),
                      ),
                      ..._villes.map(
                        (v) => DropdownMenuItem(value: v, child: Text(v)),
                      ),
                    ],
                    onChanged: (v) => setState(() => _villeChoisie = v),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: _ouvrirListe,
                    icon: const Icon(Icons.search),
                    label: const Text('Rechercher un artisan'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 26),
          Text(
            'Explorer les métiers',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: const Color(0xFF0A2148),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Choisissez une spécialité pour commencer',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF607487),
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.6,
            children: _categories.map((c) {
              return Card(
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _ouvrirListe(metier: c.$1),
                  child: Row(
                    children: [
                      const SizedBox(width: 12),
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: c.$3.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(c.$2, size: 25, color: c.$3),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          c.$1,
                          style: const TextStyle(
                            color: Color(0xFF20384D),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: c.$3,
                        size: 20,
                      ),
                      const SizedBox(width: 6),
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
