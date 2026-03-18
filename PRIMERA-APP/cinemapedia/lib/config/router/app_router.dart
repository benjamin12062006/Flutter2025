import 'package:cinemapedia/presentation/screens/screens.dart';
import 'package:cinemapedia/presentation/views/views.dart';
import 'package:cinemapedia/presentation/widgets/shared/scaffold_with_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      //  ← Aquí usamos StatefulShellRoute
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavigation(
          navigationShell: navigationShell,
        ); // ← Nuevo Scaffold con BottomNavigationBar funcional
      },
      branches: [
        // ← Aquí definimos las ramas (branches)
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              name: HomesScreen.name,
              builder: (context, state) => const HoemView(),
              // routes: [ // Rutas hijas de Home
              //   GoRoute(
              //     path: '/movie/:id',
              //     name: MovieScreen.name,
              //     builder: (context, state) {
              //       final movieId = state.pathParameters['id'] ?? 'no-id'; // Obtener el ID de la película desde los parámetros de la ruta
              //       return MovieScreen(movieId: movieId);
              //     },
              //   ),
              // ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/search',
              name: SearchView.name,
              builder: (context, state) => const SearchView(), // ✅ Tu nueva SearchView
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/favorites',
              name: FavoritesView.name,
              builder: (context, state) => const FavoritesView(),
            )
          ]
        )
      ],
    ),
    GoRoute(
      path: '/movie/:id',
      name: MovieScreen.name,
      builder: (context, state) {
        final movieId = state.pathParameters['id'] ?? 'no-id';
        return MovieScreen(movieId: movieId);
      },
    ),
  ],
);
