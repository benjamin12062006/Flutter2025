import 'package:formz/formz.dart';

// Define errores de validación de entrada
enum NameInputError { vacio, length }

// Extiende FormzInput y proporciona el tipo de entrada y el tipo de error.
class UserName extends FormzInput<String, NameInputError> {
  // Llama a super.pure para representar una entrada de formulario no modificada.
  const UserName.pure() : super.pure(''); // Nombre de usuario puro

  // Llama a super.dirty para representar una entrada de formulario modificada.
  const UserName.dirty(String value) : super.dirty(value);
  String? get errorMessage {
    if(isValid || isPure ) return null;
    if (displayError == NameInputError.vacio) return 'El campo es requerido';
    if (displayError == NameInputError.length) return 'Minimo 6 caracteres';
    return null;
  }

  // Sobrescribe el validador para manejar la validación de un valor de entrada dado.
  @override
  NameInputError? validator(String value) {
    if ( value.isEmpty || value.trim().isEmpty )return NameInputError.vacio; 
    if (value.length < 6) return NameInputError.vacio; 
    return null;
  }
}