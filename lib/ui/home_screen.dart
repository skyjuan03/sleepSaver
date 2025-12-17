

// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart'; // Pour formater les dates (ex: "Lundi 12 Oct")
// import '../database/database_helper.dart'; // Notre accès BDD
// import '../models/sleep_session.dart'; // Notre modèle de données
// import '../ui/stats.dart';
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({Key? key}) : super(key: key);

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   // Cette variable contiendra la liste de nos sessions récupérées
//   // Initialement, c'est un "Future" (une promesse de liste)
//   late Future<List<SleepSession>> _sessionsList;

//   //Une list pour les pages de la navigation
//   List pages = [
//      HomeScreen(),
//      StatScreen(),
//   ];
//   int pagesIndex = 0;
//   @override
//   void initState() {
//     super.initState();
//     // Au démarrage de l'écran, on lance la récupération des données
//     _refreshSessions();
//   }

//   // Fonction pour recharger les données depuis la base de données
//   void _refreshSessions() {
//     setState(() {
//       _sessionsList = DatabaseHelper.instance.readAllSessions();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
      
//       appBar: AppBar(
//         title: const Text('SleepSaver' ),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.more_vert),
//             onPressed: () {
//               //_refreshSessions();
//             },
//           ),
//         ],
//       ),
//       //drawer: Drawer()
      
//       // FutureBuilder : Le widget qui gère l'attente des données
      
//       body : FutureBuilder<List<SleepSession>>(
//         future: _sessionsList,
//         builder: (context, snapshot) {
//           // CAS 1 : On charge les données (Sablier)
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } 
//           // CAS 2 : Erreur
//           else if (snapshot.hasError) {
//             return Center(child: Text("Erreur : ${snapshot.error}"));
//           } 
//           // CAS 3 : On a les données, mais la liste est vide
//           else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return const Center(
//               child: Text(
//                 "Aucun sommeil enregistré.\nAppuyez sur + pour commencer.",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 16, color: Colors.grey),
//               ),
//             );
//           } 
//           // CAS 4 : Succès ! On affiche la liste
//           else {
//             final sessions = snapshot.data!;
            
//             return ListView.builder(
//               itemCount: sessions.length,
//               itemBuilder: (context, index) {
//                 final session = sessions[index];
//                 return _buildSessionCard(session);
//               },
//             );
//           }
//         },
//       ),
      

//       // Le bouton flottant (+) pour ajouter une session plus tard
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           // Navigation : On va vers l'écran d'ajout (AddSessionScreen)
//           // "await" signifie qu'on attend que l'utilisateur revienne de cet écran

//           final result = await Navigator.pushNamed(context, '/add');
//           // final result = await Navigator.push(
//           //   context,
//           //   MaterialPageRoute(builder: (context) => const AddSessionScreen()),
//           // );

//           // Si l'utilisateur a enregistré (result == true), on recharge la liste !
//           if (result == true) {
//             _refreshSessions();
//           }
//         },
//         child: const Icon(Icons.add),
//       ),
      
//       bottomNavigationBar: NavigationBar(
//         destinations: [
//           NavigationDestination(
//             icon:Icon(Icons.home),
//             label:"Home"
//             ),
//           NavigationDestination(
//             icon:Icon(Icons.bar_chart),
//             label:"Stats",
            
//             ),

//         ]
//       ), 
//       );
//   }

//   // Une petite fonction pour dessiner une carte (Card) pour chaque session
//   // Cela rend le code principal plus lisible
//   Widget _buildSessionCard(SleepSession session) {
//     // Formatage de la date (ex: 15/01/2023)
//     String dateFormatted = DateFormat('dd/MM/yyyy').format(session.bedTime);
//     // Formatage de l'heure (ex: 23:00)
//     String bedTimeFormatted = DateFormat('HH:mm').format(session.bedTime);
//     String wakeTimeFormatted = DateFormat('HH:mm').format(session.wakeTime);

//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//       child: ListTile(
//         leading: const Icon(Icons.bed, color: Colors.blue),
//         title: Text("Nuit du $dateFormatted"),
//         subtitle: Text("Coucher: $bedTimeFormatted - Réveil: $wakeTimeFormatted"),
//         trailing: Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: Colors.blue.withValues(alpha: 30),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Text(
//             "${session.duration.inHours}h ${session.duration.inMinutes.remainder(60)}m",
//             style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/database_helper.dart';
import '../models/sleep_session.dart';
import '../ui/stats.dart';
import '../ui/settings.dart';
// ÉCRAN PRINCIPAL (Le Cadre)
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>  {

  //GlobalKey<_HistoryViewState> historyKey = GlobalKey<_HistoryViewState>();
  // L'index de la page active (0 = Accueil/Historique, 1 = Stats)
  int _currentIndex = 0;

  // La liste des pages à afficher
  // Note : On retire HomeScreen() de cette liste pour éviter une boucle infinie.
  // On y met le nouveau widget HistoryView() et votre StatScreen().
  final List<Widget> _pages = [
    const HistoryView(), // Page 0
    const StatsScreen(),  // Page 1
    const SettingsScreen(), // Page 2
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SleepSaver'),
        centerTitle: false ,
        actions: [
            IconButton (icon: const Icon(Icons.refresh, ), onPressed: () {
              setState(() {

                // Le setState ici va forcer le rebuild de HomeScreen,
                //historyKey.currentState?._refreshSessions();
                // ce qui rafraichira aussi HistoryView.
              });
            },),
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
          ],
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

      
      // Le bouton + n'apparait que si on est sur la page d'accueil (index 0)
      floatingActionButton: _currentIndex == 0 
          ? FloatingActionButton(
              onPressed: () async {
                 final result = await Navigator.pushNamed(context, '/add');
                // Si on a ajouté une session, on veut rafraichir la liste.
                // Comme la liste est maintenant dans HistoryView, 
                // on gérera le rafraichissement autrement (voir ci-dessous)
                // ou on force un rebuild complet avec setState.
                setState(() {}); 
              },
              child: const Icon(Icons.add),
            )
          : null, // Pas de bouton sur la page stats
    );
  }
  
}

// NOUVEAU WIDGET : VUE HISTORIQUE
// J'ai déplacé toute votre logique de FutureBuilder ici pour alléger le code principal
class HistoryView extends StatefulWidget {
  const HistoryView({Key? key}) : super(key: key);

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  late Future<List<SleepSession>> _sessionsList;

  @override
  void initState() {
    super.initState();
    _refreshSessions();
  }

  // Cette méthode est publique pour qu'on puisse l'appeler si besoin, 
  // mais le setState du parent (HomeScreen) va souvent suffire à recharger ce widget.
  void _refreshSessions() {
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
        trailing: Text(
          "${session.duration.inHours}h ${session.duration.inMinutes.remainder(60)}m",
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
        ),
      ),
    );
  }
}