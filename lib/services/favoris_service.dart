import 'package:cloud_firestore/cloud_firestore.dart';
import 'auth_service.dart';

class FavorisService {
  // La liste de favoris du client connecté (null si personne n'est connecté)
  static CollectionReference<Map<String, dynamic>>? _col() {
    final uid = AuthService.uid;
    if (uid == null) return null;
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('favoris');
  }

  static Future<void> ajouter(String artisanId) async {
    await _col()?.doc(artisanId).set({'ajouteLe': Timestamp.now()});
  }

  static Future<void> retirer(String artisanId) async {
    await _col()?.doc(artisanId).delete();
  }

  // true / false, mis à jour en direct
  static Stream<bool> estFavori(String artisanId) {
    final col = _col();
    if (col == null) return Stream.value(false);
    return col.doc(artisanId).snapshots().map((d) => d.exists);
  }

  // Identifiants des artisans favoris, du plus récent au plus ancien
  static Stream<List<String>> ecouterFavoris() {
    final col = _col();
    if (col == null) return Stream.value(const []);
    return col
        .orderBy('ajouteLe', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => d.id).toList());
  }
}