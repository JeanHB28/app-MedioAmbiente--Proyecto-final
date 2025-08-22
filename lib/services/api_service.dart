import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../config/app_config.dart';
import '../models/servicio_model.dart';
import '../models/noticia_model.dart';
import '../models/video_model.dart';
import '../models/area_protegida_model.dart';
import '../models/medida_ambiental_model.dart';
import '../models/equipo_model.dart';

import '../models/reporte_model.dart';
import '../models/normativa_model.dart';

class ApiService {
  late Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (kDebugMode) {
            debugPrint('[API] ${options.method} ${options.uri}');
          }
          handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            debugPrint(
              '[API] ${response.statusCode} ${response.requestOptions.uri}',
            );
          }
          handler.next(response);
        },
        onError: (error, handler) {
          if (kDebugMode) {
            debugPrint('[API] Error: ${error.message}');
          }
          handler.next(error);
        },
      ),
    );
  }

  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  void clearAuthToken() {
    _dio.options.headers.remove('Authorization');
  }

  Future<List<ServicioModel>> getServicios() async {
    try {
      final response = await _dio.get(AppConfig.serviciosEndpoint);
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ServicioModel.fromJson(json)).toList();
      }
      throw Exception(
        'Failed to load services - Status: ${response.statusCode}',
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error loading services: $e');
      }
      rethrow;
    }
  }

  Future<List<NoticiaModel>> getNoticias() async {
    try {
      final response = await _dio.get(AppConfig.noticiasEndpoint);
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => NoticiaModel.fromJson(json)).toList();
      }
      throw Exception('Failed to load news - Status: ${response.statusCode}');
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error loading news: $e');
      }
      rethrow;
    }
  }

  Future<List<VideoModel>> getVideos({String? categoria}) async {
    try {
      String endpoint = AppConfig.videosEndpoint;
      if (categoria != null && categoria.isNotEmpty) {
        endpoint += '?categoria=$categoria';
      }

      final response = await _dio.get(endpoint);
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => VideoModel.fromJson(json)).toList();
      }
      throw Exception('Failed to load videos - Status: ${response.statusCode}');
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error loading videos: $e');
      }
      rethrow;
    }
  }

  Future<List<VideoModel>> getVideosReciclaje() =>
      getVideos(categoria: 'reciclaje');
  Future<List<VideoModel>> getVideosConservacion() =>
      getVideos(categoria: 'conservacion');
  Future<List<VideoModel>> getVideosCambioClimatico() =>
      getVideos(categoria: 'cambio_climatico');
  Future<List<VideoModel>> getVideosBiodiversidad() =>
      getVideos(categoria: 'biodiversidad');

  Future<List<AreaProtegidaModel>> getAreasProtegidas({String? tipo}) async {
    try {
      String endpoint = AppConfig.areasProtegidasEndpoint;
      if (tipo != null && tipo.isNotEmpty) {
        endpoint += '?tipo=$tipo';
      }

      final response = await _dio.get(endpoint);
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => AreaProtegidaModel.fromJson(json)).toList();
      }
      throw Exception(
        'Failed to load protected areas - Status: ${response.statusCode}',
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error loading protected areas: $e');
      }
      rethrow;
    }
  }

  Future<List<AreaProtegidaModel>> getParquesNacionales() =>
      getAreasProtegidas(tipo: 'parque_nacional');
  Future<List<AreaProtegidaModel>> getReservasCientificas() =>
      getAreasProtegidas(tipo: 'reserva_cientifica');
  Future<List<AreaProtegidaModel>> getMonumentosNaturales() =>
      getAreasProtegidas(tipo: 'monumento_natural');
  Future<List<AreaProtegidaModel>> getRefugiosVidaSilvestre() =>
      getAreasProtegidas(tipo: 'refugio_vida_silvestre');

  Future<List<MedidaAmbientalModel>> getMedidasAmbientales() async {
    try {
      final response = await _dio.get(AppConfig.medidasAmbientalesEndpoint);
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => MedidaAmbientalModel.fromJson(json)).toList();
      }
      throw Exception(
        'Failed to load environmental measures - Status: ${response.statusCode}',
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error loading environmental measures: $e');
      }
      rethrow;
    }
  }

  Future<List<EquipoModel>> getEquipo() async {
    try {
      final response = await _dio.get(AppConfig.equipoEndpoint);
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => EquipoModel.fromJson(json)).toList();
      }
      throw Exception('Failed to load team - Status: ${response.statusCode}');
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error loading team: $e');
      }
      rethrow;
    }
  }

  Future<List<NormativaModel>> getNormativas(String token) async {
    try {
      final response = await _dio.get(
        AppConfig.normativasEndpoint,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => NormativaModel.fromJson(json)).toList();
      }
      throw Exception(
        'Failed to load regulations - Status: ${response.statusCode}',
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error loading regulations: $e');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> submitDamageReport(
    CreateReporteModel reporte,
    String token,
  ) async {
    try {
      if (kDebugMode) {
        debugPrint('🔄 Enviando reporte de daño ambiental...');
        debugPrint('📍 Ubicación: ${reporte.latitud}, ${reporte.longitud}');
      }

      final response = await _dio.post(
        AppConfig.reportesEndpoint,
        data: reporte.toJson(),
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (kDebugMode) {
        debugPrint('✅ Respuesta del servidor: ${response.statusCode}');
        debugPrint('📄 Datos de respuesta: ${response.data}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': 'Reporte enviado exitosamente',
          'data': response.data,
        };
      } else {
        return {
          'success': false,
          'message': response.data['message'] ?? 'Error del servidor',
          'statusCode': response.statusCode,
        };
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('❌ Error de red: ${e.type}');
        debugPrint('📄 Respuesta del error: ${e.response?.data}');
      }

      return {
        'success': false,
        'message':
            e.response?.data['error'] ??
            e.response?.data['message'] ??
            'Error de conexión al enviar reporte',
        'error_type': e.type.toString(),
      };
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ Error inesperado: $e');
      }
      return {'success': false, 'message': 'Error inesperado: $e'};
    }
  }

  Future<List<ReporteModel>> getMisReportes(String token) async {
    final endpoints = [
      AppConfig.misReportesEndpoint,
      'reportes',
      'reportes/mis',
      'reportes/usuario',
    ];

    DioException? lastError;

    for (String endpoint in endpoints) {
      try {
        if (kDebugMode) {
          debugPrint('🔑 [REPORTS] Token: ${token.substring(0, 20)}...');
          debugPrint('🌐 [REPORTS] Trying endpoint: $endpoint');
          debugPrint('🔗 [REPORTS] Full URL: ${AppConfig.baseUrl}$endpoint');
        }

        final response = await _dio.get(
          endpoint,
          options: Options(headers: {'Authorization': 'Bearer $token'}),
        );

        if (kDebugMode) {
          debugPrint('📊 [REPORTS] Status: ${response.statusCode}');
          debugPrint('📊 [REPORTS] Response: ${response.data}');
        }

        if (response.statusCode == 200) {
          final List<dynamic> data = response.data;
          return data.map((json) => ReporteModel.fromJson(json)).toList();
        }

        if (kDebugMode) {
          debugPrint(
            '⚠️ [REPORTS] Endpoint $endpoint returned status ${response.statusCode}',
          );
        }
      } on DioException catch (e) {
        lastError = e;
        if (kDebugMode) {
          debugPrint(
            '❌ [REPORTS] Endpoint $endpoint failed: ${e.type} - ${e.response?.statusCode}',
          );
          debugPrint('❌ [REPORTS] Response: ${e.response?.data}');
        }
        continue;
      } catch (e) {
        if (kDebugMode) {
          debugPrint('❌ [REPORTS] Endpoint $endpoint unexpected error: $e');
        }
        continue;
      }
    }

    if (lastError != null) {
      if (kDebugMode) {
        debugPrint('❌ [REPORTS] All endpoints failed. Last error:');
        debugPrint('❌ [REPORTS] DioException: ${lastError.type}');
        debugPrint('❌ [REPORTS] Status: ${lastError.response?.statusCode}');
        debugPrint('❌ [REPORTS] Response: ${lastError.response?.data}');
        debugPrint('❌ [REPORTS] Request URL: ${lastError.requestOptions.uri}');
        debugPrint(
          '❌ [REPORTS] Request Headers: ${lastError.requestOptions.headers}',
        );
      }
      throw lastError;
    }

    throw Exception('All endpoints failed for loading reports');
  }

  Future<ReporteModel?> getReporteById(String id, String token) async {
    try {
      final response = await _dio.get(
        '${AppConfig.reportesEndpoint}/$id',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.statusCode == 200) {
        return ReporteModel.fromJson(response.data);
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error loading report by ID: $e');
      }
      return null;
    }
  }

  Future<bool> submitVolunteerApplication(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(
        AppConfig.voluntariosEndpoint,
        data: data,
      );
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error submitting volunteer application: $e');
      }
      return false;
    }
  }
}
