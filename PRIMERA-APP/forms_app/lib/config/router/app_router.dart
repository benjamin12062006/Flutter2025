import 'package:flutter/material.dart';
import 'package:forms_app/presentation/screens/bloc_country_screen.dart';
import 'package:forms_app/presentation/screens/cubit_country_screen.dart';
import 'package:forms_app/presentation/screens/home_screen.dart';
import 'package:forms_app/presentation/screens/register_screen.dart';

import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder:(context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/cubits',
      builder:(context, state) => const CubitCounterScreen(),
    ),
    GoRoute(
      path: '/blocks',
      builder:(context, state) => const BlockCounterScreen(),
    ),
    GoRoute(
      path: '/register',
      builder:(context, state) => const RegisterScreen(),
    )
  ],
);