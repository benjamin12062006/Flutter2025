import 'package:formz/formz.dart';

// Define errores de validación de entrada para el email
enum EmailInputError { empty, format }

// Extiende FormzInput y proporciona el tipo de entrada y el tipo de error.
class Email extends FormzInput<String, EmailInputError> {
  // Llama a super.pure para representar una entrada de formulario no modificada.
  const Email.pure() : super.pure('');

  // Llama a super.dirty para representar una entrada de formulario modificada.
  const Email.dirty(String value) : super.dirty(value);

  static final RegExp _emailRegExp = RegExp(
    r'^[^@]+@[^@]+\.[^@]+',
  );

  // Sobrescribe el validador para manejar la validación de un valor de entrada dado.
  @override
  EmailInputError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return EmailInputError.empty;
    if (!_emailRegExp.hasMatch(value)) return EmailInputError.format;
    return null;
  }

  String? get errorMessage {
    if(isValid || isPure ) return null;
    if (displayError == EmailInputError.empty) return 'El campo es requerido';
    if (displayError == EmailInputError.format) return 'Ingrese un correo electrónico válido';
    return null;
  }
}