import 'package:flutter/material.dart';
import '../../widgets/app_drawer.dart';
import '../../config/app_config.dart';

class RegulationsScreen extends StatelessWidget {
  const RegulationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Normativas Ambientales'),
        backgroundColor: Color(AppConfig.appColors['primary']!),
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(),
      body: const Center(
        child: Text('Pantalla de Normativas - Requiere autenticación'),
      ),
    );
  }
}
