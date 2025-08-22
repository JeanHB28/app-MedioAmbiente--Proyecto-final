import 'package:json_annotation/json_annotation.dart';

part 'medida_ambiental_model.g.dart';

@JsonSerializable()
class MedidaAmbientalModel {
  final String id;
  final String titulo;
  final String descripcion;
  final String categoria;
  final String icono;

  MedidaAmbientalModel({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.categoria,
    required this.icono,
  });

  factory MedidaAmbientalModel.fromJson(Map<String, dynamic> json) => _$MedidaAmbientalModelFromJson(json);
  Map<String, dynamic> toJson() => _$MedidaAmbientalModelToJson(this);
}