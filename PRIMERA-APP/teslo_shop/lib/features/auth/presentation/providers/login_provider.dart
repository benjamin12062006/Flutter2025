import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:formz/formz.dart';
import 'package:teslo_app_renovate/features/auth/presentation/providers/auth_provider.dart';
import 'package:teslo_app_renovate/features/shared/shared.dart';


// ! 3 - StateNotifierProvider - consume afuera

final loginFormProvider = StateNotifierProvider<LoginNotifier, LoginFormState>((ref){

  final loginUserCallback = ref.watch(authProvider.notifier).loginUser; // obtener la funcion loginUser del AuthNotifier

  return LoginNotifier(
    loginUserCallback: loginUserCallback // pasar la función como parámetro
  );
});

class LoginFormState {
  final bool isPosting; // Indica si el formulario se está enviando
  final bool isFormPosted; // Indica si el formulario ya fue enviado
  final bool isValid; // Indica si el formulario es válido
  final Email email;
  final Password password;

  LoginFormState({
    this.isPosting = false,
    this.isFormPosted = false,
    this.isValid = false,
    Email? email,
    Password? password
  }) :  // Valores por defecto
        email = email ?? const Email.pure(), // pure: valor por defecto
        password = password ?? const Password.pure();
  
  LoginFormState copyWith({
    bool? isPosting,
    bool? isFormPosted,
    bool? isValid,
    Email? email,
    Password? password
  }) => LoginFormState(
    isPosting:  isPosting ?? this.isPosting,
    isFormPosted: isFormPosted ?? this.isFormPosted,
    isValid: isValid ?? this.isValid,
    email: email ?? this.email,
    password: password ?? this.password
  );

  @override
  String toString() {
    return '''
      LoginFormState:
        isPosting: $isPosting
        isFormPosted: $isFormPosted
        isValid: $isValid
        email: $email
        password: $password
    ''';
  }

}


// ! 2 - Implemnetacion de un notifer

class LoginNotifier extends StateNotifier<LoginFormState> {

  final Function(String, String) loginUserCallback; // Callback para la función de login


  LoginNotifier({required this.loginUserCallback}): super(LoginFormState()); // Estado inicial

  onEmailChanged(String value){
    final newEmail =  Email.dirty(value); // dirty: valor modificado
    state = state.copyWith(
      email: newEmail,
      isValid: Formz.validate([newEmail, state.password])
    );
    
  }
  onPasswordChanged(String value){ 
    final newPassword = Password.dirty(value); // dirty: valor modificado
    state = state.copyWith(
      password: newPassword,
      isValid: Formz.validate([newPassword, state.email]) // le paso el email y el password para validar

    );
  }

  onFormsSubmit() async{ 
    _touchEverytField();
    if (!state.isValid) return;
    state = state.copyWith(
      isPosting: true
    );
    await loginUserCallback(state.email.value, state.password.value); // Llama a la función de login pasada como parámetro
    state = state.copyWith(
      isPosting: false
    );
  }

  _touchEverytField(){
    final email = Email.dirty(state.email.value);
    final password = Password.dirty(state.password.value);

    state = state.copyWith(
      isFormPosted: true, // Indica que el formulario ya fue enviado
      email: email,
      password: password,
      isValid: Formz.validate([email, password])
    );
  }


  
}

