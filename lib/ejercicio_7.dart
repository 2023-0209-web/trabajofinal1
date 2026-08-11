import 'package:flutter/material.dart';

class Ejercicio7Registro extends StatefulWidget {
  const Ejercicio7Registro({super.key});

  @override
  State<Ejercicio7Registro> createState() => _Ejercicio7RegistroState();
}

class _Ejercicio7RegistroState extends State<Ejercicio7Registro> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController matriculaController = TextEditingController();
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController correoController = TextEditingController();
  final TextEditingController edadController = TextEditingController();

  String? carreraSeleccionada;
  String? sexoSeleccionado;
  bool aceptaTerminos = false;

  final List<String> carreras = [
    'Ingeniería en Software',
    'Administración de Empresas',
    'Contabilidad',
    'Psicología',
    'Enfermería',
  ];

  void registrarEstudiante() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (sexoSeleccionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes seleccionar el sexo.'),
        ),
      );
      return;
    }

    if (!aceptaTerminos) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Debes aceptar los términos y condiciones.',
          ),
        ),
      );
      return;
    }

    mostrarResumen();
  }

  void mostrarResumen() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(
                Icons.check_circle,
                color: Color(0xFFC06C9A),
              ),
              SizedBox(width: 10),
              Text('Registro exitoso'),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Matrícula: ${matriculaController.text}'),
                const SizedBox(height: 8),
                Text('Nombre: ${nombreController.text}'),
                const SizedBox(height: 8),
                Text('Correo: ${correoController.text}'),
                const SizedBox(height: 8),
                Text('Carrera: $carreraSeleccionada'),
                const SizedBox(height: 8),
                Text('Edad: ${edadController.text} años'),
                const SizedBox(height: 8),
                Text('Sexo: $sexoSeleccionado'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cerrar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                limpiarFormulario();
              },
              child: const Text('Limpiar'),
            ),
          ],
        );
      },
    );
  }

  void limpiarFormulario() {
    matriculaController.clear();
    nombreController.clear();
    correoController.clear();
    edadController.clear();

    setState(() {
      carreraSeleccionada = null;
      sexoSeleccionado = null;
      aceptaTerminos = false;
    });
  }

  @override
  void dispose() {
    matriculaController.dispose();
    nombreController.dispose();
    correoController.dispose();
    edadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text('Registro de Estudiante'),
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
                maxWidth: 550,
              ),
              padding: const EdgeInsets.all(25),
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
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.school,
                      size: 70,
                      color: Color(0xFFC06C9A),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Datos del estudiante',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6D4C6F),
                      ),
                    ),

                    const SizedBox(height: 25),

                    TextFormField(
                      controller: matriculaController,
                      decoration: const InputDecoration(
                        labelText: 'Matrícula',
                        prefixIcon: Icon(Icons.badge_outlined),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'La matrícula es obligatoria.';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    TextFormField(
                      controller: nombreController,
                      decoration: const InputDecoration(
                        labelText: 'Nombre completo',
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'El nombre es obligatorio.';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    TextFormField(
                      controller: correoController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Correo electrónico',
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'El correo es obligatorio.';
                        }

                        if (!value.contains('@') ||
                            !value.contains('.')) {
                          return 'Introduce un correo válido.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    DropdownButtonFormField<String>(
                      value: carreraSeleccionada,
                      decoration: const InputDecoration(
                        labelText: 'Carrera',
                        prefixIcon: Icon(Icons.school_outlined),
                        border: OutlineInputBorder(),
                      ),
                      items: carreras.map((carrera) {
                        return DropdownMenuItem<String>(
                          value: carrera,
                          child: Text(carrera),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          carreraSeleccionada = value;
                        });
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'Debes seleccionar una carrera.';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    TextFormField(
                      controller: edadController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Edad',
                        prefixIcon: Icon(Icons.cake_outlined),
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'La edad es obligatoria.';
                        }

                        final edad = int.tryParse(value);

                        if (edad == null) {
                          return 'La edad debe ser un número.';
                        }

                        if (edad <= 0) {
                          return 'La edad debe ser mayor que cero.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 22),

                    const Text(
                      'Sexo',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6D4C6F),
                      ),
                    ),

                    RadioListTile<String>(
                      title: const Text('Femenino'),
                      value: 'Femenino',
                      groupValue: sexoSeleccionado,
                      onChanged: (value) {
                        setState(() {
                          sexoSeleccionado = value;
                        });
                      },
                    ),

                    RadioListTile<String>(
                      title: const Text('Masculino'),
                      value: 'Masculino',
                      groupValue: sexoSeleccionado,
                      onChanged: (value) {
                        setState(() {
                          sexoSeleccionado = value;
                        });
                      },
                    ),

                    CheckboxListTile(
                      value: aceptaTerminos,
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Acepto los términos y condiciones',
                      ),
                      controlAffinity:
                          ListTileControlAffinity.leading,
                      onChanged: (value) {
                        setState(() {
                          aceptaTerminos = value ?? false;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: registrarEstudiante,
                      icon: const Icon(Icons.app_registration),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        child: Text(
                          'Registrar',
                          style: TextStyle(fontSize: 17),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    OutlinedButton.icon(
                      onPressed: limpiarFormulario,
                      icon: const Icon(Icons.cleaning_services),
                      label: const Text('Limpiar formulario'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}