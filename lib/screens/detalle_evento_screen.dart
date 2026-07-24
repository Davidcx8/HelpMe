// screens/detalle_evento_screen.dart — Detalle completo de un evento con exportación PDF

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/evento.dart';
import '../providers/evento_provider.dart';
import '../utils/constants.dart';

class DetalleEventoScreen extends StatelessWidget {
  final Evento evento;

  const DetalleEventoScreen({super.key, required this.evento});

  @override
  Widget build(BuildContext context) {
    final categoria = getCategoriaByIndice(evento.categoriaIndice);
    final fechaFormateada = DateFormat('dd/MM/yyyy   HH:mm').format(evento.fecha);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context, categoria),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildChipCategoria(categoria),
                  const SizedBox(height: 12),
                  Text(evento.titulo, style: const TextStyle(color: AppColors.textPrimary, fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  _buildInfoRow(Icons.calendar_today, fechaFormateada),
                  if (evento.tieneUbicacion) ...[
                    const SizedBox(height: 4),
                    _buildInfoRow(
                      Icons.location_on_outlined,
                      'Lat: ${evento.latitud!.toStringAsFixed(5)},  Long: ${evento.longitud!.toStringAsFixed(5)}',
                    ),
                  ],
                  const SizedBox(height: 20),
                  const Divider(color: AppColors.divider),
                  const SizedBox(height: 16),
                  const Text('Descripción', style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Text(evento.descripcion, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, height: 1.6)),
                  const SizedBox(height: 32),
                  _buildBotonExportarPdf(context),
                  const SizedBox(height: 24),
                  // Pie con autor/matrícula visible en pantalla (requisito de entrega)
                  _buildPieAutor(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // SliverAppBar con foto en hero como cabecera expansible
  Widget _buildSliverAppBar(BuildContext context, CategoriaEvento categoria) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      backgroundColor: AppColors.primaryDark,
      iconTheme: const IconThemeData(color: Colors.white),
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          // El tag coincide con el usado en EventoCard para la animación fluida
          tag: evento.id,
          child: evento.rutaFoto != null
              ? Image.file(
                  File(evento.rutaFoto!),
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _buildPlaceholderFoto(categoria),
                )
              : _buildPlaceholderFoto(categoria),
        ),
      ),
    );
  }

  Widget _buildPlaceholderFoto(CategoriaEvento categoria) {
    return Container(
      color: categoria.color.withValues(alpha: 0.2),
      child: Icon(categoria.icono, size: 80, color: categoria.color),
    );
  }

  Widget _buildChipCategoria(CategoriaEvento categoria) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: categoria.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: categoria.color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(categoria.icono, size: 16, color: categoria.color),
          const SizedBox(width: 6),
          Text(categoria.nombre, style: TextStyle(color: categoria.color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icono, String texto) {
    return Row(
      children: [
        Icon(icono, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Expanded(child: Text(texto, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13))),
      ],
    );
  }

  Widget _buildBotonExportarPdf(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton.icon(
        onPressed: () => context.read<EventoProvider>().exportarPdf(evento, context),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.secondary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        icon: const Icon(Icons.picture_as_pdf_outlined, color: Colors.white),
        label: const Text(AppTexts.exportarPdf, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }

  // Footer con nombre y matrícula visible en pantalla — requisito de entrega
  Widget _buildPieAutor() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          const Icon(Icons.verified_user_outlined, color: AppColors.textSecondary, size: 20),
          const SizedBox(height: 6),
          Text(
            'Desarrollado por ${AppTexts.autor}',
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
            textAlign: TextAlign.center,
          ),
          Text(
            'Matrícula: ${AppTexts.matricula}',
            style: const TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// AGREGA MAS DETALLES DE EVENTOS A NECESIDAD 