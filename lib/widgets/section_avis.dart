import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/avis_service.dart';
import 'etoiles.dart';

class SectionAvis extends StatefulWidget {
  final String artisanId;
  const SectionAvis({super.key, required this.artisanId});

  @override
  State<SectionAvis> createState() => _SectionAvisState();
}

class _SectionAvisState extends State<SectionAvis> {
  late final Stream<List<Avis>> _flux;

  @override
  void initState() {
    super.initState();
    _flux = AvisService.ecouterAvis(widget.artisanId);
  }

  String _date(DateTime? d) {
    if (d == null) return '';
    final jour = d.day.toString().padLeft(2, '0');
    final mois = d.month.toString().padLeft(2, '0');
    return '$jour/$mois/${d.year}';
  }

  Future<void> _ouvrirFormulaire(Avis? monAvis) async {
    int note = monAvis?.note ?? 0;
    final commentaire = TextEditingController(text: monAvis?.commentaire ?? '');

    final envoyer = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(monAvis == null ? 'Laisser un avis' : 'Modifier mon avis'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Touchez les étoiles pour noter'),
              const SizedBox(height: 8),
              Etoiles(
                note: note.toDouble(),
                taille: 36,
                onChoix: (n) => setDialogState(() => note = n),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: commentaire,
                maxLines: 3,
                maxLength: 300,
                decoration: const InputDecoration(
                  hintText: 'Votre commentaire (facultatif)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: note == 0 ? null : () => Navigator.pop(ctx, true),
              child: const Text('Envoyer'),
            ),
          ],
        ),
      ),
    );

    if (envoyer != true || !mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await AvisService.enregistrerAvis(widget.artisanId, note, commentaire.text);
      messenger.showSnackBar(const SnackBar(content: Text('Merci pour votre avis !')));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Erreur : $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return StreamBuilder<List<Avis>>(
      stream: _flux,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('Erreur de chargement des avis : ${snapshot.error}');
        }
        final avis = snapshot.data ?? [];
        final mes = avis.where((a) => a.uid == AuthService.uid);
        final monAvis = mes.isEmpty ? null : mes.first;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('Avis des clients (${avis.length})',
                      style: theme.textTheme.titleMedium),
                ),
                TextButton.icon(
                  onPressed: () => _ouvrirFormulaire(monAvis),
                  icon: Icon(monAvis == null ? Icons.rate_review : Icons.edit),
                  label: Text(monAvis == null ? 'Laisser un avis' : 'Modifier mon avis'),
                ),
              ],
            ),
            if (avis.isNotEmpty)
              Row(
                children: [
                  Etoiles(note: AvisService.moyenne(avis), taille: 24),
                  const SizedBox(width: 8),
                  Text('${AvisService.format(AvisService.moyenne(avis))} sur 5'),
                ],
              ),
            const SizedBox(height: 8),
            if (avis.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text('Aucun avis pour le moment. Soyez le premier !'),
              ),
            for (final a in avis)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(a.auteur,
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          Text(_date(a.date), style: theme.textTheme.bodySmall),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Etoiles(note: a.note.toDouble(), taille: 16),
                      if (a.commentaire.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(a.commentaire),
                        ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}