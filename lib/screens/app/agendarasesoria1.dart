import 'package:flutter/material.dart';
import 'package:dominga/screens/app/crearAsesorias.dart';

class AgendarAsesoria1 extends StatelessWidget {
  const AgendarAsesoria1({super.key});

  Color get primary => const Color(0xFF1666D9);

  @override
  Widget build(BuildContext context) {
    final advisors = [
      {
        'name': 'Gregorio Karlezi',
        'role': 'Legal',
        'status': 'Online',
        'subtitle': 'Constitución y Formalización',
        'desc':
            'Formaliza tu empresa paso a paso y opera legalmente evitando errores comunes al emprender.',
        'rating': 4.5,
        'avatar': 'https://i.pravatar.cc/150?img=12',
      },
      {
        'name': 'Carlos Méndez',
        'role': 'Legal',
        'status': 'Online',
        'subtitle': 'Contratos y Protección Legal',
        'desc':
            'Redacta contratos claros, evita riesgos legales frecuentes y protege tus intereses como emprendedor en cada etapa.',
        'rating': 4.2,
        'avatar': 'https://i.pravatar.cc/150?img=8',
      },
      {
        'name': 'Stella Bozzo',
        'role': 'Legal',
        'status': 'Online',
        'subtitle': 'Constitución y Formalización',
        'desc':
            'Formaliza tu empresa, elige tipo jurídico y evita errores legales comunes.',
        'rating': 4.3,
        'avatar': 'https://i.pravatar.cc/150?img=5',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        title: const Text(
          'Formalización legal',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: advisors.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final a = advisors[index];

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            elevation: 1.5,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Fila avatar + nombre + chip Online
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundImage: NetworkImage(a['avatar'] as String),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    a['name'] as String,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              a['role'] as String,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFE4C4),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Online',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFCC7A00),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // subtítulo en negrita
                  Text(
                    a['subtitle'] as String,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // descripción
                  Text(
                    a['desc'] as String,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // rating + botón
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          // 5 estrellas azules/grises
                          Row(
                            children: List.generate(5, (i) {
                              final rating = a['rating'] as double;
                              return Icon(
                                Icons.star,
                                size: 16,
                                color: i < rating.round()
                                    ? primary
                                    : Colors.grey.shade300,
                              );
                            }),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            (a['rating'] as double).toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 36,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const CrearAsesoriasPage(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            foregroundColor: Colors.white,
                          ),
                          child: const Text(
                            'Ver asesoría',
                            style: TextStyle(fontSize: 13),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
