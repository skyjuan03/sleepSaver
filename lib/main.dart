
// import 'package:flutter/material.dart';
// void main(){
//   runApp(MyApp());
// }
// class MyApp extends StatelessWidget{
//   const MyApp({super.key});
//   @override 
//   Widget build(BuildContext context){
//     return MaterialApp(
//       theme: ThemeData(colorSchemeSeed: Colors.green),
//       debugShowCheckedModeBanner: false,
      
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'ui/home_screen.dart'; // Importez votre nouvel écran
import 'ui/add_session_screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sleep Saver',
      debugShowCheckedModeBanner: false,
      
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        //primarySwatch: Colors.blue,
        // Active Material 3 pour un look plus moderne
        useMaterial3: true, 

      ),
      // On définit l'écran d'accueil ici
      initialRoute: '/',
      routes:{
        '/': (context) => const HomeScreen(),
        '/add': (context) => const AddSessionScreen(),
      //home : HomeScreen();
      },
      //home: const HomeScreen(),
    );
  }
}