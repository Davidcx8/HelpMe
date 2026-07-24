// services/evento_service.dart — Motor de datos: Hive, Cámara, GPS y PDF
// Autor: Jose David Castillo — Matrícula: 20241546

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import '../models/evento.dart';
import '../utils/constants.dart';

class EventoService {
  static const String _boxName = 'eventos'; // Nombre de la caja Hive en disco
  late Box<Evento> _box;
  final ImagePicker _picker = ImagePicker();

  // Inicializa Hive, registra el adaptador generado y abre la caja de eventos
  Future<void> initHive() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(EventoAdapter());
    }
    _box = await Hive.openBox<Evento>(_boxName);
  }

  // Retorna todos los eventos ordenados del más reciente al más antiguo
  List<Evento> obtenerTodos() {
    final eventos = _box.values.toList();
    eventos.sort((a, b) => b.fecha.compareTo(a.fecha));
    return eventos;
  }

  // Guarda o actualiza un evento usando su id como clave única
  Future<void> guardarEvento(Evento evento) async {
    await _box.put(evento.id, evento);
  }

  // Elimina el evento de Hive y borra el archivo de foto del almacenamiento si existe
  Future<void> eliminarEvento(String id) async {
    final evento = _box.get(id);
    if (evento != null && evento.rutaFoto != null) {
      final archivo = File(evento.rutaFoto!);
      if (await archivo.exists()) await archivo.delete();
    }
    await _box.delete(id);
  }

  // Abre la cámara o galería según `fuente` y retorna el archivo seleccionado
  Future<File?> seleccionarFoto(ImageSource fuente) async {
    try {
      final XFile? imagen = await _picker.pickImage(
        source: fuente,
        imageQuality: 85,
        maxWidth: 1920,
      );
      if (imagen == null) return null;
      return File(imagen.path);
    } catch (e) {
      debugPrint('Error seleccionando foto: $e');
      return null;
    }
  }

  // Copia la foto temporal (caché) al directorio permanente de la app
  // y retorna la nueva ruta persistente nombrada con el id del evento
  Future<String?> copiarFotoAPermanente(File fotoTemporal, String eventoId) async {
    try {
      final directorioApp = await getApplicationDocumentsDirectory();
      final directorioFotos = Directory('${directorioApp.path}/fotos_eventos');
      if (!await directorioFotos.exists()) {
        await directorioFotos.create(recursive: true);
      }
      final extension = fotoTemporal.path.split('.').last;
      final rutaDestino = '${directorioFotos.path}/$eventoId.$extension';
      await fotoTemporal.copy(rutaDestino);
      return rutaDestino;
    } catch (e) {
      debugPrint('Error copiando foto: $e');
      return null;
    }
  }

  // Verifica permisos, solicita acceso al GPS y retorna la posición actual.
  // Retorna null si el GPS está desactivado, los permisos son denegados o hay error.
  Future<Position?> obtenerUbicacion() async {
    try {
      final servicioActivo = await Geolocator.isLocationServiceEnabled();
      if (!servicioActivo) return null;

      LocationPermission permiso = await Geolocator.checkPermission();
      if (permiso == LocationPermission.denied) {
        permiso = await Geolocator.requestPermission();
        if (permiso == LocationPermission.denied) return null;
      }
      if (permiso == LocationPermission.deniedForever) return null;

      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );
    } catch (e) {
      debugPrint('Error obteniendo ubicación: $e');
      return null;
    }
  }

  // Genera un PDF estructurado con todos los datos del evento (texto, foto, GPS)
  // y abre el diálogo nativo del teléfono para compartirlo o imprimirlo
  Future<void> exportarAPdf(Evento evento, BuildContext context) async {
    final categoria = getCategoriaByIndice(evento.categoriaIndice);
    final formatoFecha = DateFormat('dd/MM/yyyy HH:mm');
    final doc = pw.Document();

    // Carga la imagen del evento en bytes para incrustarla en el PDF
    pw.MemoryImage? imagenPdf;
    if (evento.rutaFoto != null) {
      final archivoFoto = File(evento.rutaFoto!);
      if (await archivoFoto.exists()) {
        imagenPdf = pw.MemoryImage(await archivoFoto.readAsBytes());
      }
    }

    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context ctx) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Encabezado rojo con título y fecha de generación
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(16),
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('#D32F2F'),
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'REPORTE DE EVENTO — HelpMe 911',
                      style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      'Generado: ${formatoFecha.format(DateTime.now())}',
                      style: pw.TextStyle(fontSize: 10, color: PdfColors.grey200),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 20),
              _buildCampoPdf('Título', evento.titulo),
              _buildCampoPdf('Categoría', categoria.nombre),
              _buildCampoPdf('Fecha del evento', formatoFecha.format(evento.fecha)),
              _buildCampoPdf('Descripción', evento.descripcion),
              if (evento.tieneUbicacion)
                _buildCampoPdf(
                  'Ubicación GPS',
                  'Lat: ${evento.latitud!.toStringAsFixed(6)}, Long: ${evento.longitud!.toStringAsFixed(6)}',
                ),
              pw.SizedBox(height: 20),
              if (imagenPdf != null) ...[
                pw.Text('FOTOGRAFÍA:', style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 8),
                pw.Center(child: pw.Image(imagenPdf, height: 250, fit: pw.BoxFit.contain)),
                pw.SizedBox(height: 20),
              ],
                pw.Divider(),
              pw.SizedBox(height: 8),
              // Firma del autor al pie del reporte
              pw.Text(
                'Desarrollado por: ${AppTexts.autor} — Matrícula: ${AppTexts.matricula}',
                style: pw.TextStyle(fontSize: 9, color: PdfColors.grey600),
              ),
            ],
          );
        },
      ),
    );

    await Printing.sharePdf(
      bytes: await doc.save(),
      filename: 'HelpMe_Evento_${evento.id.substring(0, 8)}.pdf',
    );
  }

  // Construye un bloque de campo etiqueta/valor con separador para el PDF
  pw.Widget _buildCampoPdf(String etiqueta, String valor) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text('$etiqueta:'.toUpperCase(), style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.grey700)),
          pw.SizedBox(height: 2),
          pw.Text(valor, style: const pw.TextStyle(fontSize: 13)),
          pw.Divider(color: PdfColors.grey300),
        ],
      ),
    );
  }
}

// Definan los eventos futuros y dependencias de terceros de los servicios


















































































































































































































