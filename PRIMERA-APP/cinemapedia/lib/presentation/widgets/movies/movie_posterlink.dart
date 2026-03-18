import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MoviePosterLink extends StatelessWidget {
  final Movie movie;
  const MoviePosterLink({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/home/0/movie/${movie.id}'),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: movie.posterPath.startsWith('http') 
          ? Image.network(movie.posterPath)
          : Column(
            // ponemos una altura de 197 
            children: [
              Container(
                height: 187,
                child: Image.network('https://cdn0.uncomo.com/es/posts/2/1/0/cual_es_la_diferencia_entre_ay_hay_y_ahi_19012_600.jpg'),
              )
            ],
          ),
      ),
    );
  }
}