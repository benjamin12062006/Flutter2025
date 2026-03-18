

import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/domain/repositories/actors_repository.dart';
import 'package:cinemapedia/domain/source/actors_datasources.dart';

class ActorImplementation extends ActorsRepository {

  final ActorsDatasources dataSource;
  ActorImplementation(this.dataSource);

  @override
  Future<List<Actor>> getActorsByMovie(String movieId) {
    return dataSource.getActorsByMovie(movieId);
  }    
}