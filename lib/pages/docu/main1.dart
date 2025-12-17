import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.green),
    home: HomePage(),
    debugShowCheckedModeBanner: false,

  ));
}

class HomePage extends StatefulWidget { 
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
} 

class HomePageState extends State<HomePage>{
  int count = 0;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar( 
        title: Text("SleepSaver 3"),
        elevation: 12,
        actions: [
          IconButton(
            onPressed: (){},
            icon: Icon(Icons.search)
            ),
          IconButton(
            onPressed: (){},
            icon: Icon(Icons.more_vert)
            ),
        ],
        ),
        drawer: Drawer(       
          child: ListView(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.green,
                ),
                child: Text("Menu"),
              ),
              ListTile(
                leading: Icon(Icons.account_box),
                title: Text("Profil"),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.add_chart),
                title: Text("Statistics"),
                onTap: (){},
              )
              ,
              ListTile(
                leading: Icon(Icons.settings),
                title: Text("Settings"),
                onTap: (){},
              ),
              ListTile(
                leading: Icon(Icons.help),
                title: Text("Help"),
                onTap: (){},
              ),
              
              
            
            ]

          ),
        ),

    
      );
  }
}