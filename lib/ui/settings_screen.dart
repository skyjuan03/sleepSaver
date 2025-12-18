import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Variables d'état pour les interrupteurs (simulées pour l'instant)
  bool _notificationsEnabled = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paramètres"),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          // SECTION 1 : PRÉFÉRENCES
          _buildSectionHeader("Préférences"),
          SwitchListTile(
            title: const Text("Notifications"),
            subtitle: const Text("Rappel pour aller dormir"),
            secondary: const Icon(Icons.notifications_active),
            value: _notificationsEnabled,
            onChanged: (bool value) {
              setState(() {
                _notificationsEnabled = value;
                // Ici, plus tard, on sauvegardera ce choix
              });
            },
          ),
          SwitchListTile(
            title: const Text("Mode Sombre"),
            subtitle: const Text("Économiser la batterie"),
            secondary: const Icon(Icons.dark_mode),
            value: _darkMode,
            onChanged: (bool value) {
              setState(() {
                _darkMode = value;
                // Ici, plus tard, on changera le thème global
              });
            },
          ),

          const Divider(),

          // SECTION 2 : DONNÉES
          _buildSectionHeader("Données"),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text("Réinitialiser les données", style: TextStyle(color: Colors.red)),
            subtitle: const Text("Efface tout l'historique de sommeil"),
            onTap: () => _confirmDeleteAll(context),
          ),
          
          const Divider(),
          
          // SECTION 3 : INFO
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("Version de l'application"),
            trailing: const Text("1.0.0", style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }

  // Petit widget pour les titres de section
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  // Fenêtre de confirmation pour tout effacer
  void _confirmDeleteAll(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text("Êtes-vous sûr ?"),
          content: const Text("Toutes vos nuits enregistrées seront définitivement effacées."),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(ctx).pop(); // Ferme la modale
                await DatabaseHelper.instance.deleteAllSessions();
                
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Toutes les données ont été effacées.")),
                  );
                }
              },
              child: const Text("TOUT EFFACER", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}