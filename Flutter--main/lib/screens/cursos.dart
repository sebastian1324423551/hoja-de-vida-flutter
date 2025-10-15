import 'package:flutter/material.dart';

class CursosScreen extends StatelessWidget {
  final List<Map<String, dynamic>> cursos = List.generate(20, (i) {
    return {
      'id': i + 1,
      'nombre_curso': 'Curso #${i + 1}',
      'descripcion': 'Descripción del curso número ${i + 1}',
      'entidad': i % 2 == 0 ? 'SENA Regional Cauca' : 'Plataforma Coursera',
      'fecha_cursado': '2024-0${(i % 9) + 1}-15'
    };
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cursos')),
      body: ListView.builder(
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          final c = cursos[index];
          return ListTile(
            title: Text(c['nombre_curso']),
            subtitle: Text('${c['entidad']} • ${c['fecha_cursado']}'),
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text(c['nombre_curso']),
                  content: Text(c['descripcion']),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: Text('Cerrar'),
                    )
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
