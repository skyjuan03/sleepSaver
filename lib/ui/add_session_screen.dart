import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Pour formater l'affichage des dates
import '../models/sleep_session.dart';
import '../database/database_helper.dart';

class AddSessionScreen extends StatefulWidget {
  const AddSessionScreen({Key? key}) : super(key: key);

  @override
  State<AddSessionScreen> createState() => _AddSessionScreenState();
}

class _AddSessionScreenState extends State<AddSessionScreen> {
  // Variables d'état pour stocker les choix de l'utilisateur
  // Par défaut, on initialise :
  // - Coucher : Hier à 22h00
  // - Réveil : Aujourd'hui à 07h00
  late DateTime _bedTime;
  late DateTime _wakeTime;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    // On calcule "hier" pour le coucher par défaut
    final yesterday = now.subtract(const Duration(days: 1));
    
    // On fixe les heures par défaut (propre et net)
    _bedTime = DateTime(yesterday.year, yesterday.month, yesterday.day, 22, 0);
    _wakeTime = DateTime(now.year, now.month, now.day, 7, 0);
  }

  // Fonction utilitaire pour choisir Date ET Heure
  // C'est une fonction "asynchrone" car on attend que l'utilisateur clique sur OK
  Future<void> _pickDateTime(bool isBedTime) async {
    final initialDate = isBedTime ? _bedTime : _wakeTime;

    // 1. Ouvrir le calendrier (Date)
    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );

    if (date == null) return; // Si l'utilisateur annule, on arrête tout

    // 2. Ouvrir l'horloge (Heure)
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initialDate),
    );

    if (time == null) return; // Si l'utilisateur annule, on arrête tout

    // 3. Combiner Date + Heure et mettre à jour l'écran
    setState(() {
      final newDateTime = DateTime(
        date.year, date.month, date.day, 
        time.hour, time.minute
      );

      if (isBedTime) {
        _bedTime = newDateTime;
      } else {
        _wakeTime = newDateTime;
      }
    });
  }

  // Fonction pour sauvegarder dans la Base de Données
  void _saveSession() async {
    // Validation simple : on ne peut pas se réveiller avant de s'être couché !
    if (_wakeTime.isBefore(_bedTime)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("L'heure de réveil doit être après le coucher !")),
      );
      return;
    }

    // Création de l'objet
    final session = SleepSession(
      bedTime: _bedTime,
      wakeTime: _wakeTime,
    );

    // Enregistrement via notre DatabaseHelper
    await DatabaseHelper.instance.createSession(session);

    // Retour à l'écran précédent (Home)
    // On renvoie "true" pour dire "j'ai ajouté quelque chose, recharge la liste !"
    if (mounted) {
      Navigator.pop(context, true); 
    }
  }

  @override
  Widget build(BuildContext context) {
    // Calcul dynamique de la durée pour l'afficher à l'utilisateur
    final duration = _wakeTime.difference(_bedTime);
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);

    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter un sommeil")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Ligne pour l'heure de coucher
            _buildDateTile(
              title: "Heure de coucher",
              dateTime: _bedTime,
              icon: Icons.bedtime,
              onTap: () => _pickDateTime(true),
            ),
            const SizedBox(height: 20),
            
            // Ligne pour l'heure de réveil
            _buildDateTile(
              title: "Heure de réveil",
              dateTime: _wakeTime,
              icon: Icons.wb_sunny,
              onTap: () => _pickDateTime(false),
            ),
            
            const SizedBox(height: 40),

            // Affichage de la durée estimée (Feedback immédiat)
            Text(
              "Durée estimée : ${hours}h ${minutes}m",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue),
            ),

            const Spacer(), // Pousse le bouton vers le bas

            // Bouton Enregistrer
            SizedBox(
              width: double.infinity, // Prend toute la largeur
              child: ElevatedButton(
                onPressed: _saveSession,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text("Enregistrer"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Un petit widget personnalisé pour éviter de répéter le code des lignes (Tiles)
  Widget _buildDateTile({
    required String title,
    required DateTime dateTime,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, size: 30, color: Colors.blueGrey),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 5),
                Text(
                  DateFormat('dd/MM/yyyy HH:mm').format(dateTime),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}