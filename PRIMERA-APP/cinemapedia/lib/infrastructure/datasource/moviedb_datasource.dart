import 'dart:convert';

import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/source/movie_datasource.dart';
import 'package:cinemapedia/infrastructure/mappers/movie_mapper.dart';
import 'package:cinemapedia/infrastructure/models/movieDb/movieDb_response.dart';
import 'package:cinemapedia/infrastructure/models/movieDb/movie_details.dart';
import 'package:dio/dio.dart';

class MovieDbDataSource extends MoviesDataSource {
  final dio = Dio(BaseOptions(
    baseUrl: 'https://api.themoviedb.org/3',
    queryParameters: {
      'api_key': Environment.themMovieApiKey,
      'language': 'es-ES',
    }
  ));
  List<Movie> _jsonMovies(Map<String, dynamic> json) {
    final movieDBResponse = MovieDbResponse.fromJson(json);

    final List<Movie> movies = movieDBResponse.results
        .where((movieDb) => movieDb.posterPath != '') // filtro las peliculas que no tienen poster
        .map((movieDB) => MovieMapper.movieDBTOENTITY(movieDB))
        .toList();

    return movies;
  }


  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get('/movie/now_playing',
      queryParameters: {
        'page': page
      }
    );
    return _jsonMovies(response.data);
  }
  
  @override
  Future<List<Movie>> getPopular({int page = 1}) async {

    final response = await dio.get('/movie/popular',
      queryParameters: {
        'page': page
      }
    );

    return _jsonMovies(response.data);
  }
  
  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    final response = await dio.get('/movie/top_rated',
      queryParameters: {
        'page':page
      });
      return _jsonMovies(response.data);
  }
  
  @override
  Future<List<Movie>> getUpComing({int page = 1}) async {
    final response = await dio.get('/movie/upcoming',
      queryParameters: {
        'page':page
      });
      return _jsonMovies(response.data);
  }
  
  @override
  Future<Movie> getMovieById(String movieId) async {
    final response = await dio.get('/movie/$movieId',);
    if(response.statusCode != 200) throw Exception('Movie with id: $movieId not found');

    final movieDB = MovieDetails.fromJson(response.data);
    final Movie movie = MovieMapper.movieDetailsToEntity(movieDB);
    return movie;


  }
  
  @override
  Future<List<Movie>> searchMovies(String query) async {

    if(query.isEmpty) return [];

    final response = await dio.get('/search/movie',
      queryParameters: {
        'query': query // nos devuelve la busqueda en formato de query ejmplo: ?query=batman
      });
      return _jsonMovies(response.data);
  }
}