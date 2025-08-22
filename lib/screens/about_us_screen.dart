import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/app_drawer.dart';
import '../providers/api_provider.dart';
import '../models/video_model.dart';
import '../config/app_config.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  VideoModel? _institutionalVideo;

  @override
  void initState() {
    super.initState();
    _loadInstitutionalVideo();
  }

  void _loadInstitutionalVideo() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final apiProvider = Provider.of<ApiProvider>(context, listen: false);
      apiProvider.loadVideos().then((_) {
    
        final videos = apiProvider.videos;
        if (videos.isNotEmpty && mounted) {
          setState(() {
            _institutionalVideo = videos.first;
          });
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sobre Nosotros'),
        elevation: 0,
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
                      mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeroSection(),
            

            _buildVideoSection(),
            

            _buildHistorySection(),
            

            _buildMissionVisionSection(),
            

            _buildAchievementsSection(),
            

            _buildContactSection(),
            

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      height: 250,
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
      child: Stack(
        children: [
  
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.3),
                  ],
                ),
              ),
            ),
          ),
          
  
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.eco,
                  size: 60,
                  color: Colors.white,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Ministerio de Medio Ambiente',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'República Dominicana',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Comprometidos con la protección y conservación del medio ambiente para las generaciones presentes y futuras.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoSection() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Conócenos',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
                      const SizedBox(height: 6),
          Text(
            'Mira este video para conocer más sobre nuestra institución',
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[600],
            ),
          ),
                      const SizedBox(height: 12),
          
          if (_institutionalVideo != null)
            _buildVideoCard(_institutionalVideo!)
          else
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildVideoCard(VideoModel video) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _launchVideo(video.url),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // Optimización para evitar overflow
          children: [
            // Video thumbnail
            AspectRatio(
              aspectRatio: 16 / 9, // Usar AspectRatio en lugar de altura fija
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                      color: Color(AppConfig.appColors['primary']!).withValues(alpha: 0.1),
                    ),
                    child: video.thumbnail.isNotEmpty
                        ? ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                            child: Image.network(
                              video.thumbnail,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => _buildDefaultThumbnail(),
                            ),
                          )
                        : _buildDefaultThumbnail(),
                  ),
                  // Play button overlay
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        color: Colors.black.withValues(alpha: 0.3),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.play_circle_fill,
                          color: Colors.white,
                          size: 60,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Video info
            Padding(
              padding: const EdgeInsets.all(12), // Reducido de 16 a 12
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min, // Optimización
                children: [
                  Text(
                    video.titulo,
                    style: const TextStyle(
                      fontSize: 15, // Reducido ligeramente
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1, // Reducido de 2 a 1 línea
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4), // Reducido de 8 a 4
                  Text(
                    video.descripcion,
                    style: TextStyle(
                      fontSize: 13, // Reducido de 14 a 13
                      color: Colors.grey[600],
                    ),
                    maxLines: 2, // Reducido de 3 a 2 líneas
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        video.duracionFormateada,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefaultThumbnail() {
    return Container(
      color: Color(AppConfig.appColors['primary']!).withValues(alpha: 0.1),
      child: Center(
        child: Icon(
          Icons.video_library,
          color: Color(AppConfig.appColors['primary']!),
          size: 60,
        ),
      ),
    );
  }

  Future<void> _launchVideo(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        _showErrorSnackBar('No se puede reproducir el video');
      }
    } catch (e) {
      _showErrorSnackBar('Error al reproducir el video: $e');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  Widget _buildHistorySection() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nuestra Historia',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'El Ministerio de Medio Ambiente y Recursos Naturales de la República Dominicana fue creado con el objetivo de garantizar la protección y conservación del medio ambiente.',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Desde nuestros inicios, hemos trabajado incansablemente para:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildBulletPoint('Proteger la biodiversidad nacional'),
                  _buildBulletPoint('Promover el desarrollo sostenible'),
                  _buildBulletPoint('Educar sobre la importancia del medio ambiente'),
                  _buildBulletPoint('Implementar políticas ambientales efectivas'),
                  _buildBulletPoint('Conservar nuestros recursos naturales'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMissionVisionSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Mission
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(AppConfig.appColors['primary']!).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.flag,
                          color: Color(AppConfig.appColors['primary']!),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Nuestra Misión',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Formular, adoptar, dirigir, coordinar, ejecutar y supervisar las políticas nacionales sobre medio ambiente y recursos naturales, así como vigilar y controlar el cumplimiento de las leyes, reglamentos y normas ambientales.',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Vision
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(AppConfig.appColors['secondary']!).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.visibility,
                          color: Color(AppConfig.appColors['secondary']!),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Nuestra Visión',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Ser una institución líder en la gestión ambiental, reconocida por su efectividad en la protección del medio ambiente y la promoción del desarrollo sostenible en la República Dominicana.',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection() {
    final achievements = [
      {
        'icon': Icons.park,
        'title': 'Áreas Protegidas',
        'description': 'Más de 120 áreas protegidas bajo nuestra gestión',
      },
      {
        'icon': Icons.forest,
        'title': 'Reforestación',
        'description': 'Miles de árboles plantados anualmente',
      },
      {
        'icon': Icons.school,
        'title': 'Educación Ambiental',
        'description': 'Programas educativos en todo el país',
      },
      {
        'icon': Icons.water,
        'title': 'Protección de Cuencas',
        'description': 'Conservación de recursos hídricos',
      },
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nuestros Logros',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
            ),
            itemCount: achievements.length,
            itemBuilder: (context, index) {
              final achievement = achievements[index];
              return Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        achievement['icon'] as IconData,
                        size: 40,
                        color: Color(AppConfig.appColors['primary']!),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        achievement['title'] as String,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        achievement['description'] as String,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection() {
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
            Icons.contact_phone,
            size: 48,
            color: Colors.white,
          ),
          const SizedBox(height: 16),
          const Text(
            'Contáctanos',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildContactItem(Icons.location_on, 'Av. Máximo Gómez, Santo Domingo'),
          _buildContactItem(Icons.phone, '(809) 567-4300'),
          _buildContactItem(Icons.email, 'info@medioambiente.gob.do'),
          _buildContactItem(Icons.web, 'www.medioambiente.gob.do'),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: Color(AppConfig.appColors['primary']!),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

