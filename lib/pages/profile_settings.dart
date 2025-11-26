import 'package:flutter/material.dart';

class ProfileSettings extends StatefulWidget {
  const ProfileSettings({super.key});

  @override
  State<ProfileSettings> createState() => _ProfileSettingsState();
}

class _ProfileSettingsState extends State<ProfileSettings> {
  late String _currentPassword;
  late String _newPassword;
  late String _address;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paramètres du profil"),
        backgroundColor: Colors.blue,

      ),
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Image.asset("assets/images/minecraft.jpg", width: 460, height: 215)),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 20, 10, 10),
              child: TextFormField(
                obscureText: true,
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Mot de passe actuel"
                ),
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "Le mot de passe ne doit pas etre vide.";
                  }
                  if (value.length < 5) {
                    return "Le mot de passe doit contenir au moins 5 caractères.";
                  }
                  return null;
                },
                onSaved: (String? value) {
                  _currentPassword = value!;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: TextFormField(
                obscureText: true,
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Nouveau mot de passe"
                ),
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "Le nouveau mot de passe ne doit pas etre vide.";
                  }
                  if (value.length < 5) {
                    return "Le mot de passe doit contenir au moins 5 caractères.";
                  }
                  return null;
                },
                onSaved: (String? value) {
                  _newPassword = value!;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 20),
              child: TextFormField(
                maxLines: 4,
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Adresse de facturation"
                ),
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "L'adresse de facturation ne doit pas etre vide.";
                  }
                  if (value.length < 20) {
                    return "L'adresse doit contenir au moins 20 caractères.";
                  }
                  return null;
                },
                onSaved: (String? value) {
                  _address = value!;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              width: double.infinity,
              height: 56, // hauteur confortable
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,           // Bleu identique à l'AppBar
                  foregroundColor: Colors.white,          // Texte blanc
                  elevation: 6,
                  shadowColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16), // coins bien arrondis
                  ),
                ),
                child: const Text(
                  "Enregistrer",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    String message =
                        "Mot de passe actuel: $_currentPassword\n"
                        "Nouveau mot de passe: $_newPassword\n"
                        "Adresse de facturation: $_address";

                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text("Modifications enregistrées"),
                          content: Text(message),
                          actions: [
                            TextButton(
                              style: TextButton.styleFrom(foregroundColor: Colors.blue),
                              child: const Text("OK"),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}