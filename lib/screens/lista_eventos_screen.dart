// screens/lista_eventos_screen.dart — Pantalla principal con listado de eventos

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/evento_provider.dart';
import '../utils/constants.dart';
import '../widgets/evento_card.dart';
import 'nuevo_evento_screen.dart';
import 'detalle_evento_screen.dart';

class ListaEventosScreen extends StatelessWidget {
  const ListaEventosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: Consumer<EventoProvider>(
        builder: (context, provider, _) {
          if (provider.eventos.isEmpty) return _buildEstadoVacio();
          return _buildLista(context, provider);
        },
      ),
      floatingActionButton: _buildFab(context),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primaryDark,
      elevation: 0,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.local_hospital, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          const Text(
            AppTexts.appName,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
          ),
        ],
      ),
      actions: [
        // Ícono de "Acerca de" en la esquina superior derecha
        IconButton(
          icon: const Icon(Icons.info_outline, color: Colors.white70),
          onPressed: () => Navigator.pushNamed(context, '/acerca'),
          tooltip: 'Acerca de',
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(36),
        child: _buildContadorEventos(context),
      ),
    );
  }

  // Franja inferior del AppBar con contador de eventos registrados
  Widget _buildContadorEventos(BuildContext context) {
    return Consumer<EventoProvider>(
      builder: (_, provider, __) => Container(
        width: double.infinity,
        color: AppColors.primaryDark,
        padding: const EdgeInsets.only(left: 16, bottom: 10),
        child: Text(
          '${provider.totalEventos} evento${provider.totalEventos != 1 ? 's' : ''} registrado${provider.totalEventos != 1 ? 's' : ''}',
          style: const TextStyle(color: Colors.white60, fontSize: 13),
        ),
      ),
    );
  }

  // Estado vacío centrado — se muestra cuando no hay ningún evento
  Widget _buildEstadoVacio() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment_outlined, size: 80, color: Colors.white.withValues(alpha: 0.15)),
          const SizedBox(height: 16),
          const Text(
            AppTexts.listaVacia,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          const Text(
            AppTexts.listaVaciaSubtitulo,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLista(BuildContext context, EventoProvider provider) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: provider.eventos.length,
      itemBuilder: (_, index) {
        final evento = provider.eventos[index];
        return EventoCard(
          evento: evento,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetalleEventoScreen(evento: evento)),
          ),
          onEliminar: () async {
            await provider.eliminarEvento(evento.id);
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(AppTexts.eventoEliminado),
                  backgroundColor: Colors.red,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          },
        );
      },
    );
  }

  FloatingActionButton _buildFab(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const NuevoEventoScreen()),
      ),
      backgroundColor: AppColors.primary,
      icon: const Icon(Icons.add, color: Colors.white),
      label: const Text('Nuevo Evento', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }
}















































































































































