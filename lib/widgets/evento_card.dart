// widgets/evento_card.dart — Tarjeta reutilizable para cada evento en la lista

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/evento.dart';
import '../utils/constants.dart';

class EventoCard extends StatelessWidget {
  final Evento evento;
  final VoidCallback onTap;
  final VoidCallback onEliminar;

  const EventoCard({
    super.key,
    required this.evento,
    required this.onTap,
    required this.onEliminar,
  });

  @override
  Widget build(BuildContext context) {
    final categoria = getCategoriaByIndice(evento.categoriaIndice);
    final fechaFormateada = DateFormat('dd/MM/yyyy • HH:mm').format(evento.fecha);

    return Dismissible(
      key: Key(evento.id),
      direction: DismissDirection.endToStart,
      // Confirmación antes de eliminar con swipe
      confirmDismiss: (_) => _confirmarEliminacion(context),
      onDismissed: (_) => onEliminar(),
      background: _buildFondoSwipe(),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider, width: 1),
          ),
          child: Row(
            children: [
              // Miniatura de la foto con Hero para animación en detalle
              _buildMiniatura(categoria),
              const SizedBox(width: 12),
              // Info: título, categoría y fecha
              Expanded(child: _buildInfo(categoria, fechaFormateada)),
              const SizedBox(width: 8),
              // Indicador de categoría (barra de color lateral)
              _buildBarraCategoria(categoria),
            ],
          ),
        ),
      ),
    );
  }

  // Miniatura con Hero tag = id del evento para animación fluida a detalle
  Widget _buildMiniatura(CategoriaEvento categoria) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(16),
        bottomLeft: Radius.circular(16),
      ),
      child: Hero(
        tag: evento.id,
        child: evento.rutaFoto != null
            ? Image.file(
                File(evento.rutaFoto!),
                width: 90,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _buildPlaceholderFoto(categoria),
              )
            : _buildPlaceholderFoto(categoria),
      ),
    );
  }

  // Placeholder cuando no hay foto — muestra el ícono de la categoría
  Widget _buildPlaceholderFoto(CategoriaEvento categoria) {
    return Container(
      width: 90,
      height: 90,
      color: categoria.color.withValues(alpha: 0.15),
      child: Icon(categoria.icono, color: categoria.color, size: 36),
    );
  }

  Widget _buildInfo(CategoriaEvento categoria, String fecha) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Chip de categoría con ícono y color
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
          color: categoria.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(categoria.icono, size: 12, color: categoria.color),
                const SizedBox(width: 4),
                Text(
                  categoria.nombre,
                  style: TextStyle(
                    fontSize: 11,
                    color: categoria.color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            evento.titulo,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            fecha,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // Barra de color lateral derecha como indicador visual de categoría
  Widget _buildBarraCategoria(CategoriaEvento categoria) {
    return Container(
      width: 5,
      height: 90,
      decoration: BoxDecoration(
        color: categoria.color,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
    );
  }

  // Fondo rojo con ícono de basura visible al hacer swipe
  Widget _buildFondoSwipe() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.red.shade800,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 24),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.delete_outline, color: Colors.white, size: 28),
          SizedBox(height: 4),
          Text('Eliminar', style: TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  // Diálogo de confirmación — retorna true solo si el usuario confirma
  Future<bool?> _confirmarEliminacion(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text(AppTexts.confirmarEliminar, style: TextStyle(color: AppColors.textPrimary)),
        content: const Text(AppTexts.confirmarEliminarMsg, style: TextStyle(color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(AppTexts.cancelar),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(AppTexts.eliminar),
          ),
        ],
      ),
    );
  }
}

// Agregar cartar de la app para los eventos






































































































































































































