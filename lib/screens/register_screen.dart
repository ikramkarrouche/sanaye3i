import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/identite_marque.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _email = TextEditingController();
  final _motDePasse = TextEditingController();
  final _confirmation = TextEditingController();
  bool _chargement = false;
  String? _erreur;

  @override
  void dispose() {
    _nom.dispose();
    _email.dispose();
    _motDePasse.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  Future<void> _creerCompte() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _chargement = true;
      _erreur = null;
    });
    try {
      await AuthService.inscription(_nom.text, _email.text, _motDePasse.text);
      // Le compte est créé et connecté : on revient, AuthGate affiche l'accueil
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) setState(() => _erreur = AuthService.messageErreur(e));
    } finally {
      if (mounted) setState(() => _chargement = false);
    }
  }

  InputDecoration _deco(String label, IconData icone) => InputDecoration(
    labelText: label,
    prefixIcon: Icon(icone),
    border: const OutlineInputBorder(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer mon compte')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 24),
              child: IdentiteMarque(tailleLogo: 88),
            ),
            Text(
              'Créez votre compte',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: const Color(0xFF0A2148),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Rejoignez Sanaye3i et trouvez facilement un professionnel.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: const Color(0xFF607487)),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _nom,
              decoration: _deco('Nom complet', Icons.person),
              validator: (v) => (v == null || v.trim().length < 2)
                  ? 'Entrez votre nom'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: _deco('E-mail', Icons.email),
              validator: (v) =>
                  (v == null || !RegExp(r'^\S+@\S+\.\S+$').hasMatch(v.trim()))
                  ? 'E-mail invalide'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _motDePasse,
              obscureText: true,
              decoration: _deco(
                'Mot de passe (6 caractères minimum)',
                Icons.lock,
              ),
              validator: (v) =>
                  (v == null || v.length < 6) ? 'Au moins 6 caractères' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _confirmation,
              obscureText: true,
              decoration: _deco(
                'Confirmer le mot de passe',
                Icons.lock_outline,
              ),
              validator: (v) => v != _motDePasse.text
                  ? 'Les mots de passe ne correspondent pas'
                  : null,
            ),
            if (_erreur != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  _erreur!,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _chargement ? null : _creerCompte,
              child: _chargement
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Créer mon compte'),
            ),
            const SizedBox(height: 8),
            const Text(
              'Les comptes créés ici sont des comptes client.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
