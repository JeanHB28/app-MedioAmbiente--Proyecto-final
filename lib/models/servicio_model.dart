import 'package:json_annotation/json_annotation.dart';

part 'servicio_model.g.dart';

@JsonSerializable()
class ServicioModel {
  final String id;
  final String nombre;
  final String descripcion;
  final String icono;

  ServicioModel({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.icono,
  });

  factory ServicioModel.fromJson(Map<String, dynamic> json) => _$ServicioModelFromJson(json);
  Map<String, dynamic> toJson() => _$ServicioModelToJson(this);
}