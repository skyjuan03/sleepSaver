
import 'package:flutter/material.dart';
import 'ui/home_screen.dart';
import 'ui/add_session_screen.dart';
import 'ui/settings_screen.dart';
import 'ui/about_screen.dart';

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
        useMaterial3: true, 

      ),
      
      initialRoute: '/',
      routes:{
        '/': (context) => const HomeScreen(),
        '/add': (context) => const AddSessionScreen(),
        '/settings_screen': (context) => const SettingsScreen(),
        '/about_screen': (context) => const AboutScreen(),
        
      },
    );
  }
}