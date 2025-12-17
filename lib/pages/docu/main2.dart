import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home:HomePage()
  ));
}

class HomePage extends StatefulWidget { 
  const HomePage({super.key});

  @override
  State<HomePage> createState(){
    return HomePageState();
  }

}

class HomePageState extends State<HomePage> {

  int counter = 0;
  @override
  Widget build(BuildContext context){
    return Scaffold( 
      appBar:AppBar( title: Text("Column"),elevation: 12),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("Exemple 21"),
          Text("Exemple 22"),
        ],)
      // Center(child: Text("Hello World $counter")),
      // floatingActionButton: FloatingActionButton(
      //   onPressed:(){
      //     setState(() {
      //       counter++;
      //     });
      //   },
      //   child: Icon(Icons.add),
      // ),  
    );
    }
}
