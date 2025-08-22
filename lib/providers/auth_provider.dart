import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _user;
  String? _token;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _user != null && _token != null;

  Future<void> initAuth() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final storedToken = prefs.getString('auth_token');
      final userData = prefs.getString('user_data');

      if (storedToken != null && userData != null) {
        _token = storedToken;

        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error initializing auth: $e');
      }
    }
  }

  Future<bool> register({
    required String cedula,
    required String nombre,
    required String apellido,
    required String correo,
    required String password,
    required String telefono,
    required String matricula,
  }) async {
    _setLoading(true);
    _error = null;

    try {
      final result = await _authService.register(
        cedula: cedula,
        nombre: nombre,
        apellido: apellido,
        correo: correo,
        password: password,
        telefono: telefono,
        matricula: matricula,
      );

      if (result.success) {
        if (result.token != null && result.user != null) {
          await _saveAuthData(result.token!, result.user!);
        }
        _setLoading(false);
        return true;
      } else {
        _error = result.message;
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _error = 'Error de conexión: $e';
      _setLoading(false);
      return false;
    }
  }

  Future<bool> login({required String correo, required String password}) async {
    _setLoading(true);
    _error = null;

    try {
      final result = await _authService.login(
        correo: correo,
        password: password,
      );

      if (result.success) {
        if (result.token != null && result.user != null) {
          await _saveAuthData(result.token!, result.user!);
        }
        _setLoading(false);
        return true;
      } else {
        _error = result.message;
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _error = 'Error de conexión: $e';
      _setLoading(false);
      return false;
    }
  }

  Future<bool> recoverPassword({required String correo}) async {
    _setLoading(true);
    _error = null;

    try {
      final success = await _authService.recoverPassword(correo: correo);
      _setLoading(false);

      if (!success) {
        _error = 'Error al enviar código de recuperación';
      }

      return success;
    } catch (e) {
      _error = 'Error de conexión: $e';
      _setLoading(false);
      return false;
    }
  }

  Future<bool> resetPassword({
    required String correo,
    required String codigo,
    required String nuevaPassword,
  }) async {
    _setLoading(true);
    _error = null;

    try {
      final success = await _authService.resetPassword(
        correo: correo,
        codigo: codigo,
        nuevaPassword: nuevaPassword,
      );
      _setLoading(false);

      if (!success) {
        _error = 'Error al restablecer contraseña';
      }

      return success;
    } catch (e) {
      _error = 'Error de conexión: $e';
      _setLoading(false);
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
    _setLoading(true);
    _error = null;

    try {
      final result = await _authService.submitVolunteerApplication(
        cedula: cedula,
        nombre: nombre,
        apellido: apellido,
        correo: correo,
        password: password,
        telefono: telefono,
      );

      _setLoading(false);

      if (!result['success']) {
        _error =
            result['message'] ?? 'Error al enviar solicitud de voluntariado';
      }

      return result;
    } catch (e) {
      _error = 'Error de conexión: $e';
      _setLoading(false);
      return {'success': false, 'message': 'Error de conexión: $e'};
    }
  }

  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
      await prefs.remove('user_data');

      _user = null;
      _token = null;
      _error = null;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error during logout: $e');
      }
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  Future<void> _saveAuthData(String token, UserModel user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', token);
      await prefs.setString('user_data', user.toJson().toString());

      _token = token;
      _user = user;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error saving auth data: $e');
      }
    }
  }
}
