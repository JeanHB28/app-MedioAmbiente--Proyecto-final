import 'package:flutter/foundation.dart';
import '../services/api_service.dart';
import '../models/reporte_model.dart';

class ReportesProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<ReporteModel> _reportes = [];
  bool _isLoading = false;
  String? _error;


  List<ReporteModel> get reportes => _reportes;
  bool get isLoading => _isLoading;
  String? get error => _error;


  Future<void> loadMisReportes(String token) async {
    _setLoading(true);
    _error = null;
    
    if (kDebugMode) {
      debugPrint('🔄 [PROVIDER] Loading user reports...');
      debugPrint('🔑 [PROVIDER] Token: ${token.substring(0, 20)}...');
    }
    
    try {
      final reportes = await _apiService.getMisReportes(token);
      if (kDebugMode) {
        debugPrint('✅ [PROVIDER] Successfully loaded ${reportes.length} reports');
      }
      _reportes = reportes;
      _setLoading(false);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ [PROVIDER] Error loading reports: $e');
      }
      _error = 'Error al cargar reportes: $e';
      _setLoading(false);
    }
  }


  Future<Map<String, dynamic>> submitReporte(CreateReporteModel reporte, String token) async {
    _setLoading(true);
    _error = null;
    
    try {
      final result = await _apiService.submitDamageReport(reporte, token);
      _setLoading(false);
      
      if (result['success']) {

        await loadMisReportes(token);
      } else {
        _error = result['message'] ?? 'Error al enviar reporte';
      }
      
      return result;
    } catch (e) {
      _error = 'Error de conexión: $e';
      _setLoading(false);
      return {
        'success': false,
        'message': 'Error de conexión: $e',
      };
    }
  }


  Future<ReporteModel?> getReporteById(String id, String token) async {
    try {
      return await _apiService.getReporteById(id, token);
    } catch (e) {
      _error = 'Error al cargar reporte: $e';
      notifyListeners();
      return null;
    }
  }


  void clearError() {
    _error = null;
    notifyListeners();
  }


  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
