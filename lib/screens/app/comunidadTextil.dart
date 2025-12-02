import 'package:flutter/material.dart';
import 'comunidadPerfil.dart';

class ComunidadTextilPage extends StatelessWidget {
  const ComunidadTextilPage({Key? key}) : super(key: key);

  Color get primary => const Color(0xFF1666D9);

  @override
  Widget build(BuildContext context) {
    final mensajes = [
      {
        'nombre': 'Laura',
        'texto': '¿Cómo han creado comunidad en torno a su marca?',
        'tiempo': 'Hace 3 horas',
        'color': const Color(0xFF6C5CE7),
      },
      {
        'nombre': 'Lucas',
        'texto': '¿Cómo gestionan los inventarios de telas y stock?',
        'tiempo': 'Ayer',
        'color': const Color(0xFF0984E3),
      },
      {
        'nombre': 'Lucas',
        'texto': '¿Cómo gestionan los inventarios de telas y stock?',
        'tiempo': 'Lunes',
        'color': const Color(0xFF00B894),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Textiles',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.black87),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  itemCount: mensajes.length,
                  separatorBuilder: (_, __) => const Divider(height: 18),
                  itemBuilder: (context, index) {
                    final m = mensajes[index];
                    return _MensajeItem(
                      nombre: m['nombre'] as String,
                      texto: m['texto'] as String,
                      tiempo: m['tiempo'] as String,
                      colorAvatar: m['color'] as Color,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(height: 1, color: Colors.black87),
            ),
            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ComunidadPerfilPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text(
                    'Escribe un mensaje...',
                    style: TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.grey[800],
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _MensajeItem extends StatelessWidget {
  final String nombre;
  final String texto;
  final String tiempo;
  final Color colorAvatar;

  const _MensajeItem({
    Key? key,
    required this.nombre,
    required this.texto,
    required this.tiempo,
    required this.colorAvatar,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: colorAvatar.withOpacity(0.12),
          child: CircleAvatar(
            radius: 17,
            backgroundColor: colorAvatar,
            child: Text(
              nombre.isNotEmpty ? nombre[0].toUpperCase() : '?',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    nombre,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    tiempo,
                    style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(texto, style: const TextStyle(fontSize: 13, height: 1.3)),
            ],
          ),
        ),
      ],
    );
  }
}
