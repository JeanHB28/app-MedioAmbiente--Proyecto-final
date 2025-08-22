import 'package:json_annotation/json_annotation.dart';

part 'area_protegida_model.g.dart';

@JsonSerializable()
class AreaProtegidaModel {
  final String id;
  final String nombre;
  final String tipo;
  final String descripcion;
  final String ubicacion;
  final String superficie;
  final String imagen;
  final double latitud;
  final double longitud;

  AreaProtegidaModel({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.descripcion,
    required this.ubicacion,
    required this.superficie,
    required this.imagen,
    required this.latitud,
    required this.longitud,
  });

  factory AreaProtegidaModel.fromJson(Map<String, dynamic> json) => _$AreaProtegidaModelFromJson(json);
  Map<String, dynamic> toJson() => _$AreaProtegidaModelToJson(this);
}