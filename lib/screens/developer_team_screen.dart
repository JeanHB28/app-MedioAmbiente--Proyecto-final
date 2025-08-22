import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/app_drawer.dart';
import '../config/app_config.dart';

class DeveloperTeamScreen extends StatelessWidget {
  const DeveloperTeamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acerca de'),
        elevation: 0,
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header section
            _buildHeaderSection(),
            
            // App info
            _buildAppInfoSection(),
            
            // Developer team
            _buildDeveloperTeamSection(),
            
            // Contact section
            _buildContactSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      padding: const EdgeInsets.all(24),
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
      child: Column(
        children: [
          Container(
            width: 350,
            height: 350,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(45),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 30,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            child: Icon(
              Icons.eco,
              size: 250,
              color: Color(AppConfig.appColors['primary']!),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            AppConfig.appName,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Versión ${AppConfig.appVersion}',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppInfoSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sobre la Aplicación',
            style: TextStyle(
              fontSize: 22,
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
                    'Esta aplicación móvil fue desarrollada para el Ministerio de Medio Ambiente de República Dominicana con el objetivo de promover la conciencia ambiental y facilitar el acceso a información y servicios relacionados con la protección del medio ambiente.',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Características principales:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildFeatureItem('Información sobre áreas protegidas'),
                  _buildFeatureItem('Noticias ambientales actualizadas'),
                  _buildFeatureItem('Videos educativos sobre medio ambiente'),
                  _buildFeatureItem('Servicios del ministerio'),
                  _buildFeatureItem('Sistema de reportes de daños ambientales'),
                  _buildFeatureItem('Programa de voluntariado'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeveloperTeamSection() {
    final teamData = AppConfig.developerTeam;
    final members = teamData['members'] as List<Map<String, dynamic>>;

    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            teamData['teamName'] as String,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...members.map((member) => _buildDeveloperCard(member)),
        ],
      ),
    );
  }

  Widget _buildDeveloperCard(Map<String, dynamic> member) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Profile image
            CircleAvatar(
              radius: 40,
              backgroundColor: Color(AppConfig.appColors['primary']!).withValues(alpha: 0.1),
              backgroundImage: AssetImage(member['photo'] as String),
              child: member['photo'] != null
                  ? null
                  : Icon(
                      Icons.person,
                      size: 40,
                      color: Color(AppConfig.appColors['primary']!),
                    ),
            ),
            const SizedBox(width: 20),
            
            // Developer info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member['name'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Matrícula: ${member['matricula']}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // Contact buttons
                  Row(
                    children: [
                      // Phone button
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _makePhoneCall(member['phone'] as String),
                          icon: const Icon(Icons.phone, size: 16),
                          label: const Text('Llamar', style: TextStyle(fontSize: 12)),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      
                      // Telegram button
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _openTelegram(member['telegram'] as String),
                          icon: const Icon(Icons.telegram, size: 16),
                          label: const Text('Telegram', style: TextStyle(fontSize: 12)),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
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

  Widget _buildContactSection() {
    return Container(
      margin: const EdgeInsets.all(24),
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
            Icons.code,
            size: 48,
            color: Colors.white,
          ),
          const SizedBox(height: 16),
          const Text(
            'Desarrollado con 💚',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Utilizando Flutter y las mejores prácticas de desarrollo móvil',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => _launchUrl(AppConfig.apiDocUrl),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Color(AppConfig.appColors['primary']!),
            ),
            child: const Text('Ver Documentación API'),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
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
              style: const TextStyle(fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      throw Exception('Could not launch phone call to $phoneNumber');
    }
  }

  Future<void> _openTelegram(String telegramUsername) async {
    final Uri telegramUri = Uri.parse('https://t.me/${telegramUsername.replaceFirst('@', '')}');
    if (await canLaunchUrl(telegramUri)) {
      await launchUrl(telegramUri, mode: LaunchMode.externalApplication);
    } else {
      throw Exception('Could not open Telegram for $telegramUsername');
    }
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw Exception('Could not launch $url');
    }
  }
}

