import 'package:formz/formz.dart';

// Define errores de validación de entrada para la contraseña
enum PasswordInputError { empty, tooShort }

// Extiende FormzInput y proporciona el tipo de entrada y el tipo de error.
class Password extends FormzInput<String, PasswordInputError> {
  // Llama a super.pure para representar una entrada de formulario no modificada.
  const Password.pure() : super.pure('');

  // Llama a super.dirty para representar una entrada de formulario modificada.
  const Password.dirty(String value) : super.dirty(value);

  // Sobrescribe el validador para manejar la validación de un valor de entrada dado.
  @override
  PasswordInputError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return PasswordInputError.empty;
    if (value.length < 6) return PasswordInputError.tooShort;
    return null;
  }

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == PasswordInputError.empty)
      return 'La contraseña es obligatoria';
    if (displayError == PasswordInputError.tooShort)
      return 'La contraseña debe tener al menos 6 caracteres';
    return null;
  }
}