import 'package:flutter/material.dart';
import 'package:sleepsaver/pages/docu/home_page.dart';
import 'package:sleepsaver/pages/docu/settings_page.dart';
void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override 
  Widget build(BuildContext context){
    return MaterialApp(
      //home: MyHomePage(),
      theme: ThemeData(colorSchemeSeed: Colors.green),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => MyHomePage(),
        '/settings': (context) => MySettingsPage(),
      }
    );
  }
}

