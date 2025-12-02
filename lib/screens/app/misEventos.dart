import 'package:flutter/material.dart';

class MisEventosPage extends StatefulWidget {
  const MisEventosPage({Key? key}) : super(key: key);

  @override
  State<MisEventosPage> createState() => _MisEventosPageState();
}

class _MisEventosPageState extends State<MisEventosPage> {
  Color get primary => const Color(0xFF1666D9);

  int _tabIndex = 0;

  final List<Map<String, String>> _eventos = const [
    {
      'titulo': 'Conferencia Marketing',
      'fecha': 'Viernes 24 de Mayo',
      'lugar': 'Apoquindo 5672',
      'imagen': 'assets/images/nav/eventos/marketing.png',
      'estado': 'en_progreso',
    },
    {
      'titulo': 'Feria mujer emprende',
      'fecha': 'Miércoles 13 de Septiembre',
      'lugar': 'Modalidad Online',
      'imagen': 'assets/images/nav/eventos/mujeres_emprendedoras.png',
      'estado': 'en_progreso',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final eventosFiltrados = _eventos
        .where(
          (e) => _tabIndex == 0
              ? e['estado'] == 'en_progreso'
              : e['estado'] == 'completado',
        )
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Mis eventos',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _TabMisEventos(
                  texto: 'En progreso',
                  activo: _tabIndex == 0,
                  onTap: () => setState(() => _tabIndex = 0),
                ),
                _TabMisEventos(
                  texto: 'Completados',
                  activo: _tabIndex == 1,
                  onTap: () => setState(() => _tabIndex = 1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            height: 1,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 8),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: eventosFiltrados.length,
              itemBuilder: (context, index) {
                final evento = eventosFiltrados[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: _CardMisEvento(evento: evento, primary: primary),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TabMisEventos extends StatelessWidget {
  final String texto;
  final bool activo;
  final VoidCallback onTap;

  const _TabMisEventos({
    Key? key,
    required this.texto,
    required this.activo,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colorActivo = const Color(0xFF1666D9);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            texto,
            style: TextStyle(
              fontSize: 14,
              fontWeight: activo ? FontWeight.w600 : FontWeight.w400,
              color: activo ? colorActivo : Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 2,
            width: 90,
            color: activo ? colorActivo : Colors.transparent,
          ),
        ],
      ),
    );
  }
}

class _CardMisEvento extends StatelessWidget {
  final Map<String, String> evento;
  final Color primary;

  const _CardMisEvento({Key? key, required this.evento, required this.primary})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              evento['imagen'] ?? '',
              height: 130,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  evento['titulo'] ?? '',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 14),
                    const SizedBox(width: 6),
                    Text(
                      evento['fecha'] ?? '',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 14),
                    const SizedBox(width: 6),
                    Text(
                      evento['lugar'] ?? '',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Aquí iría el detalle del evento.'),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'Ver evento',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
