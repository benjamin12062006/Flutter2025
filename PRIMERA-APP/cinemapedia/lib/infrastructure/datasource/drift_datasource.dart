import 'package:cinemapedia/database/database.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/source/movies_storage_datasource.dart';
import 'package:drift/drift.dart' as drift;

class DriftDatasource extends MoviesStorageDatasource {

  final AppDatabase databaseLocal;

  DriftDatasource([AppDatabase? databaseToUse ])
      : databaseLocal = databaseToUse ?? database;

  @override
  Future<bool> isMovieFavorite(int movieId) async{ 
    // Implementación pendiente
    final  query = databaseLocal.select(databaseLocal.favoriteMovies)
      ..where((table)=> table.movieId.equals(movieId));

    final favoriteMovies = await query.getSingleOrNull(); // Retorna null si no encuentra nada
    return favoriteMovies != null; // Si es diferente de null, es que la película está en favoritos
  }

  @override
  Future<List<Movie>> loadAllFavoriteMovies({int limit = 10, int offset = 0}) async {
    final query = databaseLocal.select(databaseLocal.favoriteMovies)
      ..limit(limit, offset: offset); // Paginación
    
    final favoriteMovies = await query.get(); // Lista de FavoriteMoviesData

    final movies = favoriteMovies.map((favmovie) => Movie(
      adult: false,
      backdropPath: favmovie.backdropPath,
      genreIds: const [],
      id: favmovie.movieId,
      originalLanguage: 'en',
      originalTitle: favmovie.originalTitle,
      overview: '',
      popularity: 0.0,
      posterPath: favmovie.posterPath ?? '',
      releaseDate: DateTime.now(),
      title: favmovie.title,
      video: false,
      voteAverage: favmovie.voteAverage,
      voteCount: 0
    )).toList(); // Convertimos la lista de FavoriteMoviesData a lista de Movie 

    return movies;

  }

  @override
  Future<void> toggleFavoriteMovie(Movie movie) async{ 
    final isFavorite = await isMovieFavorite(movie.id);
    if(isFavorite){
      final query = databaseLocal.delete(databaseLocal.favoriteMovies)
        ..where((table)=>table.movieId.equals(movie.id));
      await query.go(); // Elimina la película de favoritos
      return;
    }
    await databaseLocal.into(databaseLocal.favoriteMovies) // Agrega la película a favoritos
    .insert(
      FavoriteMoviesCompanion.insert(
        movieId: movie.id,
        backdropPath: movie.backdropPath,
        originalTitle: movie.originalTitle,
        posterPath: movie.posterPath,
        title: movie.title,
        voteAverage: drift.Value(movie.voteAverage), // Usamos Value para valores que no son obligatorios
      )
    );

  }
}