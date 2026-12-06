import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static final _auth = FirebaseAuth.instance;
  static final _users = FirebaseFirestore.instance.collection('users');

  // Identifiant du compte connecté (null si personne n'est connecté)
  static String? get uid => _auth.currentUser?.uid;

  // Prévient l'app à chaque connexion ou déconnexion
  static Stream<User?> get changements => _auth.authStateChanges();

  static Future<String> nomUtilisateur() async {
    final id = uid;
    if (id == null) return 'Anonyme';
    final doc = await _users.doc(id).get();
    return (doc.data()?['nom'] as String?) ?? (_auth.currentUser?.email ?? 'Anonyme');
  }

  static Future<bool> estAdmin() async {
    final id = uid;
    if (id == null) return false;
    final doc = await _users.doc(id).get();
    return doc.data()?['role'] == 'admin';
  }

  static Future<void> connexion(String email, String motDePasse) async {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: motDePasse,
    );
  }

  static Future<void> inscription(String nom, String email, String motDePasse) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: motDePasse,
    );
    // Tout nouveau compte est client ; un admin est désigné à la main par A
    await _users.doc(cred.user!.uid).set({
      'nom': nom.trim(),
      'email': email.trim(),
      'role': 'client',
    });
  }

  static Future<void> deconnexion() async {
    await _auth.signOut();
  }

  // Traduit les erreurs de Firebase en messages compréhensibles
  static String messageErreur(Object e) {
    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'invalid-email':
          return 'Adresse e-mail invalide.';
        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          return 'E-mail ou mot de passe incorrect.';
        case 'email-already-in-use':
          return 'Un compte existe déjà avec cet e-mail.';
        case 'weak-password':
          return 'Mot de passe trop faible (6 caractères minimum).';
        case 'too-many-requests':
          return 'Trop de tentatives. Réessayez dans quelques minutes.';
        case 'network-request-failed':
          return 'Pas de connexion internet.';
      }
      return 'Erreur : ${e.message}';
    }
    return 'Erreur : $e';
  }
}