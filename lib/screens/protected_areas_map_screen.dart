import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../widgets/app_drawer.dart';
import '../providers/api_provider.dart';
import '../models/area_protegida_model.dart';
import '../config/app_config.dart';

class ProtectedAreasMapScreen extends StatefulWidget {
  const ProtectedAreasMapScreen({super.key});

  @override
  State<ProtectedAreasMapScreen> createState() => _ProtectedAreasMapScreenState();
}

class _ProtectedAreasMapScreenState extends State<ProtectedAreasMapScreen> {
  AreaProtegidaModel? selectedArea;
  bool showAreasList = false;

  @override
  void initState() {
    super.initState();
    // Load protected areas after build is complete
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<ApiProvider>(context, listen: false).loadAreasProtegidas();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa de Áreas Protegidas'),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(showAreasList ? Icons.map : Icons.list),
            onPressed: () {
              setState(() {
                showAreasList = !showAreasList;
              });
            },
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Consumer<ApiProvider>(
        builder: (context, apiProvider, child) {
          if (apiProvider.isLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Cargando áreas protegidas...'),
                ],
              ),
            );
          }

          if (apiProvider.errorMessage != null) {
            return _buildErrorWidget(apiProvider);
          }

          final areasProtegidas = apiProvider.areasProtegidas;

          if (areasProtegidas.isEmpty) {
            return _buildEmptyWidget();
          }

          return Stack(
            children: [
              // Map view (simulated)
              if (!showAreasList) _buildMapView(areasProtegidas),
              
              // List view
              if (showAreasList) _buildListView(areasProtegidas),
              
              // Area details overlay
              if (selectedArea != null && !showAreasList)
                _buildAreaDetailsOverlay(),
            ],
          );
        },
      ),
      floatingActionButton: !showAreasList ? FloatingActionButton(
        onPressed: () => context.push('/protected-areas'),
        tooltip: 'Ver lista',
        child: const Icon(Icons.list),
      ) : null,
    );
  }

  Widget _buildMapView(List<AreaProtegidaModel> areas) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.green[100]!,
            Colors.green[300]!,
          ],
        ),
      ),
      child: Stack(
        children: [
          // Background map pattern
          Positioned.fill(
            child: CustomPaint(
              painter: MapBackgroundPainter(),
            ),
          ),
          
          // Area markers
          ...areas.asMap().entries.map((entry) {
            final index = entry.key;
            final area = entry.value;
            
            // Simulate different positions based on coordinates
            final left = (area.latitud % 1) * MediaQuery.of(context).size.width * 0.8 + 50;
            final top = (area.longitud % 1) * MediaQuery.of(context).size.height * 0.6 + 100;
            
            return Positioned(
              left: left,
              top: top,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedArea = selectedArea?.id == area.id ? null : area;
                  });
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: selectedArea?.id == area.id 
                        ? Color(AppConfig.appColors['accent']!)
                        : Color(AppConfig.appColors['primary']!),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
          
          // Map controls
          Positioned(
            top: 16,
            right: 16,
            child: Column(
              children: [
                _buildMapControl(Icons.zoom_in, () {}),
                const SizedBox(height: 8),
                _buildMapControl(Icons.zoom_out, () {}),
                const SizedBox(height: 8),
                _buildMapControl(Icons.my_location, () {}),
              ],
            ),
          ),
          
          // Legend
          Positioned(
            bottom: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Color(AppConfig.appColors['primary']!),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Áreas Protegidas',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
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

  Widget _buildMapControl(IconData icon, VoidCallback onPressed) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon),
        onPressed: onPressed,
        iconSize: 20,
      ),
    );
  }

  Widget _buildListView(List<AreaProtegidaModel> areas) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: areas.length,
      itemBuilder: (context, index) {
        final area = areas[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(AppConfig.appColors['primary']!),
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              area.nombre,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(area.tipo),
                const SizedBox(height: 4),
                Text(
                  '${area.latitud.toStringAsFixed(4)}, ${area.longitud.toStringAsFixed(4)}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              setState(() {
                selectedArea = area;
                showAreasList = false;
              });
            },
          ),
        );
      },
    );
  }

  Widget _buildAreaDetailsOverlay() {
    if (selectedArea == null) return const SizedBox.shrink();

    return Positioned(
      bottom: 16,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    selectedArea!.nombre,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    setState(() {
                      selectedArea = null;
                    });
                  },
                ),
              ],
            ),
            
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Color(AppConfig.appColors['secondary']!),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                selectedArea!.tipo,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            
            const SizedBox(height: 8),
            Text(
              selectedArea!.descripcion,
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 14,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.gps_fixed,
                  size: 16,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 4),
                Text(
                  '${selectedArea!.latitud.toStringAsFixed(6)}, ${selectedArea!.longitud.toStringAsFixed(6)}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/protected-areas'),
                    icon: const Icon(Icons.info_outline, size: 18),
                    label: const Text('Ver Detalles'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorWidget(ApiProvider apiProvider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Error al cargar el mapa',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              apiProvider.errorMessage!,
              style: TextStyle(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => apiProvider.loadAreasProtegidas(),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyWidget() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.map_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No hay áreas protegidas disponibles',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Las áreas aparecerán en el mapa cuando estén disponibles',
              style: TextStyle(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class MapBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green.withValues(alpha: 0.1)
      ..strokeWidth = 1;

    // Draw grid pattern
    for (double i = 0; i < size.width; i += 50) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i, size.height),
        paint,
      );
    }

    for (double i = 0; i < size.height; i += 50) {
      canvas.drawLine(
        Offset(0, i),
        Offset(size.width, i),
        paint,
      );
    }

    // Draw some decorative elements (rivers, mountains)
    final decorativePaint = Paint()
      ..color = Colors.blue.withValues(alpha: 0.3)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    // Simulate a river
    final path = Path();
    path.moveTo(0, size.height * 0.3);
    path.quadraticBezierTo(
      size.width * 0.3, size.height * 0.5,
      size.width * 0.6, size.height * 0.4,
    );
    path.quadraticBezierTo(
      size.width * 0.8, size.height * 0.3,
      size.width, size.height * 0.6,
    );
    
    canvas.drawPath(path, decorativePaint);

    // Draw mountain shapes
    final mountainPaint = Paint()
      ..color = Colors.brown.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;

    final mountainPath = Path();
    mountainPath.moveTo(size.width * 0.1, size.height * 0.8);
    mountainPath.lineTo(size.width * 0.2, size.height * 0.6);
    mountainPath.lineTo(size.width * 0.3, size.height * 0.8);
    mountainPath.close();
    
    canvas.drawPath(mountainPath, mountainPaint);

    final mountainPath2 = Path();
    mountainPath2.moveTo(size.width * 0.7, size.height * 0.9);
    mountainPath2.lineTo(size.width * 0.8, size.height * 0.7);
    mountainPath2.lineTo(size.width * 0.9, size.height * 0.9);
    mountainPath2.close();
    
    canvas.drawPath(mountainPath2, mountainPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

