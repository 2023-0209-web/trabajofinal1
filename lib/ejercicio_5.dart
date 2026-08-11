import 'package:flutter/material.dart';

class Ejercicio5Temperatura extends StatefulWidget {
  const Ejercicio5Temperatura({super.key});

  @override
  State<Ejercicio5Temperatura> createState() =>
      _Ejercicio5TemperaturaState();
}

class _Ejercicio5TemperaturaState
    extends State<Ejercicio5Temperatura> {
  final TextEditingController temperaturaController =
      TextEditingController();

  String tipoConversion = 'Celsius a Fahrenheit';
  String resultado = '';
  String error = '';

  void convertirTemperatura() {
    final valor =
        double.tryParse(temperaturaController.text.trim());

    if (valor == null) {
      setState(() {
        error = 'Introduce una temperatura válida.';
        resultado = '';
      });
      return;
    }

    double conversion;
    String unidad;

    if (tipoConversion == 'Celsius a Fahrenheit') {
      conversion = (valor * 9 / 5) + 32;
      unidad = '°F';
    } else {
      conversion = (valor - 32) * 5 / 9;
      unidad = '°C';
    }

    setState(() {
      resultado = '${conversion.toStringAsFixed(2)} $unidad';
      error = '';
    });
  }

  void cambiarConversion(String? nuevoValor) {
    if (nuevoValor != null) {
      setState(() {
        tipoConversion = nuevoValor;
        resultado = '';
        error = '';
      });
    }
  }

  void limpiar() {
    temperaturaController.clear();

    setState(() {
      resultado = '';
      error = '';
      tipoConversion = 'Celsius a Fahrenheit';
    });
  }

  @override
  void dispose() {
    temperaturaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text('Conversor de Temperatura'),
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
                  Icons.thermostat,
                  size: 75,
                  color: Color(0xFFC06C9A),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Conversor de Temperatura',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C6F),
                  ),
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: temperaturaController,
                  keyboardType:
                      const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Temperatura',
                    prefixIcon: const Icon(Icons.device_thermostat),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  value: tipoConversion,
                  decoration: InputDecoration(
                    labelText: 'Tipo de conversión',
                    prefixIcon: const Icon(Icons.swap_vert),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Celsius a Fahrenheit',
                      child: Text('Celsius a Fahrenheit'),
                    ),
                    DropdownMenuItem(
                      value: 'Fahrenheit a Celsius',
                      child: Text('Fahrenheit a Celsius'),
                    ),
                  ],
                  onChanged: cambiarConversion,
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: convertirTemperatura,
                    icon: const Icon(Icons.sync_alt),
                    label: const Text('Convertir'),
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: limpiar,
                    icon: const Icon(Icons.cleaning_services),
                    label: const Text('Limpiar'),
                  ),
                ),

                const SizedBox(height: 25),

                if (error.isNotEmpty)
                  Text(
                    error,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                if (resultado.isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F7),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Resultado',
                          style: TextStyle(
                            fontSize: 17,
                            color: Color(0xFF8B6B8D),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          resultado,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6D4C6F),
                          ),
                        ),
                      ],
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