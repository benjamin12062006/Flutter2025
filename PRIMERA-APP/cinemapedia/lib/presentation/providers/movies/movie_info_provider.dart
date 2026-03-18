import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final movieInfoProvider = StateNotifierProvider<MovieMapNotifier, Map<String, Movie>>((ref){
  final movieRepository  = ref.watch(moviesRepositoryProvider);
  return MovieMapNotifier(getMovie: movieRepository.getMovieById); // Pasamos el callback para obtener la pelicula por id
});

typedef GetMovieCallback = Future<Movie> Function(String movieId);

class MovieMapNotifier extends StateNotifier<Map<String, Movie>>{ 
  final GetMovieCallback getMovie;
  MovieMapNotifier({
    required this.getMovie, // Callback para obtener la pelicula por id
  }): super({}); // Estado inicial es un mapa vacio

  Future<void> loadMovie(String movieId) async {
    // el state viene siendo el mapa actual osea las peliculas que ya tenemos cargadas
    if(state[movieId] != null) return; // Si ya existe la pelicula no hacer nada
    final movie = await getMovie(movieId); // Obtener la pelicula usando el callback
    state = {...state,movieId : movie}; // Actualiza el estado agregando la nueva pelicula al mapa
  }


}