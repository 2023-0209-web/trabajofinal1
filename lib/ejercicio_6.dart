import 'package:flutter/material.dart';

class Ejercicio6Semaforo extends StatefulWidget {
  const Ejercicio6Semaforo({super.key});

  @override
  State<Ejercicio6Semaforo> createState() => _Ejercicio6SemaforoState();
}

class _Ejercicio6SemaforoState extends State<Ejercicio6Semaforo> {
  int estado = 0;

  void cambiarLuz() {
    setState(() {
      if (estado == 0) {
        estado = 1;
      } else if (estado == 1) {
        estado = 2;
      } else {
        estado = 0;
      }
    });
  }

  Color colorRojo() {
    return estado == 0 ? Colors.red : Colors.red.shade100;
  }

  Color colorVerde() {
    return estado == 1 ? Colors.green : Colors.green.shade100;
  }

  Color colorAmarillo() {
    return estado == 2 ? Colors.amber : Colors.amber.shade100;
  }

  String mensajeActual() {
    if (estado == 0) {
      return 'Deténgase';
    } else if (estado == 1) {
      return 'Puede avanzar';
    } else {
      return 'Prepárese';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text('Semáforo Interactivo'),
        centerTitle: true,
        backgroundColor: const Color(0xFFE8B6D4),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 380,
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x22000000),
                  blurRadius: 12,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.traffic,
                  size: 65,
                  color: Color(0xFFC06C9A),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Semáforo',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C6F),
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  width: 150,
                  padding: const EdgeInsets.symmetric(
                    vertical: 22,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF333333),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 85,
                        height: 85,
                        decoration: BoxDecoration(
                          color: colorRojo(),
                          shape: BoxShape.circle,
                        ),
                      ),

                      const SizedBox(height: 18),

                      Container(
                        width: 85,
                        height: 85,
                        decoration: BoxDecoration(
                          color: colorAmarillo(),
                          shape: BoxShape.circle,
                        ),
                      ),

                      const SizedBox(height: 18),

                      Container(
                        width: 85,
                        height: 85,
                        decoration: BoxDecoration(
                          color: colorVerde(),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF0F7),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    mensajeActual(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6D4C6F),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: cambiarLuz,
                    icon: const Icon(Icons.sync),
                    label: const Text('Cambiar luz'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}