import 'package:flutter/material.dart';
import '../services/avis_service.dart';
import 'etoiles.dart';

class NoteMoyenne extends StatefulWidget {
  final String artisanId;
  const NoteMoyenne({super.key, required this.artisanId});

  @override
  State<NoteMoyenne> createState() => _NoteMoyenneState();
}

class _NoteMoyenneState extends State<NoteMoyenne> {
  late final Stream<List<Avis>> _flux;

  @override
  void initState() {
    super.initState();
    // Le flux est créé une seule fois, pas à chaque affichage
    _flux = AvisService.ecouterAvis(widget.artisanId);
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall;
    return StreamBuilder<List<Avis>>(
      stream: _flux,
      builder: (context, snapshot) {
        final avis = snapshot.data ?? [];
        if (avis.isEmpty) return Text('Aucun avis', style: style);
        final moyenne = AvisService.moyenne(avis);
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Etoiles(note: moyenne, taille: 16),
            const SizedBox(width: 4),
            Text('${AvisService.format(moyenne)} (${avis.length} avis)', style: style),
          ],
        );
      },
    );
  }
}