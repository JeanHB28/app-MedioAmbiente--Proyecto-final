import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../config/app_config.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return Drawer(
          child: Column(
            children: [
              // Header
              _buildHeader(context, authProvider),
              
              // Menu items
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _buildMainMenuItems(context),
                    if (authProvider.isLoggedIn) ...[
                      const Divider(),
                      _buildAuthenticatedMenuItems(context),
                    ],
                    const Divider(),
                    _buildBottomMenuItems(context, authProvider),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, AuthProvider authProvider) {
    return DrawerHeader(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.eco,
                  size: 30,
                  color: Color(AppConfig.appColors['primary']!),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ministerio de',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    Text(
                      'Medio Ambiente',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (authProvider.isLoggedIn && authProvider.user != null)
            Text(
              'Bienvenido, ${authProvider.user!.nombre}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            )
          else
            Text(
              'República Dominicana',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 14,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMainMenuItems(BuildContext context) {
    return Column(
      children: [
        _buildMenuItem(
          context,
          icon: Icons.home,
          title: 'Inicio',
          onTap: () => context.go('/home'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.info,
          title: 'Sobre Nosotros',
          onTap: () => context.go('/about-us'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.room_service,
          title: 'Servicios',
          onTap: () => context.go('/services'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.article,
          title: 'Noticias Ambientales',
          onTap: () => context.go('/news'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.video_library,
          title: 'Videos Educativos',
          onTap: () => context.go('/videos'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.park,
          title: 'Áreas Protegidas',
          onTap: () => context.go('/protected-areas'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.map,
          title: 'Mapa de Áreas',
          onTap: () => context.go('/protected-areas-map'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.eco,
          title: 'Medidas Ambientales',
          onTap: () => context.go('/environmental-measures'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.group,
          title: 'Equipo del Ministerio',
          onTap: () => context.go('/team'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.volunteer_activism,
          title: 'Voluntariado',
          onTap: () => context.go('/volunteer'),
        ),
      ],
    );
  }

  Widget _buildAuthenticatedMenuItems(BuildContext context) {
    return Column(
      children: [
        _buildMenuItem(
          context,
          icon: Icons.gavel,
          title: 'Normativas Ambientales',
          onTap: () => context.go('/regulations'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.report_problem,
          title: 'Reportar Daño',
          onTap: () => context.go('/report-damage'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.list_alt,
          title: 'Mis Reportes',
          onTap: () => context.go('/my-reports'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.map,
          title: 'Mapa de Reportes',
          onTap: () => context.go('/reports-map'),
        ),
        _buildMenuItem(
          context,
          icon: Icons.lock,
          title: 'Cambiar Contraseña',
          onTap: () => context.go('/change-password'),
        ),
      ],
    );
  }

  Widget _buildBottomMenuItems(BuildContext context, AuthProvider authProvider) {
    return Column(
      children: [
        _buildMenuItem(
          context,
          icon: Icons.code,
          title: 'Acerca de',
          onTap: () => context.go('/developer-team'),
        ),

        if (!authProvider.isLoggedIn)
          _buildMenuItem(
            context,
            icon: Icons.login,
            title: 'Iniciar Sesión',
            onTap: () => context.go('/login'),
          )
        else
          _buildMenuItem(
            context,
            icon: Icons.logout,
            title: 'Cerrar Sesión',
            onTap: () => _showLogoutDialog(context, authProvider),
          ),

      ],
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: Color(AppConfig.appColors['primary']!),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Cerrar Sesión'),
          content: const Text('¿Estás seguro de que deseas cerrar sesión?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                authProvider.logout();
                context.go('/home');
              },
              child: const Text('Cerrar Sesión'),
            ),
          ],
        );
      },
    );
  }


}