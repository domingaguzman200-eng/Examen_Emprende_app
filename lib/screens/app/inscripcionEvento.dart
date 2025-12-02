import 'package:flutter/material.dart';
import 'confirmacionInscripcionEvento.dart';

class InscripcionEventoPage extends StatefulWidget {
  final Map<String, String> evento;

  const InscripcionEventoPage({Key? key, required this.evento})
    : super(key: key);

  @override
  State<InscripcionEventoPage> createState() => _InscripcionEventoPageState();
}

class _InscripcionEventoPageState extends State<InscripcionEventoPage> {
  Color get primary => const Color(0xFF1666D9);

  final _nombreCtrl = TextEditingController();
  final _correoCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();

  String _parteComunidad = 'si';

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _correoCtrl.dispose();
    _telefonoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final evento = widget.evento;
    final titulo = evento['titulo'] ?? 'Conferencia Marketing Digital';
    final fecha = evento['fecha'] ?? 'Vie, 24 Mayo, 10:00';
    final lugar = evento['lugar'] ?? 'Apoquindo 5672';
    final imagen = evento['imagen'];
    final descripcionCorta =
        evento['descripcionCorta'] ??
        'Descubre cómo potenciar tu marca y negocio online con estrategias de marketing simples y efectivas.';
    final etiqueta = evento['etiqueta'] ?? 'Evento presencial';

    Widget imagenWidget;
    if (imagen != null && imagen.startsWith('http')) {
      imagenWidget = Image.network(
        imagen,
        width: double.infinity,
        height: 120,
        fit: BoxFit.cover,
      );
    } else if (imagen != null) {
      imagenWidget = Image.asset(
        imagen,
        width: double.infinity,
        height: 120,
        fit: BoxFit.cover,
      );
    } else {
      imagenWidget = Container(height: 120, color: primary.withOpacity(0.1));
    }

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
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: imagenWidget,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            titulo,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            fecha,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[700],
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            lugar,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: primary),
                            ),
                            child: Text(
                              etiqueta,
                              style: TextStyle(fontSize: 11, color: primary),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            descripcionCorta,
                            style: const TextStyle(fontSize: 13, height: 1.4),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              _CampoTexto(label: 'Nombre Completo', controller: _nombreCtrl),
              const SizedBox(height: 12),
              _CampoTexto(
                label: 'Correo Electronico',
                controller: _correoCtrl,
                teclado: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              _CampoTexto(
                label: 'Teléfono',
                controller: _telefonoCtrl,
                teclado: TextInputType.phone,
              ),
              const SizedBox(height: 24),

              const Text(
                '¿Ya eres parte de la comunidad?',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              Column(
                children: [
                  RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    value: 'si',
                    groupValue: _parteComunidad,
                    activeColor: primary,
                    title: const Text('Sí'),
                    onChanged: (value) {
                      setState(() => _parteComunidad = value ?? 'si');
                    },
                  ),
                  RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    value: 'no',
                    groupValue: _parteComunidad,
                    activeColor: primary,
                    title: const Text('No'),
                    onChanged: (value) {
                      setState(() => _parteComunidad = value ?? 'no');
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ConfirmacionInscripcionEventoPage(
                          evento: {
                            'titulo': titulo,
                            'fecha': fecha,
                            'lugar': lugar,
                            'imagen': imagen ?? '',
                            'etiqueta': etiqueta,
                          },
                        ),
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
                    'Confirmar inscripción',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CampoTexto extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType teclado;

  const _CampoTexto({
    Key? key,
    required this.label,
    required this.controller,
    this.teclado = TextInputType.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: teclado,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(fontSize: 14, color: Colors.grey),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}
