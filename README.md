# Flutter Budget App (Scaffold)

Este zip contiene un scaffold completo en `lib/` más `pubspec.yaml` para una aplicación Flutter que:
- Gestiona manuales, productos, clientes y presupuestos.
- Guarda datos en SQLite.
- Permite editar una plantilla para PDFs.
- Genera PDF profesional y lo comparte/guarda.

**Pasos para probar (línea de comandos, sin Android Studio):**

1. Instala Flutter y Android SDK command-line tools (asegúrate `flutter` está en PATH).
2. Descomprime este zip.
3. Desde la carpeta del proyecto:
   ```bash
   flutter pub get
   flutter create .
   ```
   El segundo comando (`flutter create .`) generará las carpetas `android/`, `ios/` y demás archivos de plataforma si faltan.
4. Conecta un dispositivo físico o usa `flutter run` en un dispositivo:
   ```bash
   flutter run
   ```
5. Si quieres compilar:
   ```bash
   flutter build apk --release
   ```

**Notas:**
- Plataforma: Android / iOS.
- UI mínima y funcional; puedes extender componentes en `lib/modules`.
- El README dentro del proyecto explica la estructura y tablas SQLite.
