// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medida_ambiental_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MedidaAmbientalModel _$MedidaAmbientalModelFromJson(
  Map<String, dynamic> json,
) => MedidaAmbientalModel(
  id: json['id'] as String,
  titulo: json['titulo'] as String,
  descripcion: json['descripcion'] as String,
  categoria: json['categoria'] as String,
  icono: json['icono'] as String,
);

Map<String, dynamic> _$MedidaAmbientalModelToJson(
  MedidaAmbientalModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'titulo': instance.titulo,
  'descripcion': instance.descripcion,
  'categoria': instance.categoria,
  'icono': instance.icono,
};
