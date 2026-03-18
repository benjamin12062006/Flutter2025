import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesStorageDatasource {
  Future<void> toggleFavoriteMovie(Movie movie);

  Future<bool> isMovieFavorite(int movieId);

  Future<List<Movie>> loadAllFavoriteMovies({
    int limit = 10,
    int offset = 0
  });
}