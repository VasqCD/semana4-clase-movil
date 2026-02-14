import 'package:flutter/material.dart';

class Classcontadorprovider  with ChangeNotifier{
  int _contador = 0;  // el guion bajo hace que la variable sea privada


// getter para obtener el contador
// => indica que es una funcion de una funcion flecha, reemplaza el return
  int get contador => _contador;

  void incrementar(){
    _contador++;
    notifyListeners(); // notifica a los widgets que hubo un cambio y refresca la interfaz
  }

  void decrementar(){
    _contador--;
    notifyListeners(); // notifica a los widgets que hubo un cambio y refresca la interfaz
  }
}