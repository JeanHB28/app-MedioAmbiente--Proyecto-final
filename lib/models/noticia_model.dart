import 'package:json_annotation/json_annotation.dart';

part 'noticia_model.g.dart';

@JsonSerializable()
class NoticiaModel {
  final String id;
  final String titulo;
  final String resumen;
  final String contenido;
  final String imagen;
  final String fecha; // DateTime string from API

  NoticiaModel({
    required this.id,
    required this.titulo,
    required this.resumen,
    required this.contenido,
    required this.imagen,
    required this.fecha,
  });

  // Helper getter to convert string to DateTime
  DateTime get fechaDateTime {
    try {
      return DateTime.parse(fecha);
    } catch (e) {
      return DateTime.now();
    }
  }

  factory NoticiaModel.fromJson(Map<String, dynamic> json) => _$NoticiaModelFromJson(json);
  Map<String, dynamic> toJson() => _$NoticiaModelToJson(this);
}