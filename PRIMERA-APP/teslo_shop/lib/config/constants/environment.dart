// Archivo para variables de entorno y configuración.

import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  // Ejemplo de variable de entorno
  static String apiUrl = dotenv.env['API_URL'] ?? 'no esta definida';
  
  static Future<void> init() async {
    await dotenv.load(fileName: '.env');
  }
}