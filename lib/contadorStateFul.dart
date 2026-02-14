

// snippet para statelessWidget es stl
// snippet para statefulWidget es stf

import 'package:flutter/material.dart';

class Contador extends StatefulWidget {
  const Contador({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int contador = 0;

  void incrementar(){
    
    setState(() {
      contador++;
    });

  }

    void decrementar(){
    
    setState(() {
      contador--;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contador'),
      ),
      body: Center(
        child: Column(
          children: [
            Text('Contador: $contador', style: TextStyle(fontSize: 30),),
            IconButton(onPressed: decrementar, icon: Icon(Icons.remove), 
              style: ButtonStyle(iconSize: WidgetStatePropertyAll(50)), // aumentando tamaño del icono
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: incrementar,
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      //cambiando el boton de ubicacion
    );
  }
}



