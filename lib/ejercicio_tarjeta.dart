import 'package:flutter/material.dart';

class EjercicioTarjeta extends StatelessWidget {
  const EjercicioTarjeta({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text('Mi Tarjeta Personal'),
        centerTitle: true,
        backgroundColor: const Color(0xFFE8B6D4),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 420,
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(24),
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
             const CircleAvatar(
  radius: 65,
  backgroundColor: Color(0xFFD7B4E2),
  backgroundImage: AssetImage('lib/assets/valerie.jpg'),
),

                const SizedBox(height: 20),

                const Text(
                  'Valerie Grullón',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C6F),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Estudiante de Ingeniería en Software',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF8B6B8D),
                  ),
                ),

                const SizedBox(height: 24),

                Card(
                  elevation: 4,
                  color: const Color(0xFFFFF0F7),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: const [
                        Row(
                          children: [
                            Icon(
                              Icons.phone,
                              color: Color(0xFFC06C9A),
                            ),
                            SizedBox(width: 14),
                            Text(
                              '809-000-0000',
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),

                        Divider(),

                        Row(
                          children: [
                            Icon(
                              Icons.email,
                              color: Color(0xFFC06C9A),
                            ),
                            SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                '2023-0209@unad.edu.do',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),

                        Divider(),

                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              color: Color(0xFFC06C9A),
                            ),
                            SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                'Bonao, República Dominicana',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Sobre mí',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C6F),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Soy estudiante de Ingeniería en Software y me interesa '
                  'aprender sobre programación, desarrollo de aplicaciones '
                  'y nuevas tecnologías.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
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