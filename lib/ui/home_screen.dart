
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/database_helper.dart';
import '../models/sleep_session.dart';
import '../ui/stats.dart';
import '../ui/settings.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>  {

  int _currentIndex = 0;
  final GlobalKey<HistoryViewState> _historyKey = GlobalKey<HistoryViewState>();
  late List<Widget> _pages;
  @override
  void initState() {
    super.initState();
    // INITIALISATION DES PAGES
    // On doit le faire dans initState pour pouvoir utiliser _historyKey
    // ignore: unused_local_variable, no_leading_underscores_for_local_identifiers
    final List<Widget> _pages = [
      // On donne la clé à HistoryView
      HistoryView(key: _historyKey), 
      const StatScreen(),
      const SettingsScreen(),
    ];
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SleepSaver'),
        centerTitle: false ,
        actions: [
          // UTILISATION DU BOUTON
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Si on est sur l'onglet Accueil (index 0)
              if (_currentIndex == 0) {
                // On utilise la clé pour appeler la méthode publique de l'enfant
                setState(() {
                  _historyKey.currentState?.refreshSessions();
                
                // Petit message pour confirmer
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Liste rafraîchie !"), duration: Duration(milliseconds: 500))
                );
                });
                
              }
            },
          ),
        
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) {
                // Action selon l'option choisie
                if (value == 'parametres') {
                  Navigator.pushNamed(context, '/add');
                  ;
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
  ]
    ),    
      // C'est ici que la magie opère : on affiche la page correspondant à l'index
      body: _pages[_currentIndex],

      // Votre barre de navigation
      bottomNavigationBar: NavigationBar(
        // Indique à la barre quel bouton doit être allumé
        selectedIndex: _currentIndex, 
        
        // Fonction appelée quand on clique sur une icône
        onDestinationSelected: (int index) {
          setState(() {
            _currentIndex = index; // On met à jour l'index, ce qui change le body
          });
        },
        
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: "Accueil",
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart),
            label: "Stats",
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: "Paramètres",
          ),
        ],
      ),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              onPressed: () async {
                // On attend que l'utilisateur revienne de l'écran d'ajout
                final result = await Navigator.pushNamed(context, '/add');

                // Si l'utilisateur a bien ajouté une session (result == true)
                if (result == true) {
                  // C'EST ICI LE SECRET : On utilise la clé pour forcer le rechargement !
                  // Le ?. évite le crash si la vue n'est pas chargée
                  _historyKey.currentState?.refreshSessions();
                  
                  // Optionnel : un petit message de succès
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Nouvelle nuit ajoutée !")),
                  );
                }
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
  
}

// NOUVEAU WIDGET : VUE HISTORIQUE
// J'ai déplacé toute votre logique de FutureBuilder ici pour alléger le code principal
class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => HistoryViewState();
}

class HistoryViewState extends State<HistoryView> {
  late Future<List<SleepSession>> _sessionsList;

  @override
  void initState() {
    super.initState();
    refreshSessions();
  }

  void refreshSessions() {
    setState(() {
      _sessionsList = DatabaseHelper.instance.readAllSessions();
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SleepSession>>(
      future: _sessionsList,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Erreur : ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Text(
              "Aucun sommeil enregistré.\nAppuyez sur + pour commencer.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        } else {
          final sessions = snapshot.data!;
          return ListView.builder(
            itemCount: sessions.length,
            itemBuilder: (context, index) {
              final session = sessions[index];
              return _buildSessionCard(session);
            },
          );
        }
      },
    );
  }

Widget _buildSessionCard(SleepSession session) {
    String dateFormatted = DateFormat('dd/MM/yyyy').format(session.bedTime);
    String bedTimeFormatted = DateFormat('HH:mm').format(session.bedTime);
    String wakeTimeFormatted = DateFormat('HH:mm').format(session.wakeTime);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: const Icon(Icons.bed, color: Colors.blue),
        title: Text("Nuit du $dateFormatted"),
        subtitle: Text("$bedTimeFormatted - $wakeTimeFormatted"),
        
        // Ajout du bouton supprimer dans le le trailing
        trailing: Row(
          mainAxisSize: MainAxisSize.min, // Important : prend juste la place nécessaire
          children: [
            // 1. La durée de sommeil
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "${session.duration.inHours}h ${session.duration.inMinutes.remainder(60)}m",
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
              ),
            ),
            
            const SizedBox(width: 8), // Un peu d'espace
            
            // 2. Le bouton poubelle
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.redAccent),
              onPressed: () {
                // Au clic, on lance la confirmation
                _confirmDelete(session.id!); 
              },
            ),
          ],
        ),
      ),
    );
  }

  // Petite fonction pour afficher la fenêtre de confirmation
  void _confirmDelete(int sessionId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Supprimer cette nuit ?"),
          content: const Text("Cette action est irréversible et affectera vos statistiques."),
          actions: [
            TextButton(
              child: const Text("Annuler"),
              onPressed: () {
                Navigator.of(context).pop(); // Ferme la fenêtre
              },
            ),
            TextButton(
              child: const Text("Supprimer", style: TextStyle(color: Colors.red)),
              onPressed: () async {
                // 1. On ferme d'abord la fenêtre de dialogue
                Navigator.of(context).pop();
                
                // 2. On supprime dans la BDD
                await DatabaseHelper.instance.deleteSession(sessionId);
                
                // 3. On rafraîchit la liste pour que la carte disparaisse
                refreshSessions(); 
                
                // 4. Message de confirmation
                // ignore: use_build_context_synchronously
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Session supprimée')),
                );
              },
            ),
          ],
        );
      },
    );
  }
}  