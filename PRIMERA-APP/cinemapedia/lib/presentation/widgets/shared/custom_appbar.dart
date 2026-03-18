import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia/presentation/providers/Providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends ConsumerWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ), // Espacio horizontal
        child: Row(
          children: [
            Icon(Icons.movie_creation_outlined, color: colors.primary),
            const SizedBox(width: 5),
            Text('Cinemapedia', style: titleStyle),
            const Spacer(),
            IconButton(onPressed: () async {

              final searchMovies = ref.read(searchMoviesProvider);// obtengo las peliculas actuales del provider
              final searchQuery = ref.read(searchQueriesProvider); // obtengo la ultima busqueda realizada

              showSearch<Movie?>(context: context, 
                query: searchQuery, // le pasamos el contexto de la pantalla actual ejm: MovieScreen
                delegate: SearchMovieDelegate(
                  initialMovies: searchMovies,
                  searchMovies: ref.read(searchMoviesProvider.notifier).searchMoviesQuery,
                  isFromSearchView: false, // 🆕 NO viene desde SearchView
                )
              ).then((movie){
                if(movie == null) return;
                context.push('/movie/${movie.id}'); // Navegamos a la pantalla de detalles
              });

            }, icon: const Icon(Icons.search)),
          ],
        ),
      ),
    );
  }
}
