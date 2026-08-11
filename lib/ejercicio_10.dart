import 'package:flutter/material.dart';

class Tarea {
  String titulo;
  String descripcion;
  DateTime fechaLimite;
  String prioridad;
  bool completada;

  Tarea({
    required this.titulo,
    required this.descripcion,
    required this.fechaLimite,
    required this.prioridad,
    this.completada = false,
  });
}

class Ejercicio10Tareas extends StatefulWidget {
  const Ejercicio10Tareas({super.key});

  @override
  State<Ejercicio10Tareas> createState() => _Ejercicio10TareasState();
}

class _Ejercicio10TareasState extends State<Ejercicio10Tareas> {
  final List<Tarea> tareas = [];

  int get totalTareas => tareas.length;

  int get tareasPendientes =>
      tareas.where((tarea) => !tarea.completada).length;

  int get tareasCompletadas =>
      tareas.where((tarea) => tarea.completada).length;

  void abrirFormulario({Tarea? tarea, int? index}) async {
    final resultado = await Navigator.push<Tarea>(
      context,
      MaterialPageRoute(
        builder: (context) => FormularioTarea(
          tarea: tarea,
        ),
      ),
    );

    if (resultado != null) {
      setState(() {
        if (index == null) {
          tareas.add(resultado);
        } else {
          tareas[index] = resultado;
        }
      });
    }
  }

  void cambiarEstado(int index, bool? valor) {
    setState(() {
      tareas[index].completada = valor ?? false;
    });
  }

  void confirmarEliminar(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Eliminar tarea'),
          content: Text(
            '¿Deseas eliminar la tarea "${tareas[index].titulo}"?',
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
                  tareas.removeAt(index);
                });

                Navigator.pop(context);
              },
              child: const Text('Eliminar'),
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
        title: const Text('Tareas Pendientes'),
        centerTitle: true,
        backgroundColor: const Color(0xFFE8B6D4),
        foregroundColor: Colors.white,
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFFC06C9A),
        foregroundColor: Colors.white,
        onPressed: () {
          abrirFormulario();
        },
        icon: const Icon(Icons.add),
        label: const Text('Nueva tarea'),
      ),

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(18),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x18000000),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _contador(
                        'Total',
                        totalTareas.toString(),
                        Icons.list_alt,
                      ),
                    ),
                    Expanded(
                      child: _contador(
                        'Pendientes',
                        tareasPendientes.toString(),
                        Icons.schedule,
                      ),
                    ),
                    Expanded(
                      child: _contador(
                        'Completadas',
                        tareasCompletadas.toString(),
                        Icons.check_circle_outline,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: tareas.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.task_alt,
                            size: 80,
                            color: Color(0xFFE8B6D4),
                          ),
                          SizedBox(height: 15),
                          Text(
                            'No tienes tareas registradas.',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        18,
                        0,
                        18,
                        90,
                      ),
                      itemCount: tareas.length,
                      itemBuilder: (context, index) {
                        final tarea = tareas[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 14),
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: ListTile(
                              leading: Checkbox(
                                value: tarea.completada,
                                onChanged: (valor) {
                                  cambiarEstado(index, valor);
                                },
                              ),

                              title: Text(
                                tarea.titulo,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  decoration: tarea.completada
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),

                              subtitle: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 6),

                                  if (tarea.descripcion.isNotEmpty)
                                    Text(
                                      tarea.descripcion,
                                      style: TextStyle(
                                        decoration: tarea.completada
                                            ? TextDecoration.lineThrough
                                            : TextDecoration.none,
                                      ),
                                    ),

                                  const SizedBox(height: 7),

                                  Text(
                                    'Fecha límite: '
                                    '${tarea.fechaLimite.day}/'
                                    '${tarea.fechaLimite.month}/'
                                    '${tarea.fechaLimite.year}',
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    'Prioridad: ${tarea.prioridad}',
                                    style: const TextStyle(
                                      color: Color(0xFFC06C9A),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),

                              trailing: PopupMenuButton<String>(
                                onSelected: (opcion) {
                                  if (opcion == 'editar') {
                                    abrirFormulario(
                                      tarea: tarea,
                                      index: index,
                                    );
                                  }

                                  if (opcion == 'eliminar') {
                                    confirmarEliminar(index);
                                  }
                                },
                                itemBuilder: (context) => const [
                                  PopupMenuItem(
                                    value: 'editar',
                                    child: Row(
                                      children: [
                                        Icon(Icons.edit),
                                        SizedBox(width: 8),
                                        Text('Editar'),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'eliminar',
                                    child: Row(
                                      children: [
                                        Icon(Icons.delete_outline),
                                        SizedBox(width: 8),
                                        Text('Eliminar'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contador(
    String titulo,
    String valor,
    IconData icono,
  ) {
    return Column(
      children: [
        Icon(
          icono,
          color: const Color(0xFFC06C9A),
        ),
        const SizedBox(height: 7),
        Text(
          valor,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF6D4C6F),
          ),
        ),
        Text(
          titulo,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}

class FormularioTarea extends StatefulWidget {
  final Tarea? tarea;

  const FormularioTarea({
    super.key,
    this.tarea,
  });

  @override
  State<FormularioTarea> createState() =>
      _FormularioTareaState();
}

class _FormularioTareaState extends State<FormularioTarea> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController tituloController;
  late TextEditingController descripcionController;

  DateTime? fechaSeleccionada;
  String prioridad = 'Media';

  @override
  void initState() {
    super.initState();

    tituloController = TextEditingController(
      text: widget.tarea?.titulo ?? '',
    );

    descripcionController = TextEditingController(
      text: widget.tarea?.descripcion ?? '',
    );

    fechaSeleccionada = widget.tarea?.fechaLimite;
    prioridad = widget.tarea?.prioridad ?? 'Media';
  }

  Future<void> seleccionarFecha() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: fechaSeleccionada ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (fecha != null) {
      setState(() {
        fechaSeleccionada = fecha;
      });
    }
  }

  void guardarTarea() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (fechaSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Debes seleccionar una fecha límite.',
          ),
        ),
      );
      return;
    }

    final nuevaTarea = Tarea(
      titulo: tituloController.text.trim(),
      descripcion: descripcionController.text.trim(),
      fechaLimite: fechaSeleccionada!,
      prioridad: prioridad,
      completada: widget.tarea?.completada ?? false,
    );

    Navigator.pop(
      context,
      nuevaTarea,
    );
  }

  @override
  void dispose() {
    tituloController.dispose();
    descripcionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),

      appBar: AppBar(
        title: Text(
          widget.tarea == null
              ? 'Nueva Tarea'
              : 'Editar Tarea',
        ),
        backgroundColor: const Color(0xFFE8B6D4),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 550,
            ),
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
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
                crossAxisAlignment:
                    CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.edit_note,
                    size: 70,
                    color: Color(0xFFC06C9A),
                  ),

                  const SizedBox(height: 20),

                  TextFormField(
                    controller: tituloController,
                    decoration: const InputDecoration(
                      labelText: 'Título',
                      prefixIcon: Icon(Icons.title),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty) {
                        return 'El título es obligatorio.';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller: descripcionController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Descripción',
                      prefixIcon:
                          Icon(Icons.description_outlined),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 18),

                  OutlinedButton.icon(
                    onPressed: seleccionarFecha,
                    icon: const Icon(
                      Icons.calendar_month,
                    ),
                    label: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      child: Text(
                        fechaSeleccionada == null
                            ? 'Seleccionar fecha límite'
                            : 'Fecha: '
                                '${fechaSeleccionada!.day}/'
                                '${fechaSeleccionada!.month}/'
                                '${fechaSeleccionada!.year}',
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  DropdownButtonFormField<String>(
                    value: prioridad,
                    decoration: const InputDecoration(
                      labelText: 'Prioridad',
                      prefixIcon:
                          Icon(Icons.flag_outlined),
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'Baja',
                        child: Text('Baja'),
                      ),
                      DropdownMenuItem(
                        value: 'Media',
                        child: Text('Media'),
                      ),
                      DropdownMenuItem(
                        value: 'Alta',
                        child: Text('Alta'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          prioridad = value;
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 25),

                  ElevatedButton.icon(
                    onPressed: guardarTarea,
                    icon: const Icon(Icons.save),
                    label: Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      child: Text(
                        widget.tarea == null
                            ? 'Guardar tarea'
                            : 'Guardar cambios',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}