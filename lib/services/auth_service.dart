import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../config/app_config.dart';
import '../models/user_model.dart';

class AuthResponse {
  final bool success;
  final String message;
  final String? token;
  final UserModel? user;

  AuthResponse({
    required this.success,
    required this.message,
    this.token,
    this.user,
  });
}

class AuthService {
  late Dio _dio;

  AuthService() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        if (kDebugMode) {
          debugPrint('[AUTH] ${options.method} ${options.uri}');
        }
        handler.next(options);
      },
      onResponse: (response, handler) {
        if (kDebugMode) {
          debugPrint('[AUTH] ${response.statusCode} ${response.requestOptions.uri}');
        }
        handler.next(response);
      },
      onError: (error, handler) {
        if (kDebugMode) {
          debugPrint('[AUTH] Error: ${error.message}');
        }
        handler.next(error);
      },
    ));
  }

  Future<AuthResponse> register({
    required String cedula,
    required String nombre,
    required String apellido,
    required String correo,
    required String password,
    required String telefono,
    required String matricula,
  }) async {
    try {
      final response = await _dio.post(
        AppConfig.authRegisterEndpoint,
        data: {
          'cedula': cedula,
          'nombre': nombre,
          'apellido': apellido,
          'correo': correo,
          'password': password,
          'telefono': telefono,
          'matricula': matricula,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        return AuthResponse(
          success: true,
          message: 'Registro exitoso',
          token: data['token'],
          user: data['usuario'] != null ? UserModel.fromJson(data['usuario']) : null,
        );
      } else {
        return AuthResponse(
          success: false,
          message: 'Error en el registro',
        );
      }
    } on DioException catch (e) {
      return AuthResponse(
        success: false,
        message: e.response?.data['message'] ?? 'Error de red durante el registro',
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Error inesperado durante el registro: $e',
      );
    }
  }

  Future<AuthResponse> login({
    required String correo,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        AppConfig.authLoginEndpoint,
        data: {
          'correo': correo,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        return AuthResponse(
          success: true,
          message: 'Login exitoso',
          token: data['token'],
          user: data['usuario'] != null ? UserModel.fromJson(data['usuario']) : null,
        );
      } else {
        return AuthResponse(
          success: false,
          message: 'Credenciales inválidas',
        );
      }
    } on DioException catch (e) {
      return AuthResponse(
        success: false,
        message: e.response?.data['message'] ?? 'Error de red durante el login',
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Error inesperado durante el login: $e',
      );
    }
  }

  Future<bool> recoverPassword({required String correo}) async {
    try {
      final response = await _dio.post(
        AppConfig.authRecoverEndpoint,
        data: {'correo': correo},
      );
      return response.statusCode == 200;
    } catch (e) {
      debugPrint('Error recovering password: $e');
      return false;
    }
  }

  Future<bool> resetPassword({
    required String correo,
    required String codigo,
    required String nuevaPassword,
  }) async {
    try {
      final response = await _dio.post(
        AppConfig.authResetEndpoint,
        data: {
          'correo': correo,
          'codigo': codigo,
          'nueva_password': nuevaPassword,
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      debugPrint('Error resetting password: $e');
      return false;
    }
  }

  Future<Map<String, dynamic>> submitVolunteerApplication({
    required String cedula,
    required String nombre,
    required String apellido,
    required String correo,
    required String password,
    required String telefono,
  }) async {
    try {
      debugPrint('🔄 Enviando solicitud de voluntariado...');
      debugPrint('📧 Correo: $correo');
      debugPrint('📱 Teléfono: $telefono');
      debugPrint('🆔 Cédula: $cedula');
      
      final response = await _dio.post(
        AppConfig.voluntariosEndpoint,
        data: {
          'cedula': cedula,
          'nombre': nombre,
          'apellido': apellido,
          'correo': correo,
          'password': password,
          'telefono': telefono,
        },
      );
      
      debugPrint('✅ Respuesta del servidor: ${response.statusCode}');
      debugPrint('📄 Datos de respuesta: ${response.data}');
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': 'Solicitud enviada exitosamente',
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
      debugPrint('❌ Error de red: ${e.type}');
      debugPrint('📄 Respuesta del error: ${e.response?.data}');
      
      return {
        'success': false,
        'message': e.response?.data['error'] ?? 
                  e.response?.data['message'] ?? 
                  'Error de conexión al enviar solicitud',
        'error_type': e.type.toString(),
      };
    } catch (e) {
      debugPrint('❌ Error inesperado: $e');
      return {
        'success': false,
        'message': 'Error inesperado: $e',
      };
    }
  }
}
