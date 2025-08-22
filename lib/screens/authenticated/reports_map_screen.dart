import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/app_drawer.dart';
import '../../config/app_config.dart';
import '../../providers/auth_provider.dart';
import '../../providers/reportes_provider.dart';
import '../../models/reporte_model.dart';

class ReportsMapScreen extends StatefulWidget {
  const ReportsMapScreen({super.key});

  @override
  State<ReportsMapScreen> createState() => _ReportsMapScreenState();
}

class _ReportsMapScreenState extends State<ReportsMapScreen> {
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};
  Position? _currentPosition;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeMap();
  }

  Future<void> _initializeMap() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showErrorDialog(
          'Los servicios de ubicación están deshabilitados.\n'
          'Por favor habilita el GPS en la configuración de tu dispositivo.',
        );
        setState(() {
          _isLoading = false;
        });
        return;
      }

      // Get current location
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        _showErrorDialog(
          'Los permisos de ubicación están permanentemente denegados.\n'
          'Ve a Configuración > Aplicaciones > proyecto_final > Permisos y habilita la ubicación.',
        );
        setState(() {
          _isLoading = false;
        });
        return;
      }

      if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
        try {
          Position position = await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
              timeLimit: Duration(seconds: 15),
            ),
          );
          setState(() {
            _currentPosition = position;
          });
        } catch (e) {
          if (e.toString().contains('timeout')) {
            _showErrorDialog(
              'Tiempo de espera agotado al obtener ubicación.\n'
              'El mapa se centrará en Santo Domingo, República Dominicana.',
            );
          } else {
            _showErrorDialog(
              'No se pudo obtener tu ubicación actual.\n'
              'El mapa se centrará en Santo Domingo, República Dominicana.',
            );
          }
        }
      }

      // Load reports
      await _loadReports();
    } catch (e) {
      _showErrorDialog('Error al inicializar el mapa: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _loadReports() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    if (authProvider.isLoggedIn && authProvider.token != null) {
      final reportesProvider = Provider.of<ReportesProvider>(context, listen: false);
      await reportesProvider.loadMisReportes(authProvider.token!);
      _createMarkers();
    }
  }

  void _createMarkers() {
    final reportesProvider = Provider.of<ReportesProvider>(context, listen: false);
    final reportes = reportesProvider.reportes;

    setState(() {
      _markers = reportes.map((reporte) {
        return Marker(
          markerId: MarkerId(reporte.id),
          position: LatLng(reporte.latitud, reporte.longitud),
          infoWindow: InfoWindow(
            title: reporte.titulo,
            snippet: 'Estado: ${reporte.estadoDisplayName}',
            onTap: () => _showReportInfo(reporte),
          ),
          icon: _getMarkerIcon(reporte.estado),
        );
      }).toSet();
    });
  }

  BitmapDescriptor _getMarkerIcon(String estado) {
    switch (estado.toLowerCase()) {
      case 'pendiente':
        return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange);
      case 'en_proceso':
        return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
      case 'resuelto':
        return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen);
      case 'rechazado':
        return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);
      default:
        return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet);
    }
  }

  void _showReportInfo(ReporteModel reporte) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildReportInfoSheet(reporte),
    );
  }

  Widget _buildReportInfoSheet(ReporteModel reporte) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          reporte.titulo,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: reporte.estadoColor.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: reporte.estadoColor),
                        ),
                        child: Text(
                          reporte.estadoDisplayName,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: reporte.estadoColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Description
                  Text(
                    'Descripción:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    reporte.descripcion,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Code and Date
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Código:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[700],
                              ),
                            ),
                            Text(
                              reporte.codigo,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Fecha:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[700],
                              ),
                            ),
                            Text(
                              reporte.fecha,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Location
                  Text(
                    'Ubicación:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Lat: ${reporte.latitud.toStringAsFixed(6)}\nLng: ${reporte.longitud.toStringAsFixed(6)}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Ministry comment
                  if (reporte.comentarioMinisterio != null && reporte.comentarioMinisterio!.isNotEmpty) ...[
                    Text(
                      'Comentario del Ministerio:',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue[200]!),
                      ),
                      child: Text(
                        reporte.comentarioMinisterio!,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blue[700],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error'),
          content: Text(message),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Mapa de Reportes'),
          backgroundColor: Color(AppConfig.appColors['primary']!),
          foregroundColor: Colors.white,
        ),
        drawer: const AppDrawer(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa de Reportes'),
        backgroundColor: Color(AppConfig.appColors['primary']!),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadReports,
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Consumer2<AuthProvider, ReportesProvider>(
        builder: (context, authProvider, reportesProvider, child) {
          if (!authProvider.isLoggedIn) {
            return const Center(
              child: Text('Debes iniciar sesión para ver el mapa de reportes'),
            );
          }

          if (reportesProvider.reportes.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.map,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No hay reportes para mostrar',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Cuando reportes daños ambientales, aparecerán en el mapa',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => context.go('/report-damage'),
                    icon: const Icon(Icons.add),
                    label: const Text('Reportar Daño'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(AppConfig.appColors['primary']!),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            );
          }

          return GoogleMap(
            onMapCreated: (GoogleMapController controller) {
              _mapController = controller;
            },
            initialCameraPosition: CameraPosition(
              target: _currentPosition != null
                  ? LatLng(_currentPosition!.latitude, _currentPosition!.longitude)
                  : const LatLng(18.4861, -69.9312), // Santo Domingo, RD
              zoom: 12.0,
            ),
            markers: _markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            mapType: MapType.normal,
            zoomControlsEnabled: true,
            zoomGesturesEnabled: true,
            compassEnabled: true,
            onTap: (LatLng position) {
              // Close any open info windows
              setState(() {
                _markers = _markers.map((marker) {
                  return marker.copyWith(
                    infoWindowParam: marker.infoWindow,
                  );
                }).toSet();
              });
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_currentPosition != null && _mapController != null) {
            _mapController!.animateCamera(
              CameraUpdate.newLatLng(
                LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
              ),
            );
          }
        },
        backgroundColor: Color(AppConfig.appColors['primary']!),
        foregroundColor: Colors.white,
        child: const Icon(Icons.my_location),
      ),
    );
  }
}
