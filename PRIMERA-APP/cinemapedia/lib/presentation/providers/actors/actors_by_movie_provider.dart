import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final ActorsByMovieProvider = StateNotifierProvider<ActorMapNotifier, Map<String, List<Actor>>>((ref){
  final actorRepository  = ref.watch(actorRepositoryProvider);
  return ActorMapNotifier(getActorsByMovie: actorRepository.getActorsByMovie);
});

typedef GetActorsByMovieCallback = Future<List<Actor>> Function(String movieId);

class ActorMapNotifier extends StateNotifier<Map<String, List<Actor>>>{ 
  final GetActorsByMovieCallback getActorsByMovie;
  ActorMapNotifier({
    required this.getActorsByMovie, // Callback para obtener los actores por pelicula
  }): super({}); // Estado inicial es un mapa vacio

  Future<void> loadActors(String movieId) async {
    // el state viene siendo el mapa actual osea las peliculas que ya tenemos cargadas
    if(state[movieId] != null) return; // Si ya existe la pelicula no hacer nada
    final List<Actor> actors = await getActorsByMovie(movieId); // Obtener la pelicula usando el callback
    state = {...state,movieId : actors}; // Actualiza el estado agregando la nueva pelicula al mapa
  }


}