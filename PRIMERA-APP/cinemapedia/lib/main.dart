import 'package:cinemapedia/config/router/app_router.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:cinemapedia/database/database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await database.into(database.favoriteMovies).insert(
  //   FavoriteMoviesCompanion.insert(
  //     movieId: 1,
  //     backdropPath: 'path',
  //     originalTitle: 'title',
  //     posterPath: 'poster',
  //     title: 'title',
  //   )
  // );

  // final deleteQuery = database.delete(database.favoriteMovies);
  // await deleteQuery.go();

  // final moviesQuery = await database.select(database.favoriteMovies).get();
  // print(moviesQuery);

  await dotenv.load(fileName: ".env");
  runApp(
    const ProviderScope(
      child: MainApp(),
    )
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(),
    );
  }
}


