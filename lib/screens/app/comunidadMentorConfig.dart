import 'package:flutter/material.dart';
import 'mentorPerfil.dart';

class ComunidadMentorConfigPage extends StatefulWidget {
  const ComunidadMentorConfigPage({Key? key}) : super(key: key);

  @override
  State<ComunidadMentorConfigPage> createState() =>
      _ComunidadMentorConfigPageState();
}

class _ComunidadMentorConfigPageState extends State<ComunidadMentorConfigPage> {
  Color get primary => const Color(0xFF1666D9);

  bool _modoMentor = false;
  String? _areaSeleccionada;
  String? _modalidadSeleccionada;

  final List<String> _areas = const [
    'Legal, marketing, finanzas',
    'Diseño y marca',
    'Finanzas y contabilidad',
    'Operaciones y logística',
  ];

  final List<String> _modalidades = const ['Online', 'Presencial', 'Mixto'];

  @override
  Widget build(BuildContext context) {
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
        centerTitle: false,
        actions: const [
          Icon(Icons.share_outlined, color: Colors.black87),
          SizedBox(width: 4),
          Icon(Icons.more_vert, color: Colors.black87),
          SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Activar modo mentor',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Switch(
                      value: _modoMentor,
                      activeColor: Colors.white,
                      activeTrackColor: primary,
                      inactiveTrackColor: Colors.grey.shade300,
                      thumbColor: MaterialStateProperty.resolveWith((states) {
                        if (states.contains(MaterialState.selected)) {
                          return Colors.white;
                        }
                        return Colors.grey.shade400;
                      }),
                      onChanged: (val) {
                        setState(() => _modoMentor = val);
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _areaSeleccionada,
                    isExpanded: true,
                    hint: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Área de experiencia',
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Legal, marketing, finanzas',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                    icon: const Icon(Icons.keyboard_arrow_down_rounded),
                    items: _areas
                        .map(
                          (a) => DropdownMenuItem<String>(
                            value: a,
                            child: Text(
                              a,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      setState(() => _areaSeleccionada = val);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _modalidadSeleccionada,
                    isExpanded: true,
                    hint: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Modalidad',
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Configurar días y horarios',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                    icon: const Icon(Icons.keyboard_arrow_down_rounded),
                    items: _modalidades
                        .map(
                          (m) => DropdownMenuItem<String>(
                            value: m,
                            child: Text(
                              m,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      setState(() => _modalidadSeleccionada = val);
                    },
                  ),
                ),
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
                        builder: (_) => const MentorPerfilPage(),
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
                    'Guardar configuración',
                    style: TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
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
