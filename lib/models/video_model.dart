import 'package:json_annotation/json_annotation.dart';

part 'video_model.g.dart';

@JsonSerializable()
class VideoModel {
  final String id;
  final String titulo;
  final String descripcion;
  final String url;
  final String thumbnail;
  final String categoria;
  final String duracion; // formato "MM:SS" o "HH:MM:SS"

  VideoModel({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.url,
    required this.thumbnail,
    required this.categoria,
    required this.duracion,
  });

  // Convertir duracion string a segundos para compatibilidad
  int get duracionEnSegundos {
    final parts = duracion.split(':');
    if (parts.length == 2) {
      // Formato MM:SS
      final minutes = int.tryParse(parts[0]) ?? 0;
      final seconds = int.tryParse(parts[1]) ?? 0;
      return minutes * 60 + seconds;
    } else if (parts.length == 3) {
      // Formato HH:MM:SS
      final hours = int.tryParse(parts[0]) ?? 0;
      final minutes = int.tryParse(parts[1]) ?? 0;
      final seconds = int.tryParse(parts[2]) ?? 0;
      return hours * 3600 + minutes * 60 + seconds;
    }
    return 0;
  }

  String get duracionFormateada {
    return duracion; // La API ya devuelve el formato correcto
  }

  factory VideoModel.fromJson(Map<String, dynamic> json) => _$VideoModelFromJson(json);
  Map<String, dynamic> toJson() => _$VideoModelToJson(this);
}