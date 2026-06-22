import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String role = 'artisan';

  bool acceptedTerms = false;

  Future<void> register() async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text.trim(),
          );

      final user = credential.user!;

      // 1. Création Firestore
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'fullName': _fullNameController.text.trim(),
        'phone': _phoneController.text.trim(),
        'email': _emailController.text.trim(),
        'role': role,

        'country': 'Algeria',
        'region': '',
        'city': '',

        'description': '',
        'profileImage': '',

        'publicationsCount': 0,
        'subscriptionActive': false,
        'isBlocked': false,
        'isProfileCompleted': false,

        'createdAt': Timestamp.now(),

        // 👇 important pour plus tard
        'acceptedTerms': acceptedTerms,
        'emailVerified': false,
      });

      // 2. Envoi email verification
      await user.sendEmailVerification();

      // 3. Déconnexion immédiate (IMPORTANT)
      await FirebaseAuth.instance.signOut();

      if (!mounted) return;

      // 4. Message utilisateur clair
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Compte créé ! Vérifiez votre email avant de vous connecter.",
          ),
        ),
      );

      // 5. Reset formulaire (optionnel mais propre)
      _fullNameController.clear();
      _phoneController.clear();
      _emailController.clear();
      _passwordController.clear();

      setState(() {
        role = 'artisan';
        acceptedTerms = false;
      });
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message ?? 'Erreur')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inscription')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _fullNameController,
              decoration: const InputDecoration(labelText: 'Nom complet'),
            ),

            SizedBox(height: 12),

            TextField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: 'Téléphone'),
            ),

            SizedBox(height: 12),

            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),

            SizedBox(height: 12),

            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Mot de passe'),
            ),
            RadioListTile(
              title: const Text('Artisane'),
              value: 'artisan',
              groupValue: role,
              onChanged: (value) {
                setState(() {
                  role = value!;
                });
              },
            ),

            RadioListTile(
              title: const Text('Cliente'),
              value: 'client',
              groupValue: role,
              onChanged: (value) {
                setState(() {
                  role = value!;
                });
              },
            ),

            SizedBox(height: 20),

            CheckboxListTile(
              value: acceptedTerms,
              onChanged: (value) {
                setState(() {
                  acceptedTerms = value ?? false;
                });
              },
              title: const Text(
                "J'accepte la politique de confidentialité et les conditions d'utilisation",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: acceptedTerms ? register : null,
              child: const Text('Créer un compte'),
            ),
          ],
        ),
      ),
    );
  }
}
