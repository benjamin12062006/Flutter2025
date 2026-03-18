import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/config/helpers/human_formats.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MoviesHorizontalListView extends StatefulWidget {

  final List<Movie> movies;
  final String? title;
  final String? subTitle;
  final VoidCallback? onNextPage;

  const MoviesHorizontalListView({super.key, 
  required this.movies,  this.title,  this.subTitle, this.onNextPage});

  @override
  State<MoviesHorizontalListView> createState() => _MoviesHorizontalListViewState();
}

class _MoviesHorizontalListViewState extends State<MoviesHorizontalListView> {

  final scroollController = ScrollController();

  @override
  void initState() {
    super.initState();

    scroollController.addListener((){
      if( widget.onNextPage == null ) return; 

      if( scroollController.position.pixels +200 >= scroollController.position.maxScrollExtent ){
        // Llamar el provider
        widget.onNextPage!();
      }
    });
  }

  @override
  void dispose() {
    scroollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350,
      child: Column(
        children: [
          if( widget.title != null || widget.subTitle != null )
            _MoviePoster(title: widget.title, subTitle: widget.subTitle),

            Expanded(
              child: ListView.builder(
                controller: scroollController,
                itemBuilder: (context, index) {
                  return FadeInRight(child: _Slide(movie: widget.movies[index]));
                },
                itemCount: widget.movies.length,
                scrollDirection: Axis.horizontal,
                physics:  const BouncingScrollPhysics(),

              ),
            )
        ],
      ),

    );
  }
}


class _Slide extends StatelessWidget {

  final Movie movie;

  const _Slide({ required this.movie});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                fit: BoxFit.cover,
                movie.posterPath,
                width: 150,
                loadingBuilder: (context, child, loadingProgress) {
                  if(loadingProgress != null){
                    return const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Center(child: CircularProgressIndicator(strokeAlign: 2,),),
                    );
                  }
                  return GestureDetector(
                    onTap:() => context.push('/movie/${movie.id}'),
                    child: FadeIn(child: child));
                },
              ),
            ),
          ),
          SizedBox(height: 5,),

          //
          SizedBox(
            width: 150,
            child: Text(
              movie.title,
              maxLines: 2,
              style: titleStyle.titleSmall ,
            ),
          ),

          SizedBox(
            width: 150,
            child: Row(
              children: [
                Icon(Icons.star_half_outlined, color: Colors.yellow.shade800 ,),
                const SizedBox(width: 3,),
                Text(HumanFormats.number(movie.voteAverage), style: titleStyle.bodyMedium?.copyWith(color: Colors.yellow.shade800),),
                const Spacer(),
                Text(HumanFormats.number(movie.popularity), style: titleStyle.bodyMedium,),
              ],
            ),
          )
        ],
      ),
    );
  }

}



class _MoviePoster extends StatelessWidget {
  final String? title ;
  final String? subTitle ; 

  const _MoviePoster({super.key, this.title, this.subTitle});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge;
    return Container(
      padding: const EdgeInsets.only(top: 10, bottom: 5), // Espacio vertical
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
            if(title != null)
              Text(title!, style: titleStyle,),
            const Spacer(),
            if(subTitle != null)
              FilledButton.tonal(
                style: const ButtonStyle(visualDensity: VisualDensity.compact),
                onPressed:() {
                  
                },
                child: Text(subTitle!),
              )
        ],
      ),
    );
  }
}