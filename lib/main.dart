
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:semana4/classContadorProvider.dart';
import 'package:semana4/menu.dart';

void main(){
  //runApp(MyApp());  // ejecutando de la forma normal

  // cuando hay privider se ejecuta asi
  runApp(
    ChangeNotifierProvider(
      create: (context) => Classcontadorprovider(),
      child: MyApp(),
    )
  );

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Estados'),
        ),
        body: Menu(),
      ),
    );
  }
}

