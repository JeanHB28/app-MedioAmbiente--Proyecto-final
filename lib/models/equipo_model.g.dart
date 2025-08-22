// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EquipoModel _$EquipoModelFromJson(Map<String, dynamic> json) => EquipoModel(
  id: json['id'] as String,
  nombre: json['nombre'] as String,
  cargo: json['cargo'] as String,
  departamento: json['departamento'] as String,
  foto: json['foto'] as String,
  biografia: json['biografia'] as String,
  orden: (json['orden'] as num).toInt(),
);

Map<String, dynamic> _$EquipoModelToJson(EquipoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nombre': instance.nombre,
      'cargo': instance.cargo,
      'departamento': instance.departamento,
      'foto': instance.foto,
      'biografia': instance.biografia,
      'orden': instance.orden,
    };
