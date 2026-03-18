
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia/presentation/providers/Providers.dart';

final initialLoadingProvider = Provider<bool>((ref) {
    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider).isEmpty;
    final popularMovies = ref.watch(popularMoviesProvider).isEmpty;
    final upComingMovies = ref.watch(upcomingMoviesProvider).isEmpty;
    final topRatedMovies = ref.watch(topRatedMoviesProvider).isEmpty;

    return nowPlayingMovies || popularMovies || upComingMovies || topRatedMovies; // Si alguna de las listas está vacía, devuelve true
});