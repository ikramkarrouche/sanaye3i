import 'package:cloud_firestore/cloud_firestore.dart';
import 'auth_service.dart';

class Avis {
  final String uid;
  final String auteur;
  final int note;
  final String commentaire;
  final DateTime? date;

  const Avis({
    required this.uid,
    required this.auteur,
    required this.note,
    required this.commentaire,
    this.date,
  });

  factory Avis.fromMap(Map<String, dynamic> m) {
    return Avis(
      uid: m['uid'] ?? '',
      auteur: m['auteur'] ?? 'Anonyme',
      note: (m['note'] as num?)?.toInt() ?? 0,
      commentaire: m['commentaire'] ?? '',
      date: (m['date'] as Timestamp?)?.toDate(),
    );
  }
}

class AvisService {
  static CollectionReference<Map<String, dynamic>> _col(String artisanId) {
    return FirebaseFirestore.instance
        .collection('artisans')
        .doc(artisanId)
        .collection('avis');
  }

  // Liste des avis, du plus récent au plus ancien, mise à jour en direct
  static Stream<List<Avis>> ecouterAvis(String artisanId) {
    return _col(artisanId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => Avis.fromMap(d.data())).toList());
  }

  // Crée ou remplace l'avis du client connecté (un seul avis par client)
  static Future<void> enregistrerAvis(String artisanId, int note, String commentaire) async {
    final id = AuthService.uid;
    if (id == null) throw Exception('Vous devez être connecté');
    final auteur = await AuthService.nomUtilisateur();
    await _col(artisanId).doc(id).set({
      'uid': id,
      'auteur': auteur,
      'note': note,
      'commentaire': commentaire.trim(),
      'date': Timestamp.now(),
    });
  }

  static double moyenne(List<Avis> avis) {
    if (avis.isEmpty) return 0;
    final total = avis.map((a) => a.note).reduce((a, b) => a + b);
    return total / avis.length;
  }

  // 4.333 → "4,3"
  static String format(double note) => note.toStringAsFixed(1).replaceAll('.', ',');
}