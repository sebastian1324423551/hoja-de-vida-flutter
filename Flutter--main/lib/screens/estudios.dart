import 'package:flutter/material.dart';

class CursosScreen extends StatelessWidget {
  final List<Map<String, String>> cursos = [
    {
      'nombre_curso': 'Desarrollo de Apps con Flutter',
      'descripcion': 'Curso completo de desarrollo de aplicaciones móviles usando Flutter y Dart para crear apps iOS y Android.',
      'entidad': 'SENA Regional Cauca',
      'fecha_cursado': '2024-01-15'
    },
    {
      'nombre_curso': 'Programación en Python', 
      'descripcion': 'Introducción a la programación usando Python, cubriendo variables, estructuras de control y funciones.',
      'entidad': 'Plataforma Coursera',
      'fecha_cursado': '2024-02-15'
    },
    {
      'nombre_curso': 'Diseño UX/UI para Móviles',
      'descripcion': 'Principios de diseño de experiencia de usuario e interfaz de usuario para aplicaciones móviles.',
      'entidad': 'SENA Regional Cauca',
      'fecha_cursado': '2024-03-10'
    },
    {
      'nombre_curso': 'JavaScript Moderno',
      'descripcion': 'Curso de JavaScript con ES6+, async/await, promises y desarrollo web frontend.',
      'entidad': 'Plataforma Coursera',
      'fecha_cursado': '2024-01-28'
    },
    {
      'nombre_curso': 'Bases de Datos MySQL',
      'descripcion': 'Diseño e implementación de bases de datos relacionales usando MySQL y consultas SQL.',
      'entidad': 'SENA Regional Cauca',
      'fecha_cursado': '2024-02-20'
    },
    {
      'nombre_curso': 'Machine Learning Básico',
      'descripcion': 'Conceptos básicos de machine learning y algoritmos supervisados y no supervisados.',
      'entidad': 'Plataforma Coursera',
      'fecha_cursado': '2024-03-15'
    },
    {
      'nombre_curso': 'Desarrollo Web con React',
      'descripcion': 'Creación de aplicaciones web modernas usando React, hooks y routing.',
      'entidad': 'SENA Regional Cauca',
      'fecha_cursado': '2024-01-10'
    },
    {
      'nombre_curso': 'Git y Control de Versiones',
      'descripcion': 'Uso profesional de Git para control de versiones y trabajo colaborativo.',
      'entidad': 'Plataforma Coursera',
      'fecha_cursado': '2024-02-05'
    },
    {
      'nombre_curso': 'APIs REST con Node.js',
      'descripcion': 'Desarrollo de APIs RESTful usando Node.js, Express y autenticación JWT.',
      'entidad': 'SENA Regional Cauca',
      'fecha_cursado': '2024-03-20'
    },
    {
      'nombre_curso': 'Docker y Contenedores',
      'descripcion': 'Virtualización con Docker, creación de contenedores y Dockerfile.',
      'entidad': 'Plataforma Coursera',
      'fecha_cursado': '2024-01-30'
    },
    {
      'nombre_curso': 'Testing de Software',
      'descripcion': 'Metodologías de testing unitario y de integración para aplicaciones.',
      'entidad': 'SENA Regional Cauca',
      'fecha_cursado': '2024-02-25'
    },
    {
      'nombre_curso': 'Seguridad Informática',
      'descripcion': 'Principios fundamentales de ciberseguridad y protección de datos.',
      'entidad': 'Plataforma Coursera',
      'fecha_cursado': '2024-03-10'
    },
    {
      'nombre_curso': 'Firebase para Flutter',
      'descripcion': 'Integración de Firebase en aplicaciones Flutter: Auth y Firestore.',
      'entidad': 'SENA Regional Cauca',
      'fecha_cursado': '2024-01-20'
    },
    {
      'nombre_curso': 'Patrones de Diseño',
      'descripcion': 'Implementación de patrones de diseño en desarrollo de software.',
      'entidad': 'Plataforma Coursera',
      'fecha_cursado': '2024-02-15'
    },
    {
      'nombre_curso': 'DevOps Fundamentals',
      'descripcion': 'Introducción a prácticas DevOps y CI/CD pipelines.',
      'entidad': 'SENA Regional Cauca',
      'fecha_cursado': '2024-03-25'
    },
    {
      'nombre_curso': 'Animaciones en Flutter',
      'descripcion': 'Creación de animaciones fluidas en Flutter con AnimationController.',
      'entidad': 'Plataforma Coursera',
      'fecha_cursado': '2024-01-25'
    },
    {
      'nombre_curso': 'MongoDB y Bases NoSQL',
      'descripcion': 'Trabajo con bases de datos no relacionales usando MongoDB.',
      'entidad': 'SENA Regional Cauca',
      'fecha_cursado': '2024-02-28'
    },
    {
      'nombre_curso': 'Arquitectura Limpia',
      'descripcion': 'Implementación de Clean Architecture en proyectos Flutter.',
      'entidad': 'Plataforma Coursera',
      'fecha_cursado': '2024-03-08'
    },
    {
      'nombre_curso': 'Cloud Computing con AWS',
      'descripcion': 'Introducción a servicios en la nube de AWS: EC2 y S3.',
      'entidad': 'SENA Regional Cauca',
      'fecha_cursado': '2024-01-18'
    },
    {
      'nombre_curso': 'Desarrollo de Juegos',
      'descripcion': 'Creación de juegos 2D simples usando Flutter y Flame.',
      'entidad': 'Plataforma Coursera',
      'fecha_cursado': '2024-02-22'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cursos')),
      body: ListView.builder(
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          final c = cursos[index];
          return ListTile(
            title: Text(c['nombre_curso']!),
            subtitle: Text('${c['entidad']} • ${c['fecha_cursado']}'),
            onTap: () {
              showDialog<void>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text(c['nombre_curso']!),
                  content: SingleChildScrollView(
                    child: Text(c['descripcion']!),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Cerrar'),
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