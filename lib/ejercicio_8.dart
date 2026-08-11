import 'package:flutter/material.dart';

class ProductoCompra {
  String nombre;
  bool comprado;

  ProductoCompra({
    required this.nombre,
    this.comprado = false,
  });
}

class Ejercicio8Compras extends StatefulWidget {
  const Ejercicio8Compras({super.key});

  @override
  State<Ejercicio8Compras> createState() => _Ejercicio8ComprasState();
}

class _Ejercicio8ComprasState extends State<Ejercicio8Compras> {
  final TextEditingController productoController = TextEditingController();

  final List<ProductoCompra> productos = [];

  void agregarProducto() {
    final nombre = productoController.text.trim();

    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Escribe el nombre de un producto.'),
        ),
      );
      return;
    }

    setState(() {
      productos.add(
        ProductoCompra(nombre: nombre),
      );
    });

    productoController.clear();
  }

  void cambiarEstado(int index, bool? valor) {
    setState(() {
      productos[index].comprado = valor ?? false;
    });
  }

  void confirmarEliminar(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Eliminar producto'),
          content: Text(
            '¿Deseas eliminar "${productos[index].nombre}"?',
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
                  productos.removeAt(index);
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

  void eliminarComprados() {
    setState(() {
      productos.removeWhere(
        (producto) => producto.comprado,
      );
    });
  }

  int get pendientes {
    return productos.where((producto) => !producto.comprado).length;
  }

  @override
  void dispose() {
    productoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text('Lista de Compras'),
        centerTitle: true,
        backgroundColor: const Color(0xFFE8B6D4),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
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
                child: Column(
                  children: [
                    const Icon(
                      Icons.shopping_basket_outlined,
                      size: 65,
                      color: Color(0xFFC06C9A),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Mis compras',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6D4C6F),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: productoController,
                            decoration: InputDecoration(
                              labelText: 'Nombre del producto',
                              prefixIcon: const Icon(
                                Icons.shopping_cart_outlined,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onSubmitted: (_) {
                              agregarProducto();
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: agregarProducto,
                          child: const Text('Agregar'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Productos pendientes: $pendientes',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6D4C6F),
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: eliminarComprados,
                    icon: const Icon(Icons.delete_sweep),
                    label: const Text('Eliminar comprados'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: productos.isEmpty
                  ? const Center(
                      child: Text(
                        'No hay productos agregados.',
                        style: TextStyle(
                          fontSize: 17,
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(20),
                      itemCount: productos.length,
                      itemBuilder: (context, index) {
                        final producto = productos[index];

                        return Card(
                          margin: const EdgeInsets.only(
                            bottom: 12,
                          ),
                          child: ListTile(
                            leading: Checkbox(
                              value: producto.comprado,
                              onChanged: (valor) {
                                cambiarEstado(index, valor);
                              },
                            ),
                            title: Text(
                              producto.nombre,
                              style: TextStyle(
                                fontSize: 17,
                                decoration: producto.comprado
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: producto.comprado
                                    ? Colors.grey
                                    : Colors.black87,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Color(0xFFC06C9A),
                              ),
                              onPressed: () {
                                confirmarEliminar(index);
                              },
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
}