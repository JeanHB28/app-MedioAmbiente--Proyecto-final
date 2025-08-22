import 'package:json_annotation/json_annotation.dart';

part 'normativa_model.g.dart';

@JsonSerializable()
class NormativaModel {
  final String id;
  final String titulo;
  final String tipo;
  final String numero;
  @JsonKey(name: 'fecha_publicacion')
  final String fechaPublicacion;
  final String descripcion;
  @JsonKey(name: 'url_documento')
  final String urlDocumento;

  NormativaModel({
    required this.id,
    required this.titulo,
    required this.tipo,
    required this.numero,
    required this.fechaPublicacion,
    required this.descripcion,
    required this.urlDocumento,
  });

  // Helper getter to convert string to DateTime
  DateTime get fechaPublicacionDateTime {
    try {
      return DateTime.parse(fechaPublicacion);
    } catch (e) {
      return DateTime.now();
    }
  }

  factory NormativaModel.fromJson(Map<String, dynamic> json) => _$NormativaModelFromJson(json);
  Map<String, dynamic> toJson() => _$NormativaModelToJson(this);
}
