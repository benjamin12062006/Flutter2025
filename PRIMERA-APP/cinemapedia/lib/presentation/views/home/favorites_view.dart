

import 'package:cinemapedia/presentation/providers/storage/favorite_movies_provider.dart';
import 'package:cinemapedia/presentation/widgets/movies/movies_mazonry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesView extends ConsumerStatefulWidget {
  static const name = 'favorites-view';
  const FavoritesView({super.key});

  @override
  ConsumerState<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends ConsumerState<FavoritesView> {
  @override
  void initState() {
    ref.read(favoritesMoviesProvider.notifier).loadNextPage();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final favoritesMovie = ref.watch(favoritesMoviesProvider);
    final movies = favoritesMovie.values.toList();

    return Scaffold(
      body: MoviesMasonry(movies: movies
        , loadNextPage:() => ref.read(favoritesMoviesProvider.notifier).loadNextPage(), // pasar la funcion loadNextPage del provider para cargar mas peliculas
      )
    );
  }
}