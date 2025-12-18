import '../database/database_helper.dart';
import '../models/sleep_session.dart';
import '../models/sleep_stats.dart';

class StatisticsManager {
  // Pour être sûr d'utiliser toujours la même instance 
  static final StatisticsManager instance = StatisticsManager._init();
  StatisticsManager._init();

  // La fonction principale qui sera appelée par l'écran
  Future<SleepStats> generateStats() async {
    // On récupère TOUTES les données de la BD
    final List<SleepSession> sessions = await DatabaseHelper.instance.readAllSessions();

    // Si aucune donnée, on renvoie des stats vides (zéros)
    if (sessions.isEmpty) {
      return SleepStats(
        globalAverage: Duration.zero,
        weeklyAverage: Duration.zero,
        bestNight: null,
      );
    }

    // Calcul de la moyenne globale de sommeil
    Duration totalDuration = Duration.zero;
    for (var session in sessions) {
      totalDuration += session.duration;
    }
    // On divise le total des minutes par le nombre de sessions
    final int globalAvgMinutes = totalDuration.inMinutes ~/ sessions.length;


    // CALCUL De LA MOYENNE HEBDO (7 derniers jours) 
    final now = DateTime.now();
    // On garde uniquement les sessions qui ont moins de 7 jours
    final recentSessions = sessions.where((s) {
      final difference = now.difference(s.bedTime).inDays;
      return difference < 7;
    }).toList();

    Duration weeklyTotalDuration = Duration.zero;
    int weeklyAvgMinutes = 0;

    if (recentSessions.isNotEmpty) {
      for (var session in recentSessions) {
        weeklyTotalDuration += session.duration;
      }
      weeklyAvgMinutes = weeklyTotalDuration.inMinutes ~/ recentSessions.length;
    }


    //  CALCUL : MEILLEURE NUIT (La plus longue) 
    // On trie la liste du plus grand au plus petit et on prend le premier
    // (Ou on utilise reduce pour trouver le max)
    sessions.sort((a, b) => b.duration.compareTo(a.duration));
    final bestSession = sessions.first;


    // RETOUR DU PAQUET DE STATS
    return SleepStats(
      globalAverage: Duration(minutes: globalAvgMinutes),
      weeklyAverage: Duration(minutes: weeklyAvgMinutes),
      bestNight: bestSession,
    );
  }
}