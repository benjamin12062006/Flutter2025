import 'dart:ffi';


import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/Providers.dart';


import 'package:cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movie_info_provider.dart';
import 'package:cinemapedia/presentation/providers/storage/favorite_movies_provider.dart';
import 'package:cinemapedia/presentation/screens/movies/is_favorite_movie_provider.dart';
import 'package:flutter/material.dart';


import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovieScreen extends ConsumerStatefulWidget {
  static const name = 'movie-screen';
  final String movieId;

  const MovieScreen({super.key, required this.movieId});

  @override
    MovieScreenState createState() => MovieScreenState();
}


class MovieScreenState extends ConsumerState<MovieScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(movieInfoProvider.notifier).loadMovie(widget.movieId);
    ref.read(ActorsByMovieProvider.notifier).loadActors(widget.movieId);
  }

  @override
  Widget build(BuildContext context) {

    final Movie? movie = ref.watch(movieInfoProvider)[widget.movieId]; // Obtener la pelicula del estado usando el movieId

    if (movie == null ){
      return Scaffold(body: Center(
        child: Center(child: CircularProgressIndicator(strokeWidth: 2.0)))
      );
    }

    return Scaffold(
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          _CustosliveAppbar(movie: movie),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index)=> __MovieDetails(movie: movie,),
              childCount: 1
            ),
          )
          
        ],
      ),
    );
  }
}

class __MovieDetails extends StatelessWidget {

  final Movie? movie;

  const __MovieDetails({
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size; // Tamaño de la pantalla
    final textStyle = Theme.of(context).textTheme;



    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // Alineacion al inicio es decir a la izquierda
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  movie!.posterPath,
                  width: size.width * 0.3 ,

                ),
              ),
              const SizedBox(width: 10,),
              SizedBox(
                width: (size.width -40) * 0.7,
                child: Column( crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(movie!.title, style: textStyle.titleLarge,),
                    Text(movie!.overview,)
                  ],
                ),
              )
              
            ],
          ),
          
        ), // Espacio alrededor del contenido
        Padding(
          padding: const EdgeInsets.all(8),
          child: Wrap(
            children: [
              ...movie!.genreIds.map(
                (genere) => Container(
                  margin: const EdgeInsets.only(
                    right: 10,
                  ), // Espacio entre los generos
                  child: Chip(
                    // Chip es un widget que muestra una etiqueta con un borde redondeado
                    label: Text(genere), // Texto del genero
                    shape: RoundedRectangleBorder(
                      // Borde redondeado el shape es: la forma del chip
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        //TODO: Mostrar actores
        const SizedBox(height: 17),
        _ActorsByMovie(movieId: movie!.id.toString()),
        const SizedBox(height: 50),
        
      ],
    );
  }
}

class _ActorsByMovie extends ConsumerWidget {
  final String movieId;
  const _ActorsByMovie({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, ref) {
    final actors = ref.watch(ActorsByMovieProvider)[movieId];
    if(actors == null){
      return const Center(child: CircularProgressIndicator(strokeAlign: 2.0,),);
    }
    return SizedBox(
      height: 300,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: actors.length,
          itemBuilder: (context, index) {
            
            final actor = actors[index];
            return Container(
              padding: const EdgeInsets.all(8.0),
              width: 135,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeInRight(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        actor.profilePath,
                        width: 135,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5,),
                  Text(actor.name, maxLines: 2,),
                  Text(actor.character ?? '', 
                  maxLines: 2,
                  style: const TextStyle(fontWeight: FontWeight.bold, overflow: TextOverflow.ellipsis) , )
                ],
              ),
            );
          },
      )
    );
  }
}


class _CustosliveAppbar extends ConsumerWidget {
  final Movie movie;
  // mostra por consola

  const _CustosliveAppbar({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size; // Tamaño de la pantalla
    final isFavoriteFuture = ref.watch(isFavoriteMovieProvider(movie.id));
    return SliverAppBar(
      backgroundColor: Colors.black,
      expandedHeight: size.height * 0.7,
      foregroundColor: Colors.white, // Color del texto
      actions: [
        IconButton(
          onPressed: () async{
            await ref.read(favoritesMoviesProvider.notifier).toggleFavoriteMovie(movie);
            ref.invalidate(isFavoriteMovieProvider(movie.id)); // Invalidar para forzar recarga
          },
          icon: isFavoriteFuture.when(
            data: (isFavorite) => isFavorite 
              ? const Icon(Icons.favorite, color: Colors.red,) 
              : const Icon(Icons.favorite_border_outlined),
              error: (error, stackTrace) => throw Exception(error),
              loading: () => const CircularProgressIndicator(strokeWidth: 2),
          )
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        // title: Text(
        //   movie.title,
        //   style: const TextStyle(fontSize: 20, color: Colors.white),
        //   textAlign: TextAlign.start,
        // ),
        background: Stack(
          children: [
            SizedBox.expand(
              child: Image.network(
                  movie.posterPath,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if(loadingProgress != null){
                      return const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(child: CircularProgressIndicator(strokeWidth: 2.0,),),
                      );
                    }
                    return FadeIn(child: child);
                  },
                ),
            ),
            const _CustomGradient(
              height: 0.7,
              width: 1.0,
              begin: Alignment.center,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black87
              ]
            ),
            const _CustomGradient(
              height: 0.0,
              width: 0.3,
              begin: Alignment.topLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.black87,
                Colors.transparent
              ]
            ),
            //sp,bra dl botn de favortite
            const _CustomGradient(
              height: 0.0,
              width: 0.3,
              begin: Alignment.topRight,
              end: Alignment.centerRight,
              colors: [
                Colors.black87,
                Colors.transparent
              ]
            )
          ],
        ),
      ),
      
    );
  }
}

class _CustomGradient extends StatelessWidget {

  final double height;
  final double width;
  final Alignment begin;
  final Alignment end;
  final List<Color> colors;
  const _CustomGradient({super.key, required this.height, required this.width, required this.begin, required this.end, required this.colors});


  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      // Oculta la imagen mientras carga
      child: DecoratedBox(
        // Cuadro decorado que se muestra mientras se carga la imagen
        decoration: BoxDecoration(
          // Degradado
          gradient: LinearGradient(
            begin: begin, // Donde empieza el degradado
            end: end, // Donde termina el degradado
            stops: [height, width], // altura donde empieza y termina el degradado
            colors: colors,
          ),
        ),
      ),
    );
  }
}
