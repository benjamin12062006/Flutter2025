

import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/widgets/movies/movie_posterlink.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class MoviesMasonry extends StatefulWidget {
  final List<Movie> movies;
  final Future<List<Movie>> Function()? loadNextPage;
  const MoviesMasonry({super.key, required this.movies, this.loadNextPage});

  @override
  State<MoviesMasonry> createState() => _MoviesMasonryState();
}

class _MoviesMasonryState extends State<MoviesMasonry> {

  bool isLastPage = false;
  bool isLoading = false;
  final scroolController = ScrollController();

  @override
  void initState() {
    super.initState();
    scroolController.addListener((){
      // if ( widget.loadNextPage == null) return;
      // si el scroll esta al fina o cerca de unso 200pc llanar laiadextpage
      if(scroolController.position.pixels +200 >= scroolController.position.maxScrollExtent){
        // widget.loadNextPage!();
        loadNextPage();
      }
    });
  }
  @override
  void dispose() {
    scroolController.dispose();
    super.dispose();
  }

  void loadNextPage() async {
    if (isLoading || isLastPage) return;
    if( widget.loadNextPage == null) return;
    isLoading = true;
    final movies =await widget.loadNextPage!(); // Esperar a que se carguen las nuevas peliculas
    isLoading = false;

    if (movies.isEmpty){
      isLastPage = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: MasonryGridView.count(
        controller: scroolController,
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        itemCount: widget.movies.length,
        itemBuilder: (context, index) {
          if (index == 1){
            return Column(
              children: [
                const SizedBox(height: 30),
                MoviePosterLink(movie: widget.movies[index]),
              ],
            );
          }
          return MoviePosterLink(movie: widget.movies[index]);
        },
      ),
    );
  }
}