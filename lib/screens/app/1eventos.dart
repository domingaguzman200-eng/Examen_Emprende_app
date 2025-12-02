import 'package:flutter/material.dart';
import 'descripcionEvento.dart';

class EventosPage extends StatefulWidget {
  const EventosPage({Key? key}) : super(key: key);

  @override
  State<EventosPage> createState() => _EventosPageState();
}

class _EventosPageState extends State<EventosPage> {
  Color get primary => const Color(0xFF1666D9);

  String _query = '';
  String _filtroSeleccionado = 'Hoy';

  final List<Map<String, String>> _explorarEventos = const [
    {
      'titulo': 'Start up festival',
      'fecha': 'Jue, 19 Nov, 15:00',
      'lugar': 'Santiago, Chile',
      'tipo': 'Presencial',
      'imagen': 'assets/images/nav/eventos/startup.png',
      'asset': 'assets/images/nav/eventos/startup.png',
    },
    {
      'titulo': 'Conferencia Marketing digital',
      'fecha': 'Vie, 24 Mayo, 10:00',
      'lugar': 'Online',
      'tipo': 'Online',
      'imagen': 'assets/images/nav/eventos/marketing.png',
      'asset': 'assets/images/nav/eventos/marketing.png',
    },
  ];

  final List<Map<String, String>> _tusEventos = const [
    {
      'titulo': 'Feria mujer emprende',
      'fecha': 'Vie, 24 Mayo, 10:00',
      'lugar': 'Apoquindo 5672',
      'tipo': 'Presencial',
      'imagen': 'assets/images/nav/eventos/mujeres_emprendedoras.png',
      'asset': 'assets/images/nav/eventos/mujeres_emprendedoras.png',
    },
    {
      'titulo': 'Principios básicos de Finanzas',
      'fecha': 'Lun, 03 Jun, 18:30',
      'lugar': 'Zoom',
      'tipo': 'Online',
      'imagen': 'assets/images/nav/eventos/finanzas_auditorio.png',
      'asset': 'assets/images/nav/eventos/finanzas_auditorio.png',
    },
  ];

  List<Map<String, String>> _filtrar(
    List<Map<String, String>> eventos,
    String query,
  ) {
    if (query.isEmpty) return eventos;
    return eventos
        .where(
          (e) =>
              e['titulo']!.toLowerCase().contains(query.toLowerCase()) ||
              (e['lugar'] ?? '').toLowerCase().contains(query.toLowerCase()) ||
              (e['tipo'] ?? '').toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final explorarFiltrados = _filtrar(_explorarEventos, _query);
    final tusEventosFiltrados = _filtrar(_tusEventos, _query);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Eventos',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Buscar evento específico',
                  hintStyle: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14.0,
                  ),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xFFF5F5F5),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 0,
                    vertical: 0,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  _FiltroChip(
                    label: 'Hoy',
                    seleccionado: _filtroSeleccionado == 'Hoy',
                    onTap: () => setState(() => _filtroSeleccionado = 'Hoy'),
                  ),
                  const SizedBox(width: 8),
                  _FiltroChip(
                    label: 'Semanal',
                    seleccionado: _filtroSeleccionado == 'Semanal',
                    onTap: () =>
                        setState(() => _filtroSeleccionado = 'Semanal'),
                  ),
                  const SizedBox(width: 8),
                  _FiltroChip(
                    label: 'Online',
                    seleccionado: _filtroSeleccionado == 'Online',
                    onTap: () => setState(() => _filtroSeleccionado = 'Online'),
                  ),
                  const SizedBox(width: 8),
                  _FiltroChip(
                    label: 'Presencial',
                    seleccionado: _filtroSeleccionado == 'Presencial',
                    onTap: () =>
                        setState(() => _filtroSeleccionado = 'Presencial'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Explorar eventos',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 240,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: explorarFiltrados.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final evento = explorarFiltrados[index];
                          return _ExplorarCard(
                            evento: evento,
                            primary: primary,
                            onVer: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DescripcionEventoPage(evento: evento),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),

                    const Text(
                      'Tus eventos',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Column(
                      children: tusEventosFiltrados
                          .map(
                            (e) => Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: _TusEventosCard(
                                evento: e,
                                primary: primary,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FiltroChip extends StatelessWidget {
  final String label;
  final bool seleccionado;
  final VoidCallback onTap;

  const _FiltroChip({
    Key? key,
    required this.label,
    required this.seleccionado,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final primary = const Color(0xFF1666D9);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: seleccionado ? primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: seleccionado ? Colors.transparent : primary,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: seleccionado ? Colors.white : primary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _ExplorarCard extends StatelessWidget {
  final Map<String, String> evento;
  final Color primary;
  final VoidCallback onVer;

  const _ExplorarCard({
    Key? key,
    required this.evento,
    required this.primary,
    required this.onVer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 190,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.asset(
                evento['imagen']!,
                height: 110,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      evento['titulo'] ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      evento['fecha'] ?? '',
                      style: TextStyle(fontSize: 11, color: Colors.grey[700]),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      height: 36,
                      child: ElevatedButton(
                        onPressed: onVer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        child: const Text(
                          'Ver',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TusEventosCard extends StatelessWidget {
  final Map<String, String> evento;
  final Color primary;

  const _TusEventosCard({Key? key, required this.evento, required this.primary})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              evento['imagen']!,
              height: 140,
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
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  evento['fecha'] ?? '',
                  style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                ),
                const SizedBox(height: 2),
                Text(
                  evento['lugar'] ?? '',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
