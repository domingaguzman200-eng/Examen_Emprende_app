import 'package:flutter/material.dart';
import 'comunidadTextil.dart';

class ComunidadScreen extends StatefulWidget {
  const ComunidadScreen({Key? key}) : super(key: key);

  @override
  State<ComunidadScreen> createState() => _ComunidadScreenState();
}

class _ComunidadScreenState extends State<ComunidadScreen> {
  Color get primary => const Color(0xFF1666D9);

  String _categoriaSeleccionada = 'Servicios';

  final List<String> _categorias = [
    'Textil',
    'Alimentos',
    'Servicios',
    'Tecnología',
  ];

  final List<Map<String, dynamic>> _grupos = const [
    {'nombre': 'Moda', 'miembros': 320, 'categoria': 'Textil'},
    {'nombre': 'Fabricantes', 'miembros': 200, 'categoria': 'Servicios'},
    {'nombre': 'Diseñadores', 'miembros': 90, 'categoria': 'Servicios'},
  ];

  @override
  Widget build(BuildContext context) {
    final gruposFiltrados = _grupos
        .where(
          (g) => _categoriaSeleccionada == 'Servicios'
              ? true
              : g['categoria'] == _categoriaSeleccionada,
        )
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black87),
          onPressed: () {},
        ),
        title: const Text(
          'Comunidad',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
        actions: const [
          Icon(Icons.share_outlined, color: Colors.black87),
          SizedBox(width: 8),
          Icon(Icons.more_vert, color: Colors.black87),
          SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: const Color(0xFFF3F3F3),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _categorias.map((c) {
                  return _CategoriaChip(
                    label: c,
                    seleccionado: _categoriaSeleccionada == c,
                    primary: primary,
                    onTap: () {
                      setState(() => _categoriaSeleccionada = c);

                      if (c == 'Servicios') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ComunidadTextilPage(),
                          ),
                        );
                      }
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 8),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount: gruposFiltrados.length,
                itemBuilder: (context, index) {
                  final grupo = gruposFiltrados[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _GrupoCard(
                      nombre: grupo['nombre'],
                      miembros: grupo['miembros'],
                      primary: primary,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // botón +
      floatingActionButton: FloatingActionButton(
        backgroundColor: primary,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {},
      ),
    );
  }
}

class _CategoriaChip extends StatelessWidget {
  final String label;
  final bool seleccionado;
  final Color primary;
  final VoidCallback onTap;

  const _CategoriaChip({
    Key? key,
    required this.label,
    required this.seleccionado,
    required this.primary,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: seleccionado ? primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: seleccionado ? Colors.transparent : Colors.grey.shade400,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: seleccionado ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }
}

class _GrupoCard extends StatelessWidget {
  final String nombre;
  final int miembros;
  final Color primary;

  const _GrupoCard({
    Key? key,
    required this.nombre,
    required this.miembros,
    required this.primary,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nombre,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$miembros miembros activos',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),

            TextButton(
              onPressed: () {},
              child: const Text(
                'Entrar',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
            ),

            const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Colors.black54,
            ),
          ],
        ),
      ),
    );
  }
}
