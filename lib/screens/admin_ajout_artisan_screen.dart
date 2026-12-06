import 'package:flutter/material.dart';

import '../data/artisan_repository.dart';
import '../models/artisan.dart';
import '../services/geocodage_service.dart';

class AdminAjoutArtisanScreen extends StatefulWidget {
  const AdminAjoutArtisanScreen({super.key});

  @override
  State<AdminAjoutArtisanScreen> createState() =>
      _AdminAjoutArtisanScreenState();
}

class _AdminAjoutArtisanScreenState extends State<AdminAjoutArtisanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _telephone = TextEditingController();
  final _ville = TextEditingController();
  final _quartier = TextEditingController();
  final _description = TextEditingController();
  String _metier = 'Plombier';
  bool _enregistrement = false;

  static const _metiers = [
    'Plombier',
    'Électricien',
    'Peintre',
    'Menuisier',
    'Maçon',
    'Climatisation',
    'Serrurier',
    'Jardinier',
  ];
  static const _jours = [
    'lundi',
    'mardi',
    'mercredi',
    'jeudi',
    'vendredi',
    'samedi',
    'dimanche',
  ];

  // Un champ par jour, pré-rempli (modifiable)
  final Map<String, TextEditingController> _horaires = {
    for (final j in _jours)
      j: TextEditingController(text: j == 'dimanche' ? 'Fermé' : '08:00-18:00'),
  };

  @override
  void dispose() {
    for (final c in [
      _nom,
      _telephone,
      _ville,
      _quartier,
      _description,
      ..._horaires.values,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _obligatoire(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Champ obligatoire' : null;

  String? _horaireValide(String? v) {
    final t = v?.trim() ?? '';
    if (t == 'Fermé') return null;
    return RegExp(r'^\d{2}:\d{2}-\d{2}:\d{2}$').hasMatch(t)
        ? null
        : 'Format : 08:00-18:00 ou Fermé';
  }

  Future<void> _enregistrer() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _enregistrement = true);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      // API OpenStreetMap (service de D) : adresse vers coordonnées
      final position = await GeocodageService.coordonnees(
        _quartier.text.trim(),
        _ville.text.trim(),
      );
      if (position == null) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text(
              'Adresse introuvable sur la carte : vérifiez le quartier et la ville',
            ),
          ),
        );
        return;
      }
      final artisan = Artisan(
        id: '',
        nom: _nom.text.trim(),
        metier: _metier,
        telephone: _telephone.text.trim(),
        ville: _ville.text.trim(),
        quartier: _quartier.text.trim(),
        description: _description.text.trim(),
        latitude: position.latitude,
        longitude: position.longitude,
        horaires: {for (final j in _jours) j: _horaires[j]!.text.trim()},
      );
      await ArtisanRepository().ajouterArtisan(artisan);
      messenger.showSnackBar(
        SnackBar(content: Text('${artisan.nom} a été ajouté')),
      );
      navigator.pop();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Erreur : $e')));
    } finally {
      if (mounted) setState(() => _enregistrement = false);
    }
  }

  InputDecoration _deco(String label) =>
      InputDecoration(labelText: label, border: const OutlineInputBorder());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un artisan')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nom,
              decoration: _deco('Nom complet'),
              validator: _obligatoire,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _metier,
              decoration: _deco('Métier'),
              items: _metiers
                  .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                  .toList(),
              onChanged: (v) => setState(() => _metier = v!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _telephone,
              keyboardType: TextInputType.phone,
              decoration: _deco('Téléphone (ex : 0612345678)'),
              validator: (v) => RegExp(r'^0\d{9}$').hasMatch(v?.trim() ?? '')
                  ? null
                  : '10 chiffres, commençant par 0',
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _ville,
              decoration: _deco('Ville'),
              validator: _obligatoire,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _quartier,
              decoration: _deco('Quartier'),
              validator: _obligatoire,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _description,
              maxLines: 3,
              decoration: _deco('Services proposés'),
              validator: _obligatoire,
            ),
            const SizedBox(height: 20),
            Text('Horaires', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final j in _jours)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    SizedBox(
                      width: 90,
                      child: Text('${j[0].toUpperCase()}${j.substring(1)}'),
                    ),
                    Expanded(
                      child: TextFormField(
                        controller: _horaires[j],
                        decoration: const InputDecoration(
                          isDense: true,
                          border: OutlineInputBorder(),
                        ),
                        validator: _horaireValide,
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _enregistrement ? null : _enregistrer,
              icon: const Icon(Icons.save),
              label: Text(_enregistrement ? 'Enregistrement…' : 'Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}
