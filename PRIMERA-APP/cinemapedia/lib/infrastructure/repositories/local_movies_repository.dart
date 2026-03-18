import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/movies_storage_repository.dart';
import 'package:cinemapedia/domain/source/movies_storage_datasource.dart';

class LocalMoviesRepositoryImpl implements MoviesStorageRepository { // Implementación de MoviesStorageRepository
  final MoviesStorageDatasource localDataSource;

  LocalMoviesRepositoryImpl(this.localDataSource);

  @override
  Future<bool> isMovieFavorite(int movieId) {
    return localDataSource.isMovieFavorite(movieId);
  }

  @override
  Future<List<Movie>> loadMovies({int limit = 10, int offset = 0}) {
    return localDataSource.loadAllFavoriteMovies(limit: limit, offset: offset);
  }

  @override
  Future<void> toggleFavorite(Movie movie) {
    return localDataSource.toggleFavoriteMovie(movie);
  }
}