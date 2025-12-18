
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/statistics_manager.dart'; // Import du manager
import '../models/sleep_stats.dart'; // Import du modèle de résultat

class StatScreen extends StatefulWidget {
  const StatScreen({Key? key}) : super(key: key);

  @override
  State<StatScreen> createState() => _StatScreenState();
}

class _StatScreenState extends State<StatScreen> {
  // Cette fois, on attend un objet complet "SleepStats"
  late Future<SleepStats> _statsFuture;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  void _loadStats() {
    setState(() {
      // On appelle le Manager au lieu de la BDD directement
      _statsFuture = StatisticsManager.instance.generateStats();
    });
  }

  // Utilitaire pour afficher "7h 30m"
  String _formatDuration(Duration d) {
    if (d.inMinutes == 0) return "--";
    return "${d.inHours}h ${d.inMinutes.remainder(60)}m";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // SafeArea évite que le texte soit caché par l'encoche du téléphone
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Tableau de bord",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Le FutureBuilder gère l'attente des calculs
              Expanded(
                child: FutureBuilder<SleepStats>(
                  future: _statsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text("Erreur: ${snapshot.error}"));
                    } else if (!snapshot.hasData) {
                      return const Center(child: Text("Pas de données"));
                    } else {
                      // On a nos stats calculées 
                      final stats = snapshot.data!;
                      return ListView(
                        children: [
                          // 1. Carte Moyenne Globale
                          _buildStatCard(
                            "Moyenne Globale", 
                            _formatDuration(stats.globalAverage), 
                            Icons.pie_chart, 
                            Colors.blue
                          ),
                          
                          // 2. Carte Moyenne Hebdo
                          _buildStatCard(
                            "Moyenne 7 jours", 
                            _formatDuration(stats.weeklyAverage), 
                            Icons.calendar_view_week, 
                            Colors.orange
                          ),

                          // 3. Carte Meilleure Nuit
                          _buildBestNightCard(stats.bestNight),
                        ],
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget réutilisable pour les cartes simples
  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(color: Colors.grey)),
        trailing: Text(
          value,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
        ),
      ),
    );
  }

  // Widget spécifique pour la meilleure nuit (car il faut afficher la date aussi)
  Widget _buildBestNightCard(dynamic session) {
    if (session == null) return const SizedBox(); // Si vide, on affiche rien

    String date = DateFormat('dd/MM/yyyy').format(session.bedTime);
    String duration = _formatDuration(session.duration);

    return Card(
      elevation: 4,
      color: Colors.indigo, // Une couleur différente pour marquer le coup
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Row(
              children: [
                Icon(Icons.emoji_events, color: Colors.yellow, size: 30),
                SizedBox(width: 10),
                Text("Meilleure Nuit", style: TextStyle(color: Colors.white, fontSize: 18)),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              duration,
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            Text(
              "Enregistrée le $date",
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}