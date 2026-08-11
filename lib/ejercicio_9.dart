import 'package:flutter/material.dart';

class Producto {
  final String nombre;
  final double precio;
  final String descripcion;
  final String imagen;
  final String categoria;

  const Producto({
    required this.nombre,
    required this.precio,
    required this.descripcion,
    required this.imagen,
    required this.categoria,
  });
}

class Ejercicio9Catalogo extends StatelessWidget {
  const Ejercicio9Catalogo({super.key});

  static const List<Producto> productos = [
    Producto(
      nombre: 'Computadora portátil',
      precio: 45000,
      descripcion:
          'Laptop moderna ideal para estudiar, trabajar y desarrollar proyectos.',
      imagen:
          'https://images.unsplash.com/photo-1496181133206-80ce9b88a853',
      categoria: 'Tecnología',
    ),
    Producto(
      nombre: 'Teléfono móvil',
      precio: 28000,
      descripcion:
          'Teléfono inteligente con pantalla amplia y excelente rendimiento.',
      imagen:
          'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9',
      categoria: 'Tecnología',
    ),
    Producto(
      nombre: 'Audífonos',
      precio: 3500,
      descripcion:
          'Audífonos cómodos con sonido de alta calidad para música y llamadas.',
      imagen:
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
      categoria: 'Accesorios',
    ),
    Producto(
      nombre: 'Teclado',
      precio: 2500,
      descripcion:
          'Teclado práctico y cómodo para estudiar, trabajar y programar.',
      imagen:
          'https://images.unsplash.com/photo-1587829741301-dc798b83add3',
      categoria: 'Accesorios',
    ),
    Producto(
      nombre: 'Reloj inteligente',
      precio: 6500,
      descripcion:
          'Reloj inteligente con funciones para actividad física y notificaciones.',
      imagen:
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30',
      categoria: 'Tecnología',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text('Catálogo de Productos'),
        centerTitle: true,
        backgroundColor: const Color(0xFFE8B6D4),
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 300,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.78,
        ),
        itemCount: productos.length,
        itemBuilder: (context, index) {
          final producto = productos[index];

          return Card(
            elevation: 3,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetalleProducto(producto: producto),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.network(
                          producto.imagen,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (
                            context,
                            error,
                            stackTrace,
                          ) {
                            return Container(
                              color: const Color(0xFFFFEAF4),
                              child: const Center(
                                child: Icon(
                                  Icons.shopping_bag_outlined,
                                  size: 70,
                                  color: Color(0xFFC06C9A),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      producto.nombre,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6D4C6F),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'RD\$${producto.precio.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFC06C9A),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      producto.categoria,
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DetalleProducto extends StatelessWidget {
  final Producto producto;

  const DetalleProducto({
    super.key,
    required this.producto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FB),
      appBar: AppBar(
        title: const Text('Detalle del Producto'),
        backgroundColor: const Color(0xFFE8B6D4),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 550,
            ),
            padding: const EdgeInsets.all(24),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.network(
                    producto.imagen,
                    height: 250,
                    fit: BoxFit.cover,
                    errorBuilder: (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return Container(
                        height: 250,
                        color: const Color(0xFFFFEAF4),
                        child: const Icon(
                          Icons.shopping_bag_outlined,
                          size: 100,
                          color: Color(0xFFC06C9A),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  producto.nombre,
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6D4C6F),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'RD\$${producto.precio.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFC06C9A),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Categoría: ${producto.categoria}',
                  style: const TextStyle(
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  producto.descripcion,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 25),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Regresar al catálogo'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}