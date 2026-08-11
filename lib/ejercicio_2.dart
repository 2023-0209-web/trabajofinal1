import 'package:flutter/material.dart';

class Ejercicio2Contador extends StatefulWidget {
  const Ejercicio2Contador({super.key});

  @override
  State<Ejercicio2Contador> createState() => _Ejercicio2ContadorState();
}

class _Ejercicio2ContadorState extends State<Ejercicio2Contador> {
  int contador = 0;

  void agregarPersona() {
    setState(() {
      contador++;
    });
  }

  void restarPersona() {
    if (contador > 0) {
      setState(() {
        contador--;
      });
    }
  }

  void confirmarReinicio() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Reiniciar contador'),
          content: const Text(
            '¿Estás segura de que deseas colocar el contador en cero?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  contador = 0;
                });

                Navigator.pop(context);
              },
              child: const Text('Reiniciar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),

      appBar: AppBar(
        title: const Text('Contador de Personas'),
        centerTitle: true,
        backgroundColor: const Color(0xFFE8B6D4),
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Container(
          width: 420,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(30),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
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
                Icons.groups,
                size: 75,
                color: Color(0xFFC06C9A),
              ),

              const SizedBox(height: 15),

              const Text(
                'Personas actualmente',
                style: TextStyle(
                  fontSize: 20,
                  color: Color(0xFF6D4C6F),
                ),
              ),

              const SizedBox(height: 15),

              Text(
                '$contador',
                style: const TextStyle(
                  fontSize: 70,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6D4C6F),
                ),
              ),

              const SizedBox(height: 10),

              if (contador >= 20)
                const Text(
                  'Capacidad alcanzada',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: agregarPersona,
                  icon: const Icon(Icons.person_add),
                  label: const Text('Agregar persona'),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: restarPersona,
                  icon: const Icon(Icons.person_remove),
                  label: const Text('Restar persona'),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: confirmarReinicio,
                  icon: const Icon(Icons.restart_alt),
                  label: const Text('Reiniciar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}