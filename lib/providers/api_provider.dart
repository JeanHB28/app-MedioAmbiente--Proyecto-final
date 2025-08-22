import 'package:flutter/foundation.dart';
import '../services/api_service.dart';
import '../models/servicio_model.dart';
import '../models/noticia_model.dart';
import '../models/video_model.dart';
import '../models/area_protegida_model.dart';
import '../models/medida_ambiental_model.dart';
import '../models/equipo_model.dart';
import '../models/reporte_model.dart';

class ApiProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  bool _isLoading = false;
  String? _errorMessage;

  List<ServicioModel> _servicios = [];
  List<NoticiaModel> _noticias = [];
  List<VideoModel> _videos = [];
  List<VideoModel> _videosReciclaje = [];
  List<VideoModel> _videosConservacion = [];
  List<VideoModel> _videosCambioClimatico = [];
  List<VideoModel> _videosBiodiversidad = [];
  List<AreaProtegidaModel> _areasProtegidas = [];
  List<MedidaAmbientalModel> _medidasAmbientales = [];
  List<EquipoModel> _equipo = [];
  List<ReporteModel> _misReportes = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get error => _errorMessage;
  List<ServicioModel> get servicios => _servicios;
  List<NoticiaModel> get noticias => _noticias;
  List<VideoModel> get videos => _videos;
  List<VideoModel> get videosReciclaje => _videosReciclaje;
  List<VideoModel> get videosConservacion => _videosConservacion;
  List<VideoModel> get videosCambioClimatico => _videosCambioClimatico;
  List<VideoModel> get videosBiodiversidad => _videosBiodiversidad;
  List<AreaProtegidaModel> get areasProtegidas => _areasProtegidas;
  List<MedidaAmbientalModel> get medidasAmbientales => _medidasAmbientales;
  List<EquipoModel> get equipo => _equipo;
  List<ReporteModel> get misReportes => _misReportes;

  Future<void> loadServicios() async {
    _setLoading(true);
    try {
      _servicios = await _apiService.getServicios();
      _clearError();
    } catch (e) {
      _setError('Error loading services: $e');
    }
    _setLoading(false);
  }

  Future<void> loadNoticias() async {
    _setLoading(true);
    try {
      _noticias = await _apiService.getNoticias();
      _clearError();
    } catch (e) {
      _setError('Error loading news: $e');
    }
    _setLoading(false);
  }

  Future<void> loadVideos() async {
    _setLoading(true);
    try {
      _videos = await _apiService.getVideos();
      _clearError();
    } catch (e) {
      _setError('Error loading videos: $e');
    }
    _setLoading(false);
  }

  Future<void> loadVideosReciclaje() async {
    _setLoading(true);
    try {
      _videosReciclaje = await _apiService.getVideosReciclaje();
      _clearError();
    } catch (e) {
      _setError('Error loading recycling videos: $e');
    }
    _setLoading(false);
  }

  Future<void> loadVideosConservacion() async {
    _setLoading(true);
    try {
      _videosConservacion = await _apiService.getVideosConservacion();
      _clearError();
    } catch (e) {
      _setError('Error loading conservation videos: $e');
    }
    _setLoading(false);
  }

  Future<void> loadVideosCambioClimatico() async {
    _setLoading(true);
    try {
      _videosCambioClimatico = await _apiService.getVideosCambioClimatico();
      _clearError();
    } catch (e) {
      _setError('Error loading climate change videos: $e');
    }
    _setLoading(false);
  }

  Future<void> loadVideosBiodiversidad() async {
    _setLoading(true);
    try {
      _videosBiodiversidad = await _apiService.getVideosBiodiversidad();
      _clearError();
    } catch (e) {
      _setError('Error loading biodiversity videos: $e');
    }
    _setLoading(false);
  }

  Future<void> loadAreasProtegidas() async {
    _setLoading(true);
    try {
      _areasProtegidas = await _apiService.getAreasProtegidas();
      _clearError();
    } catch (e) {
      _setError('Error loading protected areas: $e');
    }
    _setLoading(false);
  }

  Future<void> loadMedidasAmbientales() async {
    _setLoading(true);
    try {
      _medidasAmbientales = await _apiService.getMedidasAmbientales();
      _clearError();
    } catch (e) {
      _setError('Error loading environmental measures: $e');
    }
    _setLoading(false);
  }

  Future<void> loadEquipo() async {
    _setLoading(true);
    try {
      _equipo = await _apiService.getEquipo();
      _clearError();
    } catch (e) {
      _setError('Error loading team: $e');
    }
    _setLoading(false);
  }

  Future<void> loadMisReportes(String token) async {
    _setLoading(true);
    try {
      _misReportes = await _apiService.getMisReportes(token);
      _clearError();
    } catch (e) {
      _setError('Error loading reports: $e');
    }
    _setLoading(false);
  }

  Future<bool> submitVolunteerApplication(Map<String, dynamic> data) async {
    _setLoading(true);
    try {
      final success = await _apiService.submitVolunteerApplication(data);
      _clearError();
      _setLoading(false);
      return success;
    } catch (e) {
      _setError('Error submitting volunteer application: $e');
      _setLoading(false);
      return false;
    }
  }

  Future<Map<String, dynamic>> submitDamageReport(
    CreateReporteModel reporte,
    String token,
  ) async {
    _setLoading(true);
    try {
      final result = await _apiService.submitDamageReport(reporte, token);
      _clearError();
      _setLoading(false);
      return result;
    } catch (e) {
      _setError('Error submitting damage report: $e');
      _setLoading(false);
      return {
        'success': false,
        'message': 'Error submitting damage report: $e',
      };
    }
  }

  List<AreaProtegidaModel> searchAreasProtegidas(String query) {
    if (query.isEmpty) return _areasProtegidas;

    return _areasProtegidas
        .where(
          (area) =>
              area.nombre.toLowerCase().contains(query.toLowerCase()) ||
              area.descripcion.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  List<ServicioModel> searchServicios(String query) {
    if (query.isEmpty) return _servicios;

    return _servicios
        .where(
          (servicio) =>
              servicio.nombre.toLowerCase().contains(query.toLowerCase()) ||
              servicio.descripcion.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
