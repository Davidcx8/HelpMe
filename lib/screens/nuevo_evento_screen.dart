// screens/nuevo_evento_screen.dart — Formulario para registrar un nuevo evento

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/evento_provider.dart';
import '../utils/constants.dart';

class NuevoEventoScreen extends StatefulWidget {
  const NuevoEventoScreen({super.key});

  @override
  State<NuevoEventoScreen> createState() => _NuevoEventoScreenState();
}

class _NuevoEventoScreenState extends State<NuevoEventoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tituloCtrl = TextEditingController();
  final _descripcionCtrl = TextEditingController();

  DateTime _fecha = DateTime.now();
  int _categoriaIndice = 0; // Incendio por defecto
  File? _fotoSeleccionada;
  bool _guardando = false;

  @override
  void dispose() {
    _tituloCtrl.dispose();
    _descripcionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: const Text('Nuevo Evento', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          // Botón guardar en el AppBar para acceso rápido
          if (!_guardando)
            TextButton.icon(
              onPressed: _guardar,
              icon: const Icon(Icons.check, color: Colors.white),
              label: const Text(AppTexts.guardar, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildSelectorFoto(),
            const SizedBox(height: 24),
            _buildSelectorCategoria(),
            const SizedBox(height: 20),
            _buildSelectorFecha(),
            const SizedBox(height: 20),
            _buildCampoTexto(
              controller: _tituloCtrl,
              label: 'Título del evento',
              icon: Icons.title,
              maxLines: 1,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'El título es obligatorio' : null,
            ),
            const SizedBox(height: 16),
            _buildCampoTexto(
              controller: _descripcionCtrl,
              label: 'Descripción detallada',
              icon: Icons.description_outlined,
              maxLines: 4,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'La descripción es obligatoria' : null,
            ),
            const SizedBox(height: 32),
            _buildBotonGuardar(),
          ],
        ),
      ),
    );
  }

  // Área de selección de foto: muestra preview si ya hay foto, o botones de selección
  Widget _buildSelectorFoto() {
    return GestureDetector(
      onTap: _mostrarOpcionesFoto,
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _fotoSeleccionada == null ? AppColors.primary.withValues(alpha: 0.4) : AppColors.primary,
            width: 2,
            style: _fotoSeleccionada == null ? BorderStyle.solid : BorderStyle.solid,
          ),
        ),
        child: _fotoSeleccionada != null
            ? Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.file(_fotoSeleccionada!, fit: BoxFit.cover),
                  ),
                  // Botón para cambiar la foto sobre la previsualización
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: FloatingActionButton.small(
                      onPressed: _mostrarOpcionesFoto,
                      backgroundColor: AppColors.primary,
                      child: const Icon(Icons.edit, color: Colors.white, size: 18),
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_a_photo_outlined, size: 48, color: AppColors.primary.withValues(alpha: 0.7)),
                  const SizedBox(height: 8),
                  const Text('Toca para agregar foto *', style: TextStyle(color: AppColors.textSecondary)),
                  const Text('(obligatoria)', style: TextStyle(color: AppColors.primary, fontSize: 12)),
                ],
              ),
      ),
    );
  }

  // Chips de categoría — selector visual con ícono y color por categoría
  Widget _buildSelectorCategoria() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Categoría', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: categorias.map((cat) {
            final seleccionado = _categoriaIndice == cat.indice;
            return FilterChip(
              selected: seleccionado,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(cat.icono, size: 16, color: seleccionado ? Colors.white : cat.color),
                  const SizedBox(width: 6),
                  Text(cat.nombre, style: TextStyle(color: seleccionado ? Colors.white : AppColors.textSecondary)),
                ],
              ),
              selectedColor: cat.color,
              backgroundColor: AppColors.surface,
              checkmarkColor: Colors.white,
              showCheckmark: false,
              side: BorderSide(color: seleccionado ? cat.color : AppColors.divider),
              onSelected: (_) => setState(() => _categoriaIndice = cat.indice),
            );
          }).toList(),
        ),
      ],
    );
  }

  // Selector de fecha con DatePicker nativo
  Widget _buildSelectorFecha() {
    return InkWell(
      onTap: _seleccionarFecha,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today, color: AppColors.primary, size: 20),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Fecha del evento', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                const SizedBox(height: 2),
                Text(
                  DateFormat('dd/MM/yyyy   HH:mm').format(_fecha),
                  style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }

  Widget _buildCampoTexto({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required int maxLines,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      style: const TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        prefixIcon: Icon(icon, color: AppColors.primary),
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.divider)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.divider)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.red.shade700)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.red.shade700)),
      ),
    );
  }

  Widget _buildBotonGuardar() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton.icon(
        onPressed: _guardando ? null : _guardar,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        icon: _guardando
            ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
            : const Icon(Icons.save_outlined, color: Colors.white),
        label: Text(
          _guardando ? 'Guardando...' : AppTexts.guardar,
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // --- ACCIONES ---

  // Bottom sheet para elegir entre cámara y galería
  void _mostrarOpcionesFoto() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: AppColors.primary),
                title: const Text('Tomar foto', style: TextStyle(color: AppColors.textPrimary)),
                onTap: () { Navigator.pop(context); _tomarFoto(ImageSource.camera); },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: AppColors.primary),
                title: const Text('Elegir de galería', style: TextStyle(color: AppColors.textPrimary)),
                onTap: () { Navigator.pop(context); _tomarFoto(ImageSource.gallery); },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _tomarFoto(ImageSource fuente) async {
    final provider = context.read<EventoProvider>();
    final foto = await provider.seleccionarFoto(fuente);
    if (foto != null) setState(() => _fotoSeleccionada = foto);
  }

  Future<void> _seleccionarFecha() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (fecha == null) return;
    if (!mounted) return;

    final hora = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_fecha));
    if (hora == null) return;

    setState(() => _fecha = DateTime(fecha.year, fecha.month, fecha.day, hora.hour, hora.minute));
  }

  Future<void> _guardar() async {
    // Validamos foto manualmente (no es un TextFormField)
    if (_fotoSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('La foto es obligatoria'), backgroundColor: Colors.orange, behavior: SnackBarBehavior.floating),
      );
      return;
    }

    if (!_formKey.currentState!.validate()) return;

    setState(() => _guardando = true);

    final provider = context.read<EventoProvider>();
    final exito = await provider.crearEvento(
      titulo: _tituloCtrl.text.trim(),
      descripcion: _descripcionCtrl.text.trim(),
      fecha: _fecha,
      categoriaIndice: _categoriaIndice,
      fotoTemporal: _fotoSeleccionada,
    );

    if (!mounted) return;
    setState(() => _guardando = false);

    if (exito) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppTexts.eventoGuardado),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error al guardar. Intente de nuevo.'), backgroundColor: Colors.red, behavior: SnackBarBehavior.floating),
      );
    }
  }
}

//nuevos eventos creados desde la app (fundamental par la funcionalidad de los eventos en la app)