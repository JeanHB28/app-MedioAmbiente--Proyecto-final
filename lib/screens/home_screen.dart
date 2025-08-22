import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:go_router/go_router.dart';
import '../widgets/app_drawer.dart';
import '../config/app_config.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final List<Map<String, dynamic>> _sliderData = [
    {
      'image': 'assets/images/environment1.jpg',
      'title': 'Protegiendo Nuestro Medio Ambiente',
      'description': 'Trabajamos juntos para preservar la biodiversidad y los recursos naturales de República Dominicana.',
    },
    {
      'image': 'assets/images/environment2.jpg',
      'title': 'Educación Ambiental',
      'description': 'Promovemos la conciencia ambiental a través de programas educativos y campañas de sensibilización.',
    },
    {
      'image': 'assets/images/environment3.jpg',
      'title': 'Desarrollo Sostenible',
      'description': 'Implementamos políticas que equilibran el crecimiento económico con la protección ambiental.',
    },
    {
      'image': 'assets/images/environment4.jpg',
      'title': 'Áreas Protegidas',
      'description': 'Conservamos nuestros parques nacionales y reservas naturales para las futuras generaciones.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        elevation: 0,
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildImageSlider(),
            
            _buildQuickActions(context),
            
            _buildFeaturesSection(context),
            
            _buildMinistryInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSlider() {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: CarouselSlider(
        options: CarouselOptions(
          height: 280,
          autoPlay: true,
          autoPlayInterval: const Duration(seconds: 5),
          enlargeCenterPage: true,
          viewportFraction: 1.0,
          onPageChanged: (index, reason) {
          },
        ),
        items: _sliderData.map((slide) {
          return Builder(
            builder: (BuildContext context) {
              return Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(AppConfig.appColors['primary']!).withValues(alpha: 0.8),
                      Color(AppConfig.appColors['secondary']!).withValues(alpha: 0.9),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(AppConfig.appColors['primary']!),
                            Color(AppConfig.appColors['secondary']!),
                          ],
                        ),
                      ),
                    ),
                    
                    Positioned.fill(
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              slide['title'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              slide['description'],
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 16,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      {
        'icon': Icons.report_problem,
        'title': 'Reportar',
        'subtitle': 'Daño Ambiental',
        'route': '/report-damage',
        'color': Colors.red,
      },
      {
        'icon': Icons.park,
        'title': 'Áreas',
        'subtitle': 'Protegidas',
        'route': '/protected-areas',
        'color': Colors.green,
      },
      {
        'icon': Icons.article,
        'title': 'Noticias',
        'subtitle': 'Ambientales',
        'route': '/news',
        'color': Colors.blue,
      },
      {
        'icon': Icons.volunteer_activism,
        'title': 'Ser',
        'subtitle': 'Voluntario',
        'route': '/volunteer',
        'color': Colors.orange,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Acciones Rápidas',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: actions.map((action) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _buildActionCard(
                    context,
                    action['icon'] as IconData,
                    action['title'] as String,
                    action['subtitle'] as String,
                    action['route'] as String,
                    action['color'] as Color,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    String route,
    Color color,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => context.go(route),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 28,
                  color: color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturesSection(BuildContext context) {
    final features = [
      {
        'icon': Icons.eco,
        'title': 'Medidas Ambientales',
        'description': 'Conoce las acciones que puedes tomar para cuidar el medio ambiente',
        'route': '/environmental-measures',
      },
      {
        'icon': Icons.video_library,
        'title': 'Videos Educativos',
        'description': 'Aprende sobre reciclaje, conservación y biodiversidad',
        'route': '/videos',
      },
      {
        'icon': Icons.group,
        'title': 'Nuestro Equipo',
        'description': 'Conoce al personal del Ministerio de Medio Ambiente',
        'route': '/team',
      },
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Características Destacadas',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...features.map((feature) => _buildFeatureCard(
            context,
            feature['icon'] as IconData,
            feature['title'] as String,
            feature['description'] as String,
            feature['route'] as String,
          )),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    IconData icon,
    String title,
    String description,
    String route,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Color(AppConfig.appColors['primary']!).withValues(alpha: 0.1),
          child: Icon(
            icon,
            color: Color(AppConfig.appColors['primary']!),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => context.go(route),
      ),
    );
  }

  Widget _buildMinistryInfo() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(AppConfig.appColors['primary']!),
            Color(AppConfig.appColors['secondary']!),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.eco,
            size: 48,
            color: Colors.white,
          ),
          const SizedBox(height: 16),
          const Text(
            'Ministerio de Medio Ambiente',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Comprometidos con la protección y conservación del medio ambiente en República Dominicana',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 16,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.go('/about-us'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Color(AppConfig.appColors['primary']!),
            ),
            child: const Text('Conoce Más'),
          ),
        ],
      ),
    );
  }
}
