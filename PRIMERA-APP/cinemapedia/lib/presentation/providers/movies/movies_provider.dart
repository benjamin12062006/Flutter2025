// Nuevo archivo creado con el nombre indicado.import 'package:cinemapedia/domain/source/movie_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/source/movie_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/movie_repository_implement.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';




typedef MovieCallback = Future<List<Movie>> Function({int page}); // Definición del tipo de callback con un parámetro opcional y typedef hace que: sea más fácil cambiar la firma del callback en el futuro.

StateNotifierProvider<MoviesNotifier,List<Movie>> _createMovieProvider(
  MovieCallback Function(dynamic) repositoryMethod // pasamos una función que recibe el repositorio y devuelve la función de obtención de películas correspondiente
){
  return StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
    final fetchFunction = repositoryMethod(ref.watch(moviesRepositoryProvider)); // Obtiene la función de obtención de películas del repositorio
    return MoviesNotifier(fetchMoreMovies: fetchFunction);
  });

}

final nowPlayingMoviesProvider = _createMovieProvider((repo)=> repo.getNowPlaying); 
final popularMoviesProvider = _createMovieProvider((repo)=> repo.getPopular);
final upcomingMoviesProvider = _createMovieProvider((repo)=> repo.getUpComing);
final topRatedMoviesProvider = _createMovieProvider((repo)=> repo.getTopRated);


class MoviesNotifier extends StateNotifier<List<Movie>> {

  int currentPage = 0;
  bool isLoading = false;
  MovieCallback fetchMoreMovies;


  MoviesNotifier({
    required this.fetchMoreMovies
  }): super([]); // Inicializa el estado con una lista vacía

  Future<void> loadNextPage() async {
    if(isLoading) return; // Si ya está cargando, no hacer nada
    isLoading = true; // Indica que se está cargando
    currentPage++;
    final List<Movie> movies = await fetchMoreMovies(page: currentPage);
    state = [...state, ...movies]; // Agrega las nuevas películas al estado actual
    await Future.delayed(const Duration(milliseconds: 300));
    isLoading = false; // Indica que ha terminado de cargar
  }
}