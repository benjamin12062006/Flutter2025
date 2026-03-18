import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/movies_storage_repository.dart';
import 'package:cinemapedia/presentation/providers/storage/local_storage_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final favoritesMoviesProvider = StateNotifierProvider((ref){
  final localStorageRepository = ref.watch(localStorageRepositoryProvider); // Obtener la instancia del repositorio
  return StorageMoviesNotifier(localStorageRepository: localStorageRepository); // Pasarla al StateNotifier

});


class StorageMoviesNotifier extends StateNotifier<Map<int, Movie>> {
  int page = 0;
  final MoviesStorageRepository localStorageRepository;
  StorageMoviesNotifier({required this.localStorageRepository}): super({});

  Future<List<Movie>> loadNextPage() async {
    final movies = await localStorageRepository.loadMovies(
      limit: 20, 
      offset: 20 * page
    );
    
    if (mounted) {
      page++;
      final remtMovies = <int, Movie>{};

      for(final movie in movies) {
        remtMovies[movie.id] = movie;
      }

      state = {...state, ...remtMovies};
    }

    return movies;
  }

  Future<void> toggleFavoriteMovie(Movie movie) async {
    // Primero, cambiar el estado en la base de datos
    await localStorageRepository.toggleFavorite(movie);
    
    // Verificar que el notifier aún esté montado antes de actualizar el estado
    if (mounted) {
      // Luego, actualizar el estado local
      final isFavorite = await localStorageRepository.isMovieFavorite(movie.id);
      if (isFavorite) {
        // Si es favorito, agregarlo al estado
        state = {...state, movie.id: movie};
      } else {
        // Si no es favorito, quitarlo del estado
        state = {...state}..remove(movie.id);
      }
    }
  }
}