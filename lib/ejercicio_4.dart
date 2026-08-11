import 'package:flutter/material.dart';

class Ejercicio4Propinas extends StatefulWidget {
  const Ejercicio4Propinas({super.key});

  @override
  State<Ejercicio4Propinas> createState() => _Ejercicio4PropinasState();
}

class _Ejercicio4PropinasState extends State<Ejercicio4Propinas> {
  final TextEditingController montoController = TextEditingController();

  int porcentajeSeleccionado = 10;
  double? propina;
  double? total;
  String error = '';

  void calcularPropina() {
    final monto = double.tryParse(montoController.text.trim());

    if (monto == null || monto <= 0) {
      setState(() {
        error = 'Introduce un monto válido mayor que cero.';
        propina = null;
        total = null;
      });
      return;
    }

    final valorPropina = monto * porcentajeSeleccionado / 100;

    setState(() {
      propina = valorPropina;
      total = monto + valorPropina;
      error = '';
    });
  }

  void reiniciar() {
    montoController.clear();

    setState(() {
      porcentajeSeleccionado = 10;
      propina = null;
      total = null;
      error = '';
    });
  }

  @override
  void dispose() {
    montoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text('Calculadora de Propinas'),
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
                  Icons.restaurant,
                  size: 70,
                  color: Color(0xFFC06C9A),
                ),
                const SizedBox(height: 20),

                const Text(
                  'Calcula tu propina',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C6F),
                  ),
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: montoController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: 'Monto de la cuenta',
                    prefixText: 'RD\$ ',
                    prefixIcon: const Icon(Icons.payments),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                DropdownButtonFormField<int>(
                  value: porcentajeSeleccionado,
                  decoration: InputDecoration(
                    labelText: 'Porcentaje de propina',
                    prefixIcon: const Icon(Icons.percent),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 5,
                      child: Text('5 %'),
                    ),
                    DropdownMenuItem(
                      value: 10,
                      child: Text('10 %'),
                    ),
                    DropdownMenuItem(
                      value: 15,
                      child: Text('15 %'),
                    ),
                    DropdownMenuItem(
                      value: 20,
                      child: Text('20 %'),
                    ),
                  ],
                  onChanged: (valor) {
                    if (valor != null) {
                      setState(() {
                        porcentajeSeleccionado = valor;
                      });
                    }
                  },
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: calcularPropina,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Calcular'),
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: reiniciar,
                    icon: const Icon(Icons.restart_alt),
                    label: const Text('Reiniciar'),
                  ),
                ),

                const SizedBox(height: 24),

                if (error.isNotEmpty)
                  Text(
                    error,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                if (propina != null && total != null)
                  Card(
                    color: const Color(0xFFFFF0F7),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          Text(
                            'Propina: RD\$${propina!.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Total a pagar: RD\$${total!.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF6D4C6F),
                            ),
                          ),
                        ],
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