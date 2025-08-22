import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reporte_model.g.dart';

@JsonSerializable()
class ReporteModel {
  final String id;
  final String codigo;
  final String titulo;
  final String descripcion;
  final String foto;
  final double latitud;
  final double longitud;
  final String estado;
  @JsonKey(name: 'comentario_ministerio')
  final String? comentarioMinisterio;
  final String fecha;

  ReporteModel({
    required this.id,
    required this.codigo,
    required this.titulo,
    required this.descripcion,
    required this.foto,
    required this.latitud,
    required this.longitud,
    required this.estado,
    this.comentarioMinisterio,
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

  Color get estadoColor {
    switch (estado.toLowerCase()) {
      case 'pendiente':
        return const Color(0xFFFF9800); // Orange
      case 'en_proceso':
        return const Color(0xFF2196F3); // Blue
      case 'resuelto':
        return const Color(0xFF4CAF50); // Green
      case 'rechazado':
        return const Color(0xFFD32F2F); // Red
      default:
        return const Color(0xFF757575); // Grey
    }
  }

  String get estadoDisplayName {
    switch (estado.toLowerCase()) {
      case 'pendiente':
        return 'Pendiente';
      case 'en_proceso':
        return 'En Proceso';
      case 'resuelto':
        return 'Resuelto';
      case 'rechazado':
        return 'Rechazado';
      default:
        return estado;
    }
  }

  factory ReporteModel.fromJson(Map<String, dynamic> json) => _$ReporteModelFromJson(json);
  Map<String, dynamic> toJson() => _$ReporteModelToJson(this);
}

@JsonSerializable()
class CreateReporteModel {
  final String titulo;
  final String descripcion;
  final String foto; // base64
  final double latitud;
  final double longitud;

  CreateReporteModel({
    required this.titulo,
    required this.descripcion,
    required this.foto,
    required this.latitud,
    required this.longitud,
  });

  Map<String, dynamic> toJson() => _$CreateReporteModelToJson(this);
}
