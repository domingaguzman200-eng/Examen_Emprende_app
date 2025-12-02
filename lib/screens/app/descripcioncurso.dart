import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:dominga/screens/app/confirmacioncurso.dart';

class DescripcionCursoPage extends StatelessWidget {
  final String idCurso;
  final String titulo;
  final String nivel;
  final String descripcion;
  final String imageUrl;
  final String fecha;
  final String hora;

  const DescripcionCursoPage({
    super.key,
    required this.idCurso,
    required this.titulo,
    required this.nivel,
    required this.descripcion,
    required this.imageUrl,
    required this.fecha,
    required this.hora,
  });

  Future<void> _inscribirse(BuildContext context) async {
    try {
      await FirebaseFirestore.instance.collection('InscripcionesCursos').add({
        'cursoId': idCurso,
        'titulo': titulo,
        'nivel': nivel,
        'fecha': fecha,
        'hora': hora,
        'createdAt': FieldValue.serverTimestamp(),
      });

      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ConfirmacionCursoPage()),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error al inscribirte: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(height: 8),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        imageUrl,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text(
                      titulo,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      nivel,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text(
                      descripcion,
                      style: const TextStyle(fontSize: 14, height: 1.5),
                    ),
                    const SizedBox(height: 24),

                    const Text(
                      'Reseñas',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),

                    const _ResenaItem(
                      nombre: 'Javiera Martínez',
                      texto:
                          'Muy claro y fácil de seguir. Aprendí a usar el administrador de anuncios de forma práctica. ¡Recomiendo 100%!',
                    ),
                    const SizedBox(height: 12),
                    const _ResenaItem(
                      nombre: 'Juan Antonio Urzúa',
                      texto:
                          'Me ayudó a estructurar mejor mis campañas. Ideal para emprendedores con poco presupuesto.',
                    ),
                    const SizedBox(height: 90),
                  ],
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 6,
                    offset: Offset(0, -2),
                    color: Colors.black12,
                  ),
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () => _inscribirse(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1666D9),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  child: const Text(
                    'Inscribirse',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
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

class _ResenaItem extends StatelessWidget {
  final String nombre;
  final String texto;

  const _ResenaItem({required this.nombre, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(radius: 18, child: Icon(Icons.person)),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                nombre,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(texto, style: const TextStyle(fontSize: 13, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }
}
