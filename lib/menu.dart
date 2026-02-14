
import 'package:flutter/material.dart';
import 'package:semana4/contadorProvider.dart';
import 'package:semana4/contadorStateFul.dart';
import 'package:semana4/formularioProvider.dart';
import 'package:semana4/formularioStateFul.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Contador()
              )
            );
          },
          child: Text('StateFul Widget Contador')
        ),

        ElevatedButton(
          onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Formulario()
              )
            );
          },
          child: Text('StateFul Widget Formulario')
        ),
        ElevatedButton(
          onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ContadorProvider()
              )
            );
          },
          child: Text('Stateless Widget Contador Provider')
        ),
        ElevatedButton(
          onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FormularioProvider()
              )
            );
          },
          child: Text('Stateless Widget FormularioProvider')
        ),
      ],
    );
  }
}
