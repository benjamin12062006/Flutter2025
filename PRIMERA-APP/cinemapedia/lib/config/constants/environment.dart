// Archivo de constantes para la configuración del proyecto.
import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String themMovieApiKey = dotenv.env['THE_MOVIE_KEY']??'No hay API Key';
}