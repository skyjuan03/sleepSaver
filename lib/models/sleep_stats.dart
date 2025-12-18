import 'sleep_session.dart';

class SleepStats {
  final Duration globalAverage; // Moyenne globale
  final Duration weeklyAverage; // Moyenne des 7 derniers jours
  final SleepSession? bestNight; // La meilleure nuit (peut être nulle si vide)

  SleepStats({
    required this.globalAverage,
    required this.weeklyAverage,
    this.bestNight,
  });
}