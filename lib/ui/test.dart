import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu More Vert Demo',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Exemple More Vert'),
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) {
                // Action selon l'option choisie
                if (value == 'parametres') {
                  debugPrint("Paramètres sélectionnés");
                } else if (value == 'profil') {
                  debugPrint("Profil sélectionné");
                } else if (value == 'deconnexion') {
                  debugPrint("Déconnexion sélectionnée");
                }
              },
              itemBuilder: (BuildContext context) {
                return [
                  const PopupMenuItem(
                    value: 'parametres',
                    child: Text('Paramètres'),
                  ),
                  const PopupMenuItem(
                    value: 'profil',
                    child: Text('Profil'),
                  ),
                  const PopupMenuItem(
                    value: 'deconnexion',
                    child: Text('Déconnexion'),
                  ),
                ];
              },
            ),
          ],
        ),
        body: const Center(
          child: Text('Appuie sur les trois points en haut à droite'),
        ),
      ),
    );
  }
}
