// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoModel _$VideoModelFromJson(Map<String, dynamic> json) => VideoModel(
  id: json['id'] as String,
  titulo: json['titulo'] as String,
  descripcion: json['descripcion'] as String,
  url: json['url'] as String,
  thumbnail: json['thumbnail'] as String,
  categoria: json['categoria'] as String,
  duracion: json['duracion'] as String,
);

Map<String, dynamic> _$VideoModelToJson(VideoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'titulo': instance.titulo,
      'descripcion': instance.descripcion,
      'url': instance.url,
      'thumbnail': instance.thumbnail,
      'categoria': instance.categoria,
      'duracion': instance.duracion,
    };
