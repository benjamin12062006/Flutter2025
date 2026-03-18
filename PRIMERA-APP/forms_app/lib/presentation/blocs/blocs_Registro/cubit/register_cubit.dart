import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:forms_app/infrastructure/infrastructure.dart';
import 'package:formz/formz.dart';
part 'register_state.dart';


class RegisterCubit extends Cubit<RegisterFormState> {
  RegisterCubit() : super(const RegisterInitial());

  void onSubmit(){
    emit(
      state.copyWith(
        // validar 
        formStatus: FormState.posting,
        username: UserName.dirty(state.username.value),
        password: Password.dirty(state.password.value),
        email: Email.dirty(state.email.value),

        isValid: Formz.validate([
          state.username,
          state.email,
          state.password
        ])

      )
    );
  }

  void usernameChanged(String value){
    final username = UserName.dirty(value); // Creamos una instancia de UserName con el valor ingresado
    emit(state.copyWith( // Emitimos un nuevo estado con el username actualizado
      username: username,
      isValid: Formz.validate([username, state.email, state.password]), // Validamos el formulario con el nuevo username
    ));
  }
  void emailChanged(String value){
    final email = Email.dirty(value);
    emit(state.copyWith(
      email: email,
      isValid: Formz.validate([state.username, email, state.password]), // Validamos el formulario con el nuevo email
    ));
  }
  void passwordChanged(String value){
    final password = Password.dirty(value);
    emit(state.copyWith(
      password: password,
      isValid: Formz.validate([password, state.email, state.username]) // Validamos el formulario con el nuevo password
    ));
  }

}
