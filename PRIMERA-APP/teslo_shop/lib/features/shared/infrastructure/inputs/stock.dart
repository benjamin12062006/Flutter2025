// Archivo generado para la funcionalidad de email en infraestructura compartida.import 'package:formz/formz.dart';

// Define input validation errors
import 'package:formz/formz.dart';

enum StockPriceError { empty , value, format }

// Extend FormzInput and provide the input type and error type.
class Stock extends FormzInput<int, StockPriceError> {


  // Call super.pure to represent an unmodified form input.
  const Stock.pure() : super.pure(0);

  // Call super.dirty to represent a modified form input.
  const Stock.dirty( int value ) : super.dirty(value);



  String? get errorMessage {
    if ( isValid || isPure ) return null;

    if ( displayError == StockPriceError.empty ) return 'El campo es requerido';
    if ( displayError == StockPriceError.value ) return 'El valor debe ser mayor a 0';
    if ( displayError == StockPriceError.format ) return 'No tiene formato de stock válido';


    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  StockPriceError? validator(int value) {

    if ( value.toString().isEmpty || value.toString().trim().isEmpty) return StockPriceError.empty;
    if (value < 0) return StockPriceError.value;
    final isIntegfer = int.tryParse(value.toString()) ?? -1;
    if (isIntegfer == -1) return StockPriceError.value;

    if (isIntegfer is! int) return StockPriceError.format;

    return null;
  }
}