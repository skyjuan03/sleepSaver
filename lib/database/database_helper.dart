import 'package:sqflite/sqflite.dart'; // Le paquet pour gérer SQLite
import 'package:path/path.dart'; // Le paquet pour trouver le chemin des fichiers sur le téléphone
import '../models/sleep_session.dart'; // On importe notre modèle créé juste avant

class DatabaseHelper {
  // 1. Le Singleton (Patron de conception)
  // Cela garantit qu'il n'y a qu'une seule instance de la base de données ouverte
  // à la fois. C'est comme avoir un seul bibliothécaire pour gérer les livres.
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // 2. Accès à la base de données
  // Si la base est déjà ouverte, on la renvoie. Sinon, on l'initialise.
  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('sleep_saver.db');
    return _database!;
  }

  // 3. Initialisation et Création
  Future<Database> _initDB(String filePath) async {
    // On récupère le dossier de stockage standard de l'application (Android ou iOS)
    final dbPath = await getDatabasesPath();
    // On crée le chemin complet : .../sleep_saver.db
    final path = join(dbPath, filePath);

    // On ouvre la base. Si elle n'existe pas, la fonction _createDB est appelée.
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // 4. Création de la table (Schéma)
  // C'est ici qu'on utilise le SQL pour définir les colonnes.
  Future _createDB(Database db, int version) async {
    // On définit le type des colonnes :
    // id -> Entier qui s'incrémente tout seul (1, 2, 3...)
    // bedTime -> Texte (format ISO8601)
    // wakeTime -> Texte (format ISO8601)
    // durationMinutes -> Entier
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';

    await db.execute('''
      CREATE TABLE sleep_sessions ( 
        id $idType, 
        bedTime $textType,
        wakeTime $textType,
        durationMinutes $intType
      )
    ''');
  }

  // 5. Opérations CRUD (Create, Read, Update, Delete)

  // AJOUTER une session (Create)
  Future<int> createSession(SleepSession session) async {
    final db = await instance.database;
    // On utilise toMap() que nous avons écrit dans le modèle !
    // db.insert renvoie l'ID de la nouvelle ligne insérée.
    return await db.insert('sleep_sessions', session.toMap());
  }

  // LIRE toutes les sessions (Read)
  // Utile pour afficher l'historique et les stats [cite: 13]
  Future<List<SleepSession>> readAllSessions() async {
    final db = await instance.database;

    // On demande à la DB de nous donner toutes les lignes, triées par date (la plus récente en premier)
    final result = await db.query('sleep_sessions', orderBy: 'bedTime DESC');

    // On transforme la liste de "Maps" (données brutes) en liste d'objets "SleepSession"
    return result.map((json) => SleepSession.fromMap(json)).toList();
  }
  
  // Supprimer une session (optionnel mais utile pour le développement)
  Future<int> deleteSession(int id) async {
    final db = await instance.database;
    return await db.delete(
      'sleep_sessions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}