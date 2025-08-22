import 'package:flutter/material.dart';
import '../../widgets/app_drawer.dart';
import '../../config/app_config.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cambiar Contraseña'),
        backgroundColor: Color(AppConfig.appColors['primary']!),
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(),
      body: const Center(
        child: Text('Pantalla de Cambio de Contraseña - Requiere autenticación'),
      ),
    );
  }
}
