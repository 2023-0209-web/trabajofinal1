import 'package:flutter/material.dart';

import 'ejercicio_tarjeta.dart';
import 'ejercicio_2.dart';
import 'ejercicio_3.dart';
import 'ejercicio_4.dart';
import 'ejercicio_5.dart';
import 'ejercicio_6.dart';
import 'ejercicio_7.dart';
import 'ejercicio_8.dart';
import 'ejercicio_9.dart';
import 'ejercicio_10.dart';

void main() {
  runApp(const TrabajoFinalApp());
}

class TrabajoFinalApp extends StatelessWidget {
  const TrabajoFinalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Trabajo Final Flutter',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE8B6D4),
        ),
      ),
      home: const MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text(
          'Trabajo Final Flutter',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFE8B6D4),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(
                maxWidth: 600,
              ),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x18000000),
                    blurRadius: 12,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.flutter_dash,
                    size: 75,
                    color: Color(0xFFC06C9A),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Ejercicios de Flutter',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6D4C6F),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Valerie Grullón',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF8D6E8F),
                    ),
                  ),

                  const SizedBox(height: 30),

                  _botonEjercicio(
                    context,
                    numero: '1',
                    titulo: 'Tarjeta de presentación personal',
                    subtitulo: 'Datos e información personal',
                    icono: Icons.person,
                    pagina: const EjercicioTarjeta(),
                  ),

                  _botonEjercicio(
                    context,
                    numero: '2',
                    titulo: 'Contador de personas',
                    subtitulo: 'Entradas, salidas y capacidad',
                    icono: Icons.groups,
                    pagina: const Ejercicio2Contador(),
                  ),

                  _botonEjercicio(
                    context,
                    numero: '3',
                    titulo: 'Calculadora de edad',
                    subtitulo: 'Calcula una edad aproximada',
                    icono: Icons.cake_outlined,
                    pagina: const Ejercicio3Edad(),
                  ),

                  _botonEjercicio(
                    context,
                    numero: '4',
                    titulo: 'Calculadora de propinas',
                    subtitulo: 'Propina y total a pagar',
                    icono: Icons.restaurant,
                    pagina: const Ejercicio4Propinas(),
                  ),

                  _botonEjercicio(
                    context,
                    numero: '5',
                    titulo: 'Conversor de temperatura',
                    subtitulo: 'Celsius y Fahrenheit',
                    icono: Icons.thermostat,
                    pagina: const Ejercicio5Temperatura(),
                  ),

                  _botonEjercicio(
                    context,
                    numero: '6',
                    titulo: 'Semáforo interactivo',
                    subtitulo: 'Rojo, verde y amarillo',
                    icono: Icons.traffic,
                    pagina: const Ejercicio6Semaforo(),
                  ),

                  _botonEjercicio(
                    context,
                    numero: '7',
                    titulo: 'Registro de estudiante',
                    subtitulo: 'Formulario con validaciones',
                    icono: Icons.school,
                    pagina: const Ejercicio7Registro(),
                  ),

                  _botonEjercicio(
                    context,
                    numero: '8',
                    titulo: 'Lista de compras',
                    subtitulo: 'Productos pendientes y comprados',
                    icono: Icons.shopping_basket_outlined,
                    pagina: const Ejercicio8Compras(),
                  ),

                  _botonEjercicio(
                    context,
                    numero: '9',
                    titulo: 'Catálogo de productos',
                    subtitulo: 'Productos y pantalla de detalles',
                    icono: Icons.shopping_bag_outlined,
                    pagina: const Ejercicio9Catalogo(),
                  ),

                  _botonEjercicio(
                    context,
                    numero: '10',
                    titulo: 'Tareas pendientes',
                    subtitulo: 'Crear, editar y completar tareas',
                    icono: Icons.task_alt,
                    pagina: const Ejercicio10Tareas(),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _botonEjercicio(
    BuildContext context, {
    required String numero,
    required String titulo,
    required String subtitulo,
    required IconData icono,
    required Widget pagina,
  }) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 14,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7FB),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFFFDDEB),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: const Color(0xFFE8B6D4),
          foregroundColor: Colors.white,
          child: Text(
            numero,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF6D4C6F),
          ),
        ),
        subtitle: Text(
          subtitulo,
        ),
        trailing: Icon(
          icono,
          color: const Color(0xFFC06C9A),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => pagina,
            ),
          );
        },
      ),
    );
  }
}