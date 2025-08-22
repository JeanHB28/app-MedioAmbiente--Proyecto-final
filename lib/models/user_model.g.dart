// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String,
  cedula: json['cedula'] as String?,
  nombre: json['nombre'] as String,
  apellido: json['apellido'] as String,
  correo: json['correo'] as String,
  telefono: json['telefono'] as String,
  matricula: json['matricula'] as String?,
  tipo: json['tipo'] as String?,
  apiCalls: (json['api_calls'] as num?)?.toInt(),
  lastApiCall: json['last_api_call'] as String?,
  fechaCreacion: json['fecha_creacion'] as String?,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'cedula': instance.cedula,
  'nombre': instance.nombre,
  'apellido': instance.apellido,
  'correo': instance.correo,
  'telefono': instance.telefono,
  'matricula': instance.matricula,
  'tipo': instance.tipo,
  'api_calls': instance.apiCalls,
  'last_api_call': instance.lastApiCall,
  'fecha_creacion': instance.fechaCreacion,
};

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) => AuthResponse(
  success: json['success'] as bool,
  message: json['message'] as String?,
  token: json['token'] as String?,
  user: json['user'] == null
      ? null
      : UserModel.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'token': instance.token,
      'user': instance.user,
    };
