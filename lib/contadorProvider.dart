
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:semana4/classContadorProvider.dart';

class ContadorProvider extends StatelessWidget {
  const ContadorProvider({super.key});

  @override
  Widget build(BuildContext context) {

    final classeContador = Provider.of<Classcontadorprovider>(context);


    return Scaffold(
      appBar: AppBar(
        title: Text('Contador Provider'),
      ),
      body: Column(
        children: [
          Text('Contador: ${classeContador.contador}', style: TextStyle(fontSize: 30),),
          ElevatedButton(onPressed: () => classeContador.incrementar(), child: Text('Aumentar'))
        ],
      ),
    );
  }
}

