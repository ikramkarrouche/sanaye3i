import 'package:firebase_auth/firebase_auth.dart';

// Fichier de B. Version provisoire : un faux utilisateur pour que C et D puissent tester.
class AuthService {
  static String? get uid => 'utilisateur-test';
  static Stream<User?> get changements => FirebaseAuth.instance.authStateChanges();
  static Future<String> nomUtilisateur() async => 'Testeur';
  static Future<bool> estAdmin() async => true;
  static Future<void> connexion(String email, String motDePasse) async {}
  static Future<void> inscription(String nom, String email, String motDePasse) async {}
  static Future<void> deconnexion() async {}
  static String messageErreur(Object e) => e.toString();
}
