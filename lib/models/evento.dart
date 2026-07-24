// models/evento.dart — Entidad de datos principal persistida con Hive
// Autor: Jose David Castillo — Matrícula: 20241546

import 'package:hive/hive.dart';

part 'evento.g.dart'; // Archivo auto-generado por build_runner — no editar manualmente

@HiveType(typeId: 0)
class Evento extends HiveObject {
  @HiveField(0)
  late String id; // UUID único del evento

  @HiveField(1)
  late String titulo;

  @HiveField(2)
  late String descripcion;

  @HiveField(3)
  late DateTime fecha;

  @HiveField(4)
  late int categoriaIndice; // Índice que apunta a la lista `categorias` en constants.dart

  @HiveField(5)
  String? rutaFoto; // Ruta absoluta en el almacenamiento interno del dispositivo

  @HiveField(6)
  double? latitud;

  @HiveField(7)
  double? longitud;

  Evento({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.fecha,
    required this.categoriaIndice,
    this.rutaFoto,
    this.latitud,
    this.longitud,
  });

  // Constructor vacío requerido por Hive para deserialización interna
  Evento.vacio()
      : id = '',
        titulo = '',
        descripcion = '',
        fecha = DateTime.now(),
        categoriaIndice = 4;

  // Retorna true si se registraron coordenadas GPS al crear el evento
  bool get tieneUbicacion => latitud != null && longitud != null;

  @override
  String toString() => 'Evento(id: $id, titulo: $titulo, fecha: $fecha, categoria: $categoriaIndice)';
}






























































