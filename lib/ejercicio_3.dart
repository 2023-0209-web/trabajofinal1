import 'package:flutter/material.dart';

class Ejercicio3Edad extends StatefulWidget {
  const Ejercicio3Edad({super.key});

  @override
  State<Ejercicio3Edad> createState() => _Ejercicio3EdadState();
}

class _Ejercicio3EdadState extends State<Ejercicio3Edad> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController anioController = TextEditingController();

  String resultado = '';

  void calcularEdad() {
    String nombre = nombreController.text.trim();
    String anioTexto = anioController.text.trim();

    if (nombre.isEmpty) {
      setState(() {
        resultado = 'Error: debes escribir tu nombre.';
      });
      return;
    }

    int? anioNacimiento = int.tryParse(anioTexto);

    if (anioNacimiento == null) {
      setState(() {
        resultado = 'Error: el año debe ser un número válido.';
      });
      return;
    }

    int anioActual = DateTime.now().year;

    if (anioNacimiento > anioActual) {
      setState(() {
        resultado = 'Error: el año no puede ser mayor que el año actual.';
      });
      return;
    }

    if (anioNacimiento <= 1900) {
      setState(() {
        resultado = 'Error: el año debe ser mayor que 1900.';
      });
      return;
    }

    int edad = anioActual - anioNacimiento;

    setState(() {
      resultado = '$nombre, tienes aproximadamente $edad años.';
    });
  }

  void limpiarCampos() {
    nombreController.clear();
    anioController.clear();

    setState(() {
      resultado = '';
    });
  }

  @override
  void dispose() {
    nombreController.dispose();
    anioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text('Calculadora de Edad'),
        centerTitle: true,
        backgroundColor: const Color(0xFFE8B6D4),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 420,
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
                  Icons.cake_outlined,
                  size: 70,
                  color: Color(0xFFC06C9A),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Calcula tu edad aproximada',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C6F),
                  ),
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: nombreController,
                  decoration: InputDecoration(
                    labelText: 'Nombre',
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                TextField(
                  controller: anioController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Año de nacimiento',
                    prefixIcon: const Icon(Icons.calendar_month),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: calcularEdad,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Calcular edad'),
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: limpiarCampos,
                    icon: const Icon(Icons.cleaning_services),
                    label: const Text('Limpiar'),
                  ),
                ),

                const SizedBox(height: 25),

                if (resultado.isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F7),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      resultado,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: resultado.startsWith('Error')
                            ? Colors.red
                            : const Color(0xFF6D4C6F),
                      ),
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