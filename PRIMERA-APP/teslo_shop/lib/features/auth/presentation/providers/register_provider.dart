import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:formz/formz.dart';
import 'package:teslo_app_renovate/features/shared/infrastructure/inputs/name.dart';
import 'package:teslo_app_renovate/features/shared/shared.dart';


// ! 3 - StateNotifierProvider - consume afuera

final RegisterFormProvider = StateNotifierProvider<RegisterNotifier, RegisterFormState>((ref){
  return RegisterNotifier();
});

class RegisterFormState {
  final bool isPosting; // Indica si el formulario se está enviando
  final bool isFormPosted; // Indica si el formulario ya fue enviado
  final bool isValid; // Indica si el formulario es válido
  final Email email;
  final Password password;
  final Name name;
  final RepeatPassword confirmPassword;

  RegisterFormState({
    this.isPosting = false,
    this.isFormPosted = false,
    this.isValid = false,
    Email? email,
    Name? name,
    Password? password,
    RepeatPassword? confirmPassword
  }) :  // Valores por defecto
        email = email ?? const Email.pure(), // pure: valor por defecto
        name = name ?? const Name.pure(),
        password = password ?? const Password.pure(),
        confirmPassword = confirmPassword ?? const RepeatPassword.pure( passwordToMatch: '');
  
  RegisterFormState copyWith({
    bool? isPosting,
    bool? isFormPosted,
    bool? isValid,
    Email? email,
    Name? name, 
    Password? password,
    RepeatPassword? confirmPassword
  }) => RegisterFormState(
    isPosting:  isPosting ?? this.isPosting,
    isFormPosted: isFormPosted ?? this.isFormPosted,
    isValid: isValid ?? this.isValid,
    email: email ?? this.email,
    password: password ?? this.password,
    name: name ?? this.name,
    confirmPassword: confirmPassword ?? this.confirmPassword,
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
        confirmPassword: $confirmPassword
        name: $name
    ''';
  }

}



// ! 2 - Implemnetacion de un notifer

class RegisterNotifier extends StateNotifier<RegisterFormState> {
  RegisterNotifier(): super(RegisterFormState()); // Estado inicial

  onEmailChanged(String value){
    final newEmail =  Email.dirty(value); // dirty: valor modificado
    state = state.copyWith(
      email: newEmail,
      isValid: Formz.validate([newEmail, state.password, state.name, state.confirmPassword]) // le paso el email y el password para validar
    );
    
  }
  onPasswordChanged(String value){ 
    final newPassword = Password.dirty(value); // dirty: valor modificado
    state = state.copyWith(
      password: newPassword,
      isValid: Formz.validate([newPassword, state.email, state.name, state.confirmPassword]) // le paso el email y el password para validar

    );
  }
  onNameChanged(String value){
    final newName = Name.dirty(value); // dirty: valor modificado
    state = state.copyWith(
      name: newName,
      isValid: Formz.validate([newName, state.email, state.password, state.confirmPassword]) // le paso el email y el password para validar
    );
  }
  onConfirmPasswordChanged(String value){
    final newConfirmPassword = RepeatPassword.dirty(value, passwordToMatch: state.password.value);
    state = state.copyWith(
      confirmPassword: newConfirmPassword,
      isValid: Formz.validate([newConfirmPassword, state.email, state.password, state.name])
    );
  }

  onFormsSubmit(){
    _touchEverytField();
    if (!state.isValid) return;
    print(state);
  }

  _touchEverytField(){
    final email = Email.dirty(state.email.value);
    final password = Password.dirty(state.password.value);
    final confirmPassword = RepeatPassword.dirty(state.confirmPassword.value, 
    passwordToMatch: password.value);
    
    state = state.copyWith(
      isFormPosted: true, // Indica que el formulario ya fue enviado
      email: email,
      password: password,
      name: state.name,
      confirmPassword: state.confirmPassword,
      isValid: Formz.validate([email, password, state.name, state.confirmPassword])
    );
  }


  
}

