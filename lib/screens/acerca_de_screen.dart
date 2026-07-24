// screens/acerca_de_screen.dart — Info de la app y créditos del desarrollador

import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AcercaDeScreen extends StatelessWidget {
  const AcercaDeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: const Text('Acerca de HelpMe', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Logo / ícono de la app
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryDark, AppColors.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: AppColors.primary.withValues(alpha: 0.4), blurRadius: 20, offset: const Offset(0, 8)),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset('Assets/helpme-icon.png', fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),
            const Text('HelpMe', style: TextStyle(color: AppColors.textPrimary, fontSize: 32, fontWeight: FontWeight.bold)),
            const Text('Registro de Eventos 911', style: TextStyle(color: AppColors.textSecondary, fontSize: 16)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(20)),
              child: const Text('v1.0.0', style: TextStyle(color: AppColors.primary, fontSize: 13)),
            ),
            const SizedBox(height: 36),
            // Tarjeta del desarrollador — tercer lugar obligatorio con nombre y matrícula
            _buildTarjetaDesarrollador(),
            const SizedBox(height: 24),
            // Descripción de funcionalidades
            _buildSeccion(
              'Funcionalidades',
              [
                _buildFeature(Icons.local_fire_department, 'Categorías de emergencia con íconos y colores'),
                _buildFeature(Icons.photo_camera, 'Registro fotográfico desde cámara o galería'),
                _buildFeature(Icons.location_on, 'Captura automática de coordenadas GPS'),
                _buildFeature(Icons.picture_as_pdf, 'Exportación de reportes en formato PDF'),
                _buildFeature(Icons.storage, 'Almacenamiento 100% local con Hive'),
              ],
            ),
            const SizedBox(height: 24),
            _buildSeccion(
              'Tecnologías',
              [
                _buildTech('Flutter', 'Framework multiplataforma'),
                _buildTech('Hive', 'Base de datos local NoSQL'),
                _buildTech('Provider', 'Manejo de estado'),
                _buildTech('Geolocator', 'Geolocalización GPS'),
                _buildTech('PDF + Printing', 'Generación y compartir PDFs'),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              '© 2024 — ${AppTexts.autor}',
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  // Tarjeta principal con nombre y matrícula — visible en pantalla
  Widget _buildTarjetaDesarrollador() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.secondary.withValues(alpha: 0.8), AppColors.primaryDark.withValues(alpha: 0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white24,
            backgroundImage: AssetImage('Assets/mi_foto.png'),
          ),
          const SizedBox(height: 12),
          const Text('Desarrollado por', style: TextStyle(color: Colors.white60, fontSize: 13)),
          const SizedBox(height: 4),
          const Text(
            AppTexts.autor,
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.5)),
            ),
            child: Text(
              'Matrícula: ${AppTexts.matricula}',
              style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 15),
            ),
          ),
          const SizedBox(height: 8),
          const Text('ITLA — Desarrollo de Apps Móviles', style: TextStyle(color: Colors.white60, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildSeccion(String titulo, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titulo, style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.divider)),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildFeature(IconData icono, String texto) {
    return ListTile(
      leading: Icon(icono, color: AppColors.primary, size: 22),
      title: Text(texto, style: const TextStyle(color: AppColors.textPrimary, fontSize: 14)),
      dense: true,
    );
  }

  Widget _buildTech(String nombre, String descripcion) {
    return ListTile(
      title: Text(nombre, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(descripcion, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.divider),
      dense: true,
    );
  }
}

// Modificar a gusto la info del desarrollador