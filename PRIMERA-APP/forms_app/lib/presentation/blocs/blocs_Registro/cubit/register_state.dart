part of 'register_cubit.dart';

enum FormState { valid, invalid, validate, posting }


sealed class RegisterFormState extends Equatable {
  final FormState formStatus;
  final bool isValid;
  final UserName username;
  final Email email;
  final Password password;

  const RegisterFormState({ // Constructor con valores por defecto
    this.formStatus= FormState.invalid,
    this.isValid= false,
    this.username= const UserName.pure(),
    this.email= const Email.pure(),
    this.password= const Password.pure(),
  });
  
  RegisterFormState copyWith({ // copyWith: crea una copia del estado actual con los valores modificados que se le pasen como argumentos
    bool? isValid,
    FormState? formStatus,
    UserName? username,
    Email? email,
    Password? password,
  });

  @override
  List<Object> get props => [formStatus, username, email, password]; // get: lista de propiedades que definen la igualdad del estado es decir si dos estados son iguales o no

}

class RegisterInitial extends RegisterFormState { // Estado inicial del formulario
  const RegisterInitial({  // Constructor con valores por defecto
    super.formStatus,
    super.username, 
    super.email,
    super.password,
    super.isValid,
  });

  @override
  RegisterInitial copyWith({ // copyWith: crea una copia del estado actual con los valores modificados que se le pasen como argumentos
    FormState? formStatus,
    UserName? username,
    Email? email,
    Password? password,
    bool? isValid,
  }) => RegisterInitial(
    formStatus: formStatus ?? this.formStatus,
    username: username ?? this.username,
    email: email ?? this.email,
    password: password ?? this.password,
    isValid: isValid ?? this.isValid,
  );
}