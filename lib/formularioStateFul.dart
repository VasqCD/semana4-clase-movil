
import 'package:flutter/material.dart';

class Formulario extends StatefulWidget {
  const Formulario({super.key});

  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {
  TextEditingController nombreController = TextEditingController();
  TextEditingController correoController = TextEditingController();

  String cadena = '';

  void verValores(){
    
    setState(() {
      cadena = '${nombreController.text} - ${correoController.text}';
    });

  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Formulario Stateful'),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30,),
            TextField(
              controller: nombreController,

              decoration: InputDecoration(
                labelText: 'Nombre de usuario',
                hintText: 'Ej. juanito123',
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            //TextFormField, cuenta con validaciones automaticas
            TextFormField(
              controller: correoController,

              decoration: InputDecoration(
                labelText: 'Correo Electrónico',
                hintText: 'correo@ejemplo.com',
                prefixIcon: Icon(Icons.email_outlined),
                filled: true,
                fillColor: Colors.grey[100], // Fondo ligero para diferenciarlo
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none, // Sin borde
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),

                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Por favor ingresa tu correo';
                }
                return null;
              },    
            ),
            SizedBox(height: 30,),
            ElevatedButton(onPressed: verValores, child: Text('Valores', style: TextStyle(fontSize: 30),)),
            Text('Valores Ingresados: $cadena')     
          ],
        ),
      ),
    );
  }
}

