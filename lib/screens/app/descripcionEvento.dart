import 'package:flutter/material.dart';
import 'inscripcionEvento.dart';

class DescripcionEventoPage extends StatelessWidget {
  final Map<String, String> evento;

  const DescripcionEventoPage({Key? key, required this.evento})
    : super(key: key);

  Color get primary => const Color(0xFF1666D9);

  @override
  Widget build(BuildContext context) {
    final titulo = evento['titulo'] ?? '';
    final fecha = evento['fecha'] ?? 'Viernes 24 de Mayo';
    final modalidad = evento['tipo'] ?? 'Evento online';
    final asistentes = evento['asistentes'] ?? '166 asistentes';
    final organizador =
        evento['organizador'] ?? 'Organizado por Comunidad Emprende+';
    final asset = evento['asset'] ?? 'assets/images/nav/eventos/marketing.png';
    final lugar = evento['lugar'] ?? 'Apoquindo 5672';

    const descripcionCorta =
        'Descubre cómo potenciar tu marca y negocio online con estrategias de '
        'marketing simples y efectivas.';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        asset,
                        width: double.infinity,
                        height: 160,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text(
                      titulo,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _ChipTexto(texto: modalidad),
                        _ChipTexto(texto: fecha),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _ChipTexto(texto: asistentes),
                            const SizedBox(width: 6),
                            _ChipTexto(texto: organizador),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    const Text(
                      'Speakers confirmados',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const _SpeakerLinea(
                      nombre: 'Valentina Ríos',
                      rol: 'Estratega de marca',
                    ),
                    const _SpeakerLinea(
                      nombre: 'Pablo Contreras',
                      rol: 'Consultor de ads',
                    ),
                    const _SpeakerLinea(
                      nombre: 'Laura Espinoza',
                      rol: 'Fundadora',
                    ),
                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _TabTexto(texto: 'Descripción', activo: true),
                        _TabTexto(texto: 'Comentarios', activo: false),
                        _TabTexto(texto: 'Red', activo: false),
                      ],
                    ),
                    const Divider(),
                    const SizedBox(height: 12),

                    const Text(
                      'Descubre herramientas prácticas para posicionar tu marca personal '
                      'y atraer clientes en el entorno digital. Aprende a crear campañas '
                      'efectivas en redes sociales, definir tu propuesta de valor y aprovechar '
                      'casos reales de éxito para aplicar estrategias claras, accesibles y '
                      'adaptadas a emprendedores.',
                      style: TextStyle(fontSize: 14, height: 1.5),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 24.0),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => InscripcionEventoPage(
                          evento: {
                            'titulo': titulo,
                            'fecha': fecha,
                            'lugar': lugar,
                            'imagen': asset,
                            'descripcionCorta': descripcionCorta,
                          },
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text(
                    'Inscribirse',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChipTexto extends StatelessWidget {
  final String texto;

  const _ChipTexto({Key? key, required this.texto}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F4F7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(texto, style: const TextStyle(fontSize: 12)),
    );
  }
}

class _SpeakerLinea extends StatelessWidget {
  final String nombre;
  final String rol;

  const _SpeakerLinea({Key? key, required this.nombre, required this.rol})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: RichText(
        text: TextSpan(
          text: nombre,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
          children: [
            const TextSpan(text: ' · '),
            TextSpan(
              text: rol,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabTexto extends StatelessWidget {
  final String texto;
  final bool activo;

  const _TabTexto({Key? key, required this.texto, required this.activo})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colorActivo = const Color(0xFF1666D9);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          texto,
          style: TextStyle(
            fontSize: 13,
            fontWeight: activo ? FontWeight.w600 : FontWeight.w400,
            color: activo ? colorActivo : Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        if (activo) Container(height: 2, width: 60, color: colorActivo),
      ],
    );
  }
}
