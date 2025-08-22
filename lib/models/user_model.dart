import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final String id;
  final String? cedula; // ✅ Ahora opcional
  final String nombre;
  final String apellido;
  final String correo;
  final String telefono;
  final String? matricula; // Nuevo campo opcional
  final String? tipo; // Nuevo campo opcional
  @JsonKey(name: 'api_calls')
  final int? apiCalls; // Nuevo campo opcional
  @JsonKey(name: 'last_api_call')
  final String? lastApiCall; // Nuevo campo opcional
  @JsonKey(name: 'fecha_creacion')
  final String? fechaCreacion; // Nuevo campo opcional

  UserModel({
    required this.id,
    this.cedula, // ✅ Ahora opcional
    required this.nombre,
    required this.apellido,
    required this.correo,
    required this.telefono,
    this.matricula,
    this.tipo,
    this.apiCalls,
    this.lastApiCall,
    this.fechaCreacion,
  });

  String get nombreCompleto => '$nombre $apellido';

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

@JsonSerializable()
class AuthResponse {
  final bool success;
  final String? message;
  final String? token;
  final UserModel? user;

  AuthResponse({
    required this.success,
    this.message,
    this.token,
    this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) => _$AuthResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}
