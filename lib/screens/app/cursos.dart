import 'package:flutter/material.dart';
import 'package:dominga/screens/app/searchbar.dart';
import 'package:dominga/screens/app/descripcioncurso.dart';

class CursosPage extends StatelessWidget {
  const CursosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomSearchBar(),
              const SizedBox(height: 12),

              const Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _CategoryChip(label: 'Marketing'),
                  _CategoryChip(label: 'Finanzas'),
                  _CategoryChip(label: 'Ventas'),
                  _CategoryChip(label: 'Legal'),
                  _CategoryChip(label: 'Publicidad'),
                  _CategoryChip(label: 'Branding'),
                  _CategoryChip(label: 'Packaging'),
                ],
              ),

              const SizedBox(height: 24),
              const Text(
                'Categorías destacadas',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              const _CategoriaDestacadaItem(
                icon: Icons.campaign_outlined,
                title: 'Marketing digital',
              ),
              const SizedBox(height: 12),
              const _CategoriaDestacadaItem(
                icon: Icons.attach_money_rounded,
                title: 'Finanzas básicas',
              ),
              const SizedBox(height: 12),
              const _CategoriaDestacadaItem(
                icon: Icons.balance_outlined,
                title: 'Legal & Formalización',
              ),
              const SizedBox(height: 12),
              const _CategoriaDestacadaItem(
                icon: Icons.photo_camera_outlined,
                title: 'Contenido & RRSS',
              ),

              const SizedBox(height: 24),
              const Text(
                'Mis cursos',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              _CursoCard(
                titulo: 'Impulsa tu marca',
                nivel: 'Nivel: Principiante',
                descripcion:
                    'Aprende a potenciar la identidad y presencia digital de tu marca para atraer a tus clientes ideales.',
                imageUrl:
                    'https://images.pexels.com/photos/1181675/pexels-photo-1181675.jpeg?auto=compress&cs=tinysrgb&w=600',
              ),
              const SizedBox(height: 12),

              _CursoCard(
                titulo: 'Formaliza tu negocio',
                nivel: 'Nivel: Intermedio',
                descripcion:
                    'Conoce los pasos clave para formalizar tu negocio, ordenar procesos internos y crecer de forma sostenible.',
                imageUrl:
                    'https://images.pexels.com/photos/3184291/pexels-photo-3184291.jpeg?auto=compress&cs=tinysrgb&w=600',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  const _CategoryChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1666D9)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          color: Color(0xFF1666D9),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _CategoriaDestacadaItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _CategoriaDestacadaItem({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: const Color(0xFFE3F0FF),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(icon, size: 26, color: const Color(0xFF1666D9)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}

class _CursoCard extends StatelessWidget {
  final String titulo;
  final String nivel;
  final String descripcion;
  final String imageUrl;

  const _CursoCard({
    required this.titulo,
    required this.nivel,
    required this.descripcion,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              imageUrl,
              height: 150,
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
                  titulo,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  nivel,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
                const SizedBox(height: 8),
                Text(
                  descripcion,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, height: 1.4),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 34,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DescripcionCursoPage(
                            titulo: titulo,
                            nivel: nivel,
                            descripcion: descripcion,
                            imageUrl: imageUrl,
                            fecha: '20/12/2025',
                            hora: '19:30 hrs',
                            idCurso: 'curso_formaliza_negocio',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text('Ver'),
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
