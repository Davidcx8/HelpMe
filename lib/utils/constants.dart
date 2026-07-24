// utils/constants.dart — Paleta de colores, categorías y textos globales
// Autor: Jose David Castillo — Matrícula: 20241546

import 'package:flutter/material.dart';

// Colores institucionales de la app (Dark Mode / tema emergencia)
class AppColors {
  static const Color primary      = Color(0xFFD32F2F); // Rojo principal
  static const Color primaryDark  = Color(0xFFB71C1C); // AppBar y degradados
  static const Color secondary    = Color(0xFF1A237E); // Azul marino
  static const Color background   = Color(0xFF0D0D0D); // Fondo global
  static const Color surface      = Color(0xFF1E1E1E); // Tarjetas y modales
  static const Color textPrimary  = Color(0xFFFFFFFF); // Texto principal
  static const Color textSecondary= Color(0xFFB0B0B0); // Subtítulos y fechas
  static const Color divider      = Color(0xFF2E2E2E); // Bordes y separadores
}

// Modelo de una categoría de emergencia con nombre, ícono y color temático
class CategoriaEvento {
  final String nombre;
  final IconData icono;
  final Color color;
  final int indice;

  const CategoriaEvento({
    required this.nombre,
    required this.icono,
    required this.color,
    required this.indice,
  });
}

// Lista inmutable de categorías — el índice corresponde a `Evento.categoriaIndice`
const List<CategoriaEvento> categorias = [
  CategoriaEvento(nombre: 'Incendio',  icono: Icons.local_fire_department, color: Color(0xFFFF5722), indice: 0),
  CategoriaEvento(nombre: 'Accidente', icono: Icons.car_crash,             color: Color(0xFFFFB300), indice: 1),
  CategoriaEvento(nombre: 'Rescate',   icono: Icons.hiking,                color: Color(0xFF00897B), indice: 2),
  CategoriaEvento(nombre: 'Médico',    icono: Icons.medical_services,      color: Color(0xFF1E88E5), indice: 3),
  CategoriaEvento(nombre: 'Otro',      icono: Icons.help_outline,           color: Color(0xFF8E24AA), indice: 4),
];

// Retorna la categoría por índice; si está fuera de rango, devuelve "Otro" como fallback
CategoriaEvento getCategoriaByIndice(int indice) {
  if (indice < 0 || indice >= categorias.length) return categorias[4];
  return categorias[indice];
}

// Textos estáticos de la UI centralizados para fácil mantenimiento
class AppTexts {
  static const String appName              = 'HelpMe';
  static const String listaVacia           = 'Aún no hay eventos registrados';
  static const String listaVaciaSubtitulo  = 'Toca el botón + para registrar el primer evento';
  static const String eventoGuardado       = 'Evento guardado ✅';
  static const String eventoEliminado      = 'Evento eliminado �️';
  static const String confirmarEliminar    = '¿Eliminar este evento?';
  static const String confirmarEliminarMsg = 'Esta acción no se puede deshacer.';
  static const String cancelar             = 'Cancelar';
  static const String eliminar             = 'Eliminar';
  static const String guardar              = 'Guardar';
  static const String exportarPdf         = 'Exportar PDF';
  static const String autor               = 'Jose David Castillo';
  static const String matricula           = '20241546';
}

// Continuar agregando constantes estaticas de requerirlo (Features/mejoras)




























































