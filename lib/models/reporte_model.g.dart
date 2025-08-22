// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reporte_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReporteModel _$ReporteModelFromJson(Map<String, dynamic> json) => ReporteModel(
  id: json['id'] as String,
  codigo: json['codigo'] as String,
  titulo: json['titulo'] as String,
  descripcion: json['descripcion'] as String,
  foto: json['foto'] as String,
  latitud: (json['latitud'] as num).toDouble(),
  longitud: (json['longitud'] as num).toDouble(),
  estado: json['estado'] as String,
  comentarioMinisterio: json['comentario_ministerio'] as String?,
  fecha: json['fecha'] as String,
);

Map<String, dynamic> _$ReporteModelToJson(ReporteModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'codigo': instance.codigo,
      'titulo': instance.titulo,
      'descripcion': instance.descripcion,
      'foto': instance.foto,
      'latitud': instance.latitud,
      'longitud': instance.longitud,
      'estado': instance.estado,
      'comentario_ministerio': instance.comentarioMinisterio,
      'fecha': instance.fecha,
    };

CreateReporteModel _$CreateReporteModelFromJson(Map<String, dynamic> json) =>
    CreateReporteModel(
      titulo: json['titulo'] as String,
      descripcion: json['descripcion'] as String,
      foto: json['foto'] as String,
      latitud: (json['latitud'] as num).toDouble(),
      longitud: (json['longitud'] as num).toDouble(),
    );

Map<String, dynamic> _$CreateReporteModelToJson(CreateReporteModel instance) =>
    <String, dynamic>{
      'titulo': instance.titulo,
      'descripcion': instance.descripcion,
      'foto': instance.foto,
      'latitud': instance.latitud,
      'longitud': instance.longitud,
    };
