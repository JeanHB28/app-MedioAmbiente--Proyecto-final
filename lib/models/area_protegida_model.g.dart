// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_protegida_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AreaProtegidaModel _$AreaProtegidaModelFromJson(Map<String, dynamic> json) =>
    AreaProtegidaModel(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      tipo: json['tipo'] as String,
      descripcion: json['descripcion'] as String,
      ubicacion: json['ubicacion'] as String,
      superficie: json['superficie'] as String,
      imagen: json['imagen'] as String,
      latitud: (json['latitud'] as num).toDouble(),
      longitud: (json['longitud'] as num).toDouble(),
    );

Map<String, dynamic> _$AreaProtegidaModelToJson(AreaProtegidaModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nombre': instance.nombre,
      'tipo': instance.tipo,
      'descripcion': instance.descripcion,
      'ubicacion': instance.ubicacion,
      'superficie': instance.superficie,
      'imagen': instance.imagen,
      'latitud': instance.latitud,
      'longitud': instance.longitud,
    };
