// Archivo generado para contraseñas en infraestructura compartida.import 'package:formz/formz.dart';

// Define input validation errors
import 'package:formz/formz.dart';

enum RepeatPasswordError { empty, length, format, mismatch }

// Extend FormzInput and provide the input type and error type.
class RepeatPassword extends FormzInput<String, RepeatPasswordError> {
  //para validar que las contraseñas coincidan
  final String passwordToMatch;



  // Call super.pure to represent an unmodified form input.
  const RepeatPassword.pure({ required this.passwordToMatch }) : super.pure('');

  // Call super.dirty to represent a modified form input.
  const RepeatPassword.dirty( super.value, {required this.passwordToMatch}) : super.dirty();


  String? get errorMessage {
    if ( isValid || isPure ) return null;
    final displayError = error;
    if ( displayError == RepeatPasswordError.mismatch) return 'Las contraseñas no coinciden';

    return null;
  }


  // Override validator to handle validating a given input value.
  @override
  RepeatPasswordError? validator(String value) {

    if ( value != passwordToMatch ) return RepeatPasswordError.mismatch;

    return null;
  }
}