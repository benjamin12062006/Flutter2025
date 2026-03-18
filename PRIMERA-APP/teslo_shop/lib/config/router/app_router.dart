import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:teslo_app_renovate/config/router/app_router_notifer.dart';
import 'package:teslo_app_renovate/features/auth/presentation/providers/auth_provider.dart';
import 'package:teslo_app_renovate/features/auth/presentation/screens/check_auth_status_screen.dart';
import 'package:teslo_app_renovate/features/auth/presentation/screens/login_screen.dart';
import 'package:teslo_app_renovate/features/auth/presentation/screens/register_screen.dart';
import 'package:teslo_app_renovate/features/products/presentation/screens/produc_screen.dart';
import 'package:teslo_app_renovate/features/products/presentation/screens/products_screen.dart';


final goRouterProvider = Provider((ref){

  final goRouterNotifier = ref.read(goRouterNotifierProvider); // obtener el GoRouterNotifier
  

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: goRouterNotifier, // escuchar los cambios en el GoRouterNotifier pueden ser notificaciones de cambio de estado
    routes: [
      ///* Check Auth Status
      GoRoute(
        path: '/splash',
        builder: (context, state) => const CheckAuthStatusScreen(),
      ),

      ///* Auth Routes
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),

      ///* Product Routes
      GoRoute(
        path: '/',
        builder: (context, state) => const ProductsScreen(),
      ),
      GoRoute(
        path: '/product/:id',
        builder: (context, state) => ProductScreen(
          productId: state.pathParameters['id'] ?? 'no-id',
        )
      ),
    ],
    ///! TODO: Bloquear si no se está autenticado de alguna manera
    redirect: (context, state) {
      final isGoingTo = state.matchedLocation; // a donde se quiere ir
      final  authStatus = goRouterNotifier.authStatus;

      if ( isGoingTo == '/splash' && authStatus == AuthStatus.checking  ) return null; // si ya está en splash y está verificando el estado de autenticación, no hacer nada

      if ( authStatus == AuthStatus.notAuthenticated) {
        if ( isGoingTo == '/login' || isGoingTo == '/register') return null; // si ya está en login o register, no hacer nada
        return '/login'; // si no está autenticado, redirigir a login
      }

      if( authStatus == AuthStatus.authenticated){
        if (isGoingTo == '/login' || isGoingTo == '/register' || isGoingTo == '/splash') return '/'; // si ya está autenticado, redirigir a home
      }

      return null;
    },
  );
});
