import 'package:flutter/material.dart';
import 'screens/datos_personales.dart';
import 'screens/empleos.dart';
import 'screens/estudios.dart';
import 'widgets/app_drawer.dart';

void main() => runApp(const HojaDeVidaApp());

class HojaDeVidaApp extends StatelessWidget {
  const HojaDeVidaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hoja de Vida',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menú Principal')),
      drawer: AppDrawer(),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Datos Personales'),
            subtitle: const Text('Ver información personal'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<DatosPersonalesScreen>(builder: (context) => DatosPersonalesScreen()),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.work),
            title: const Text('Empleos'),
            subtitle: const Text('Experiencia laboral'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<EmpleosScreen>(builder: (context) => EmpleosScreen()),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.school),
            title: const Text('Estudios'),
            subtitle: const Text('Formación académica y cursos'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (context) => CursosScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}