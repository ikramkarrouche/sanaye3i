import 'package:flutter/material.dart';

class Horaires extends StatelessWidget {
  final Map<String, String> horaires;
  const Horaires({super.key, required this.horaires});

  static const _jours = [
    'lundi', 'mardi', 'mercredi', 'jeudi', 'vendredi', 'samedi', 'dimanche',
  ];

  // "08:30" → 510 minutes depuis minuit
  static int _minutes(String heure) {
    final p = heure.trim().split(':');
    return int.parse(p[0]) * 60 + int.parse(p[1]);
  }

  bool _estOuvert(DateTime maintenant) {
    final jour = _jours[maintenant.weekday - 1]; // lundi = 1
    final plage = horaires[jour];
    if (plage == null || !plage.contains('-')) return false; // "Fermé"
    try {
      final morceaux = plage.split('-');
      final m = maintenant.hour * 60 + maintenant.minute;
      return m >= _minutes(morceaux[0]) && m < _minutes(morceaux[1]);
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (horaires.isEmpty) return const Text('Horaires non renseignés');

    final maintenant = DateTime.now();
    final aujourdhui = _jours[maintenant.weekday - 1];
    final ouvert = _estOuvert(maintenant);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text('Horaires', style: theme.textTheme.titleMedium)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: ouvert ? Colors.green : Colors.grey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                ouvert ? 'Ouvert maintenant' : 'Fermé',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final jour in _jours)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              children: [
                SizedBox(
                  width: 100,
                  child: Text(
                    '${jour[0].toUpperCase()}${jour.substring(1)}',
                    style: TextStyle(
                      fontWeight: jour == aujourdhui ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
                Text(
                  (horaires[jour] ?? '—').replaceAll('-', ' – '),
                  style: TextStyle(
                    fontWeight: jour == aujourdhui ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}