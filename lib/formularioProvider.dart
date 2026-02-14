
import 'package:flutter/material.dart';

class FormularioProvider extends StatelessWidget {
  const FormularioProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Formulario Provider'),
      ),
      body: Center(
        child: Column(
          children: [
            TextField(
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
            ElevatedButton(onPressed: null, child: Text('Valores', style: TextStyle(fontSize: 30),)),
            Text('Valores Ingresados: algo')     
          ],
        ),
      ),
    );
  }
}
