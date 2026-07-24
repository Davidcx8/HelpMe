// providers/evento_provider.dart — Gestión de estado reactivo con ChangeNotifier
// Autor: Jose David Castillo — Matrícula: 20241546

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../models/evento.dart';
import '../services/evento_service.dart';

class EventoProvider extends ChangeNotifier {
  final EventoService _service;
  List<Evento> _eventos = [];
  bool _cargando = false;

  // Al crearse, carga inmediatamente los eventos existentes en Hive
  EventoProvider(this._service) {
    _cargarEventos();
  }

  List<Evento> get eventos => _eventos;
  bool get cargando => _cargando;
  int get totalEventos => _eventos.length;

  // Sincroniza la lista interna con Hive y notifica a la UI
  void _cargarEventos() {
    _eventos = _service.obtenerTodos();
    notifyListeners();
  }

  // Orquesta la creación completa: genera UUID, persiste foto, captura GPS,
  // guarda en Hive y actualiza la UI. Retorna true si todo fue exitoso.
  Future<bool> crearEvento({
    required String titulo,
    required String descripcion,
    required DateTime fecha,
    required int categoriaIndice,
    File? fotoTemporal,
  }) async {
    _cargando = true;
    notifyListeners();

    try {
      final id = const Uuid().v4();

      // Copia la foto al almacenamiento permanente antes de guardar el evento
      String? rutaFotoFinal;
      if (fotoTemporal != null) {
        rutaFotoFinal = await _service.copiarFotoAPermanente(fotoTemporal, id);
      }

      Position? posicion = await _service.obtenerUbicacion();

      final nuevoEvento = Evento(
        id: id,
        titulo: titulo,
        descripcion: descripcion,
        fecha: fecha,
        categoriaIndice: categoriaIndice,
        rutaFoto: rutaFotoFinal,
        latitud: posicion?.latitude,
        longitud: posicion?.longitude,
      );

      await _service.guardarEvento(nuevoEvento);
      _cargarEventos();
      return true;
    } catch (e) {
      debugPrint('Error creando evento: $e');
      return false;
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }

  Future<void> eliminarEvento(String id) async {
    await _service.eliminarEvento(id);
    _cargarEventos();
  }

  Future<void> exportarPdf(Evento evento, BuildContext context) async {
    await _service.exportarAPdf(evento, context);
  }

  Future<File?> seleccionarFoto(ImageSource fuente) async {
    return await _service.seleccionarFoto(fuente);
  }
}

// Continuar colocando eventos en providers



















  





































































