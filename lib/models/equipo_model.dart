import 'package:json_annotation/json_annotation.dart';

part 'equipo_model.g.dart';

@JsonSerializable()
class EquipoModel {
  final String id;
  final String nombre;
  final String cargo;
  final String departamento;
  final String foto;
  final String biografia;
  final int orden;

  EquipoModel({
    required this.id,
    required this.nombre,
    required this.cargo,
    required this.departamento,
    required this.foto,
    required this.biografia,
    required this.orden,
  });

  factory EquipoModel.fromJson(Map<String, dynamic> json) => _$EquipoModelFromJson(json);
  Map<String, dynamic> toJson() => _$EquipoModelToJson(this);
}