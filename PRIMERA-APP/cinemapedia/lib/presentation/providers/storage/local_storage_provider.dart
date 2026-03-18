



import 'package:cinemapedia/infrastructure/datasource/drift_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/local_movies_repository.dart';
import 'package:cinemapedia/infrastructure/repositories/movie_repository_implement.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localStorageRepositoryProvider = Provider((ref) => LocalMoviesRepositoryImpl(DriftDatasource()));