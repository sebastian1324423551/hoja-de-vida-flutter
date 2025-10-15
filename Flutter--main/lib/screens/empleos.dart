import 'package:flutter/material.dart';

class EmpleosScreen extends StatelessWidget {
  final List<Map<String, String>> empleos = [
    {
      'cargo': 'Desarrollador Flutter',
      'empresa': 'Empresa XYZ',
      'periodo': '2024 - Presente'
    },
    {
      'cargo': 'Asistente de Sistemas',
      'empresa': 'TechSolutions',
      'periodo': '2022 - 2023'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Empleos')),
      body: ListView.builder(
        itemCount: empleos.length,
        itemBuilder: (context, index) {
          final e = empleos[index];
          return ListTile(
            leading: Icon(Icons.work_outline),
            title: Text(e['cargo']!),
            subtitle: Text('${e['empresa']} • ${e['periodo']}'),
          );
        },
      ),
    );
  }
}
