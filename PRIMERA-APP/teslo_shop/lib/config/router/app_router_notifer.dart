


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teslo_app_renovate/features/auth/presentation/providers/auth_provider.dart';



final goRouterNotifierProvider = Provider((ref){
  final authNotifier = ref.read(authProvider.notifier); // obtener el AuthNotifier
  return GoRouterNotifier(authNotifier); // crear el GoRouterNotifier
});

class GoRouterNotifier extends ChangeNotifier {
  final AuthNotifier _authNotifier;

  AuthStatus _authStatus = AuthStatus.checking; // Estado inicial

  GoRouterNotifier(this._authNotifier){
    _authNotifier.addListener((state){
      authStatus = state.status; // actualiza el estado de autenticación
    });
  }


  AuthStatus get authStatus => _authStatus; // hace que: el estado de autenticación sea accesible

  set authStatus(AuthStatus status){ // hace que: el estado de autenticación sea modificable
    _authStatus = status;
    notifyListeners(); // notifica a los oyentes (GoRouter) que el estado ha cambiado
  }
}