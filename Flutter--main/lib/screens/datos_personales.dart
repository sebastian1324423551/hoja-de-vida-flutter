import 'package:flutter/material.dart';

class DatosPersonalesScreen extends StatelessWidget {
  final String nombres = 'Juan Sebastián';
  final String apellidos = 'Dorado Rivera';
  final String direccion = 'Mirador de las Garzas';
  final String telefono = '+57 3122148115';
  final String email = 'doradosebaa3105@gmail.com';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Datos Personales')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Colors.blue.shade100,
                child: Icon(Icons.person, size: 50, color: Colors.blue),
              ),
            ),
            SizedBox(height: 20),
            Text('Nombres: $nombres', style: TextStyle(fontSize: 16)),
            SizedBox(height: 8),
            Text('Apellidos: $apellidos', style: TextStyle(fontSize: 16)),
            SizedBox(height: 8),
            Text('Dirección: $direccion', style: TextStyle(fontSize: 16)),
            SizedBox(height: 8),
            Text('Teléfono: $telefono', style: TextStyle(fontSize: 16)),
            SizedBox(height: 8),
            Text('Email: $email', style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}