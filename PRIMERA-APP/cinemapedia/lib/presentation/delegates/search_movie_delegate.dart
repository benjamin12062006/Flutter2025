


import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/config/helpers/human_formats.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/screens/screens.dart';
import 'package:flutter/material.dart';

typedef MovieSearchCallback  =  Future<List<Movie>> Function(String query);

class SearchMovieDelegate extends SearchDelegate<Movie?> {

  final MovieSearchCallback searchMovies;
  List<Movie> initialMovies; // las peliculas que se muestran al iniciar la busqueda
  final bool isFromSearchView; // 🆕 Indica si viene desde SearchView

  StreamController<List<Movie>> debounceMovies = StreamController.broadcast(); // para emitir eventos
  StreamController<bool> debounceLoading = StreamController.broadcast();

  SearchMovieDelegate({
    required this.searchMovies, 
    required this.initialMovies,
    this.isFromSearchView = false, // 🆕 Por defecto false
  }) :super(
      searchFieldLabel: 'Buscar pelicula',
      textInputAction: TextInputAction.done,      
   );


  Timer? _debounceTimer;

  void clearStreams(){
    debounceMovies.close();
  }

  void _onQueryChanged(String query){
      // ✅ Verificar si los streams están cerrados y recrearlos
    if (debounceMovies.isClosed) { // si el stream esta cerrado
      debounceMovies = StreamController.broadcast(); // recreo el stream
    }
    if (debounceLoading.isClosed) { // si el stream esta cerrado
      debounceLoading = StreamController.broadcast(); // recreo el stream
    }
    debounceLoading.add(true); // indico que estoy cargando
    if(_debounceTimer?.isActive ?? false) _debounceTimer!.cancel(); // si el timer esta activo, lo cancelo

    _debounceTimer = Timer(const Duration(milliseconds: 500),()async{ // despues de 500ms de que el usuario dejo de escribir, se ejecuta

      final movies = await searchMovies(query); // busco las peliculas
      debounceMovies.add(movies); // emito las peliculas
      initialMovies = movies; // actualizo las peliculas iniciales
      debounceLoading.add(false); // indico que ya no estoy cargando

    });

  }

  @override
  List<Widget>? buildActions(BuildContext context) { 
    return [
      StreamBuilder(
        initialData: false,
        stream: debounceLoading.stream,
        builder: (context, snapshot) {
          if (snapshot.data ?? false) {
            return SpinPerfect(
              duration: const Duration(seconds: 20),
              spins: 10, // girar 10 veces en 10 segundos
              infinite: true,
              child: IconButton(
                onPressed: () => query = '', // limpiar la busqueda
                icon: const Icon(Icons.refresh_rounded),
              ),
            );
          }
          return FadeIn(
            animate: query.isNotEmpty,
            duration: const Duration(milliseconds: 300),
            child: IconButton(
              onPressed: () => query = '', // limpiar la busqueda
              icon: const Icon(Icons.clear_rounded),
            ),
          );
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) { // icono a la izquierda del search bar
    return IconButton(
      onPressed: () {
        clearStreams();
        close(context,null); // cierro el search delegate
      },

      icon: const Icon(Icons.arrow_back_ios_new_rounded),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSuggestionsActions(context); // muestro las sugerencias
  }

  Widget _buildSuggestionsActions(BuildContext context){
    return StreamBuilder(
      initialData: initialMovies,
      stream: debounceMovies.stream,
      builder: (context, snapshot) {
        final movies = snapshot.data ?? []; // si no hay datos, lista vacia

        return ListView.builder(
          key: const PageStorageKey<String>('search_movies_list'), // para mantener el estado del scroll
          itemCount: movies.length,
          itemBuilder: (context, index) {
            return _MovieItem(
              movie: movies[index],
              onMovieSelected: (context, movie){
                // ✅ Usamos el parámetro para determinar el comportamiento
                if(isFromSearchView){
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => MovieScreen(movieId: movie.id.toString()),
                    ),
                  );
                  return;
                }
                
                clearStreams();
                close(context, movie);
                return;
              }
            );
          },
        );
      },

    );
    
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    _onQueryChanged(query);
    return _buildSuggestionsActions(context); // muestro las sugerencias
  }

}


class _MovieItem extends StatelessWidget {
  final Movie movie;
  final Function(BuildContext, Movie) onMovieSelected; // ✅ Tipo correcto del callback

  const _MovieItem({required this.movie, required this.onMovieSelected}); // ✅ Sin key opcional

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textStyle = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () {
        onMovieSelected(context, movie);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          children: [
            SizedBox(
              width: size.width * 0.2, // 20% del ancho de la pantalla
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  movie.posterPath,
                  loadingBuilder: (context, child, loadingProgress) => FadeIn(child: child),
                ),
              ),
             
            ),
            const SizedBox(width: 10),
      
            SizedBox(
              width: size.width * 0.7, // 80% del ancho de la pantalla
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title, style: textStyle.titleMedium),
                  (movie.overview.length > 100)
                    ? Text('${movie.overview.substring(0,100)}...',style: textStyle.bodySmall,)
                    : Text(movie.overview, style: textStyle.bodySmall,),
      
                    Row(
                      children: [
                        Icon(Icons.star_half_rounded, color: Colors.yellow.shade800,),
                        const SizedBox(width: 5),
                        Text(HumanFormats.number(movie.voteAverage,2),
                          style: textStyle.bodyMedium!.copyWith(color: Colors.yellow.shade900),
                          )
                      ],
                    )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}