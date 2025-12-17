import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget{
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState()=> _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>{
  @override 
  build(BuildContext context){
    return Scaffold(
      appBar: 
        AppBar(title: Text("SleepSaver"),elevation: 12),
      drawer: Drawer(),
      body:

        ElevatedButton(
          onPressed: (){
            Navigator.pushNamed(context, '/settings');
          },
           child: Text("Go To Settings")
           )
        // ElevatedButton(onPressed: (){
        //   Navigator.push(context,
        //   MaterialPageRoute(builder:  (context)=> MySettingsPage()));
        // }, child: Text("Go To Settings"))
    );
  }

}