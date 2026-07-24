// ============================================================
// main.dart — Punto de entrada de HelpMe
// Autor: Jose David Castillo — Matrícula: 20241546
// ============================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/evento.dart';
import 'providers/evento_provider.dart';
import 'screens/lista_eventos_screen.dart';
import 'screens/acerca_de_screen.dart';
import 'services/evento_service.dart';
import 'utils/constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializamos Hive antes de cualquier widget
  final eventoService = EventoService();
  await eventoService.initHive();

  runApp(
    // MultiProvider permite inyectar múltiples providers en el árbol de widgets.
    // Aquí solo tenemos uno, pero la estructura facilita escalar.
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EventoProvider(eventoService)),
      ],
      child: const HelpMeApp(),
    ),
  );
}

class HelpMeApp extends StatelessWidget {
  const HelpMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppTexts.appName,
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(),
      initialRoute: '/',
      routes: {
        '/': (_) => const ListaEventosScreen(),
        '/acerca': (_) => const AcercaDeScreen(),
      },
    );
  }

  // Tema Material 3 con paleta de emergencia rojo/oscuro
  ThemeData _buildTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
        surface: AppColors.surface,
      ),
      scaffoldBackgroundColor: AppColors.background,
      cardColor: AppColors.surface,
      fontFamily: 'Roboto',
      // Estilo de chips para el selector de categoría
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.primary,
        labelStyle: const TextStyle(color: AppColors.textPrimary),
        side: const BorderSide(color: AppColors.divider),
      ),
      // Snackbars flotantes por defecto
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
      ),
    );
  }
}
































































