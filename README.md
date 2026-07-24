# HelpMe 911 - App de Registro de Eventos 🚨
**Desarrollado por:** Jose David Castillo
**Matrícula:** 20241546
**Materia:** Desarrollo de Apps Móviles (ITLA)

## 📱 Descripción del Proyecto
**HelpMe** es una aplicación móvil desarrollada en **Flutter** diseñada para que un equipo de emergencias 911 registre los eventos y misiones de manera local, rápida y segura tras cada intervención.

La aplicación fue construida bajo una **Arquitectura Limpia** separando rigurosamente los Modelos, Servicios, Manejadores de Estado (Providers) y Pantallas (UI).

## ✨ Funcionalidades Principales
- **Registro Detallado:** Captura título, descripción, fecha/hora y categoría del evento (Incendio, Accidente, Rescate, Médico, Otro).
- **Almacenamiento 100% Local (Hive):** Los datos persisten en el dispositivo utilizando una base de datos NoSQL ultrarrápida.
- **Evidencia Fotográfica:** Captura de fotos desde la cámara o galería, copiándolas de forma permanente al almacenamiento interno de la app (evitando pérdida de imágenes temporales).
- **Geolocalización Automática (GPS):** Captura silenciosa de la latitud y longitud exacta del lugar del evento al momento de guardarlo.
- **Exportación a PDF:** Generación de un reporte profesional con todos los datos y la fotografía, listo para ser compartido o guardado nativamente.
- **Interfaz Fluida:** Construida con Material 3, incorporando modo oscuro nativo, animaciones `Hero` y tarjetas `Dismissible` (deslizar para borrar).

## 🛠️ Tecnologías y Paquetes Utilizados
- **Framework:** Flutter (Dart)
- **Gestión de Estado:** `provider` (Patrón ChangeNotifier)
- **Base de Datos Local:** `hive` y `hive_flutter`
- **Ubicación GPS:** `geolocator`
- **Manejo de Imágenes:** `image_picker` y `path_provider`
- **Reportes (PDF):** `pdf` y `printing`
- **Generación de Código:** `build_runner` y `hive_generator`

## 🚀 Cómo Ejecutar el Proyecto (Para Evaluadores)

**Requisitos previos:**
- Tener el SDK de Flutter instalado (v3.0 o superior).
- Un dispositivo físico conectado o un emulador (Android/iOS) ejecutándose.

**Pasos de Instalación:**

1. **Clonar o descargar** este repositorio y abrir la carpeta raíz en la terminal.

2. **Descargar las dependencias:**
   ```bash
   flutter pub get
   ```

3. **Generar los adaptadores de la base de datos (Hive):**
   *Nota: Este paso es obligatorio para que Hive sepa cómo leer/escribir el modelo de datos.*
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Ejecutar la aplicación:**
   ```bash
   flutter run
   ```

---
*Este proyecto fue construido como trabajo práctico académico, demostrando el uso de persistencia de datos complejos, sensores de hardware (Cámara/GPS) y generación de archivos (PDF) en Flutter.*
