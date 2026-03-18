import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia/presentation/providers/search/search_movies_procider.dart';
import 'package:cinemapedia/presentation/widgets/shared/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SearchView extends ConsumerStatefulWidget {
  static const name = 'search-view';
  const SearchView({super.key});


 @override
  _SearchViewState createState() => _SearchViewState();
}


class _SearchViewState extends ConsumerState<SearchView>{

  bool _hasStartedSearch = false; // Flag para evitar múltiples ejecuciones

  @override
  void initState() {
    super.initState();
  }

 

  @override
  void didChangeDependencies() { // se llama cuando el widget se inserta en el arbol de widgets
    super.didChangeDependencies(); // se llama al metodo de la clase base
    // ✅ Se ejecuta cada vez que el widget se vuelve visible
    if (!_hasStartedSearch){ 
      _hasStartedSearch = true; // marco que ya inicie la busqueda
      WidgetsBinding.instance.addPostFrameCallback((_){ // se ejecuta despues del frame actual
        _startSearch();
      });
    } 
  }

  @override
  void didUpdateWidget(covariant SearchView oldWidget){  // se llama cuando el widget se actualiza
    super.didUpdateWidget(oldWidget); // llama al metodo de la clase base
    _hasStartedSearch = false; // reseteo el flag para permitir nueva busqueda la proxima vez

  }

  Future <void> _startSearch() async {
    final searchMovies = ref.read(searchMoviesProvider); // obtengo las peliculas actuales del provider
    final searchQuery = ref.read(searchQueriesProvider); // obtengo la ultima busqueda realizada

    final Movie? movie = await showSearch<Movie?>(
      context: context,
      query: searchQuery,
      delegate: SearchMovieDelegate(
        initialMovies: searchMovies,
        searchMovies: ref.read(searchMoviesProvider.notifier).searchMoviesQuery,
        isFromSearchView: true, // 🆕 Indica que viene desde SearchView
      ),
    );

    // Reset flag para permitir nueva búsqueda la próxima vez
    _hasStartedSearch = false;

    // ✅ Solo navegamos si el usuario seleccionó una película
    // Si movie es null, significa que cerró el SearchDelegate manualmente
    // En ese caso, simplemente regresa a Home
    if (movie == null) {
      if (!mounted) return; 
      context.pushReplacement('/home'); // pushReplacement: reemplaza la ruta actual en lugar de apilar una nueva  
    }
    // ✅ Ya no navegamos aquí si movie != null porque el delegate ya navegó
  }

  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Scaffold(
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search, size: 100, color: Colors.grey),
              SizedBox(height: 16),
              Text('Abriendo búsqueda...', style: TextStyle(fontSize: 18, color: Colors.grey),)
            ],
          ),
        ),
      ),
    );
  }

}
