

import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final searchQueriesProvider = StateProvider<String>((ref)=>'');

final searchMoviesProvider = StateNotifierProvider<SearchMoviesNotifier, List<Movie>>((ref) {
  final moviesRepository = ref.watch(moviesRepositoryProvider);

  return SearchMoviesNotifier(
    searchMovies: moviesRepository.searchMovies,
    ref: ref
  );
});


typedef SearchMoviesCallback = Future<List<Movie>> Function(String query);


class SearchMoviesNotifier extends StateNotifier<List<Movie>> {
  final SearchMoviesCallback searchMovies;
  final Ref ref;

  SearchMoviesNotifier({
    required this.searchMovies,
    required this.ref
  }): super([]);

  Future<List<Movie>> searchMoviesQuery(String query) async {


    final List<Movie> movies = await searchMovies(query); // llamo a la funcion que me pasan para buscar las peliculas
    ref.read(searchQueriesProvider.notifier).update((state) => query); // actualizo el estado del query 

    state = movies; // actualizo el estado de las peliculas

    return movies;
  }

}