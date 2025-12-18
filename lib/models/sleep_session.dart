class SleepSession {
  // attributs sont les colonne de la table sqlite
  
  // L'identifiant unique de la session dans la base de données. 
  // Le '?' signifie qu'il peut être nul (car lors de la création, il n'a pas encore d'ID).
  final int? id; 
  
  // L'heure de coucher 
  final DateTime bedTime; 
  
  // L'heure de réveil 
  final DateTime wakeTime; 

  // Le Constructeur (Pour créer un nouvel objet SleepSession)
  SleepSession({
    this.id,
    required this.bedTime,
    required this.wakeTime,
  });

  // Calcul de la durée (Logique métier simple)
  // Plutôt que de stocker la durée, on la calcule à la volée.
  // Cela répond au besoin d'estimer la durée à partir des données saisies.
  Duration get duration {
    return wakeTime.difference(bedTime);
  }

  // Conversion pour la Base de Données (Sérialisation)
  // SQLite ne comprend pas les objets Dart complexes, il veut des nombres et du texte.
  // Cette fonction transforme notre objet en une "Map" (un dictionnaire).
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      // On stocke les dates sous forme de texte 
      'bedTime': bedTime.toIso8601String(),
      'wakeTime': wakeTime.toIso8601String(),
      // On peut aussi stocker la durée en minutes pour faciliter les stats plus tard
      'durationMinutes': duration.inMinutes, 
    };
  }

   /* Création depuis la Base de Données (Désérialisation)
   Cette fonction fait l'inverse : elle prend les données brutes de SQLite
   et recrée un objet SleepSession utilisable dans l'app.

   */
  factory SleepSession.fromMap(Map<String, dynamic> map) {
    return SleepSession(
      id: map['id'],
      // On reconvertit le texte en DateTime
      bedTime: DateTime.parse(map['bedTime']),
      wakeTime: DateTime.parse(map['wakeTime']),
    );
  }
}