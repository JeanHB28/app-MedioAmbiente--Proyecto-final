// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'normativa_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NormativaModel _$NormativaModelFromJson(Map<String, dynamic> json) =>
    NormativaModel(
      id: json['id'] as String,
      titulo: json['titulo'] as String,
      tipo: json['tipo'] as String,
      numero: json['numero'] as String,
      fechaPublicacion: json['fecha_publicacion'] as String,
      descripcion: json['descripcion'] as String,
      urlDocumento: json['url_documento'] as String,
    );

Map<String, dynamic> _$NormativaModelToJson(NormativaModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'titulo': instance.titulo,
      'tipo': instance.tipo,
      'numero': instance.numero,
      'fecha_publicacion': instance.fechaPublicacion,
      'descripcion': instance.descripcion,
      'url_documento': instance.urlDocumento,
    };
