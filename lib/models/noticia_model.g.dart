// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'noticia_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoticiaModel _$NoticiaModelFromJson(Map<String, dynamic> json) => NoticiaModel(
  id: json['id'] as String,
  titulo: json['titulo'] as String,
  resumen: json['resumen'] as String,
  contenido: json['contenido'] as String,
  imagen: json['imagen'] as String,
  fecha: json['fecha'] as String,
);

Map<String, dynamic> _$NoticiaModelToJson(NoticiaModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'titulo': instance.titulo,
      'resumen': instance.resumen,
      'contenido': instance.contenido,
      'imagen': instance.imagen,
      'fecha': instance.fecha,
    };
