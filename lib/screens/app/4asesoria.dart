import 'package:flutter/material.dart';
import 'package:dominga/screens/app/searchbar.dart';
import 'package:dominga/screens/app/agendarasesoria1.dart';

class AsesoriaScreen extends StatelessWidget {
  static const routeName = '/asesoria';

  const AsesoriaScreen({super.key});

  Color get primary => const Color(0xFF1666D9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomSearchBar(),
              const SizedBox(height: 16),

              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Asesorías destacadas',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 1,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 22,
                            backgroundImage: NetworkImage(
                              'https://images.pexels.com/photos/2379004/pexels-photo-2379004.jpeg',
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Marketing avanzado',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Francisco Torres Vidal',
                                  style: TextStyle(color: Colors.black54),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'Ver más',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Aprende a manejar mejor tus ingresos aprovechando las herramientas digitales.',
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const AgendarAsesoria1(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text('Agendar'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Por categorías',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              _CategoriaItem(
                icon: Icons.folder_open,
                label: 'Formalización legal',
                primary: primary,
              ),
              const SizedBox(height: 12),
              _CategoriaItem(
                icon: Icons.bar_chart,
                label: 'Estrategia de precios',
                primary: primary,
              ),
              const SizedBox(height: 12),
              _CategoriaItem(
                icon: Icons.smartphone,
                label: 'Publicidad digital',
                primary: primary,
              ),
              const SizedBox(height: 12),
              _CategoriaItem(
                icon: Icons.store_mall_directory,
                label: 'Modelo de negocio',
                primary: primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoriaItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color primary;

  const _CategoriaItem({
    Key? key,
    required this.icon,
    required this.label,
    required this.primary,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF2D5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: primary, size: 26),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
