// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 7: TYPEDEF + FUNCIONES DE PRIMER ORDEN — Pipeline de transformación
// ═══════════════════════════════════════════════════════════════════════════════
//
// 📚 ¿QUÉ ES UN TYPEDEF?
//
//   Un `typedef` define un alias para un tipo de función, haciéndolo
//   más legible y reutilizable:
//
//   ```dart
//   // Sin typedef — difícil de leer:
//   void procesar(String? Function(String) validador) { ... }
//
//   // Con typedef — claro y descriptivo:
//   typedef Validator<T> = String? Function(T value);
//   void procesar(Validator<String> validador) { ... }
//   ```
//
// 📚 ¿QUÉ SON LAS FUNCIONES DE PRIMER ORDEN?
//
//   En Dart, las funciones son "ciudadanos de primera clase":
//   - Se pueden asignar a variables.
//   - Se pueden pasar como argumentos.
//   - Se pueden retornar desde otras funciones.
//   - Se pueden almacenar en colecciones.
//
//   Esto habilita la PROGRAMACIÓN FUNCIONAL dentro de Dart.
//
// 📚 ¿QUÉ ES UN PIPELINE?
//
//   Es un patrón donde los datos fluyen a través de una secuencia de
//   transformaciones. Cada paso recibe la salida del anterior.
//
//   ```
//   "  Hola  Mundo  " → trim → toLowerCase → replaceSpaces → "hola-mundo"
//   ```
//
// ═══════════════════════════════════════════════════════════════════════════════

/// Tipo de función que transforma datos de un tipo a otro.
///
/// ```dart
/// Transformer<String, int> strlen = (s) => s.length;
/// print(strlen('hola')); // 4
/// ```
typedef Transformer<In, Out> = Out Function(In input);

/// Tipo de función que valida un valor y retorna un mensaje de error
/// o `null` si la validación pasa.
///
/// ```dart
/// Validator<String> noVacio = (s) => s.isEmpty ? 'Requerido' : null;
/// print(noVacio(''));     // 'Requerido'
/// print(noVacio('hola')); // null (ok)
/// ```
typedef Validator<T> = String? Function(T value);

/// Compone una lista de validadores en uno solo.
///
/// Ejecuta cada validador en orden y retorna el PRIMER error encontrado.
/// Si todos pasan, retorna `null`.
///
/// ```dart
/// final validarNombre = composeValidators([
///   (s) => s.isEmpty ? 'Requerido' : null,
///   (s) => s.length < 2 ? 'Muy corto' : null,
///   (s) => s.length > 50 ? 'Muy largo' : null,
/// ]);
///
/// print(validarNombre(''));   // 'Requerido' (primer error)
/// print(validarNombre('A'));  // 'Muy corto'
/// print(validarNombre('Ana')); // null (todo ok)
/// ```
Validator<T> composeValidators<T>(List<Validator<T>> validators) {
  return (T value) {
    for (final validate in validators) {
      final error = validate(value);
      if (error != null) return error; // Retorna al primer error
    }
    return null; // Todos pasaron
  };
}

/// Pipeline de transformación funcional e inmutable.
///
/// Cada llamada a [addStep] retorna un NUEVO Pipeline sin modificar
/// el original (inmutabilidad). Los pasos se ejecutan en orden con [execute].
///
/// ```dart
/// final pipeline = Pipeline<String>.empty()
///     .addStep((s) => s.trim())
///     .addStep((s) => s.toLowerCase())
///     .addStep((s) => s.replaceAll(RegExp(r'\s+'), '-'));
///
/// print(pipeline.execute('  Hola   Mundo  '));
/// // Resultado: 'hola-mundo'
/// ```
///
/// Propiedades del patrón Pipeline:
/// - ✅ Inmutable: addStep devuelve una NUEVA instancia.
/// - ✅ Componible: puedes crear pipelines a partir de otros.
/// - ✅ Reutilizable: el mismo pipeline sirve para múltiples inputs.
/// - ✅ Testeable: cada paso es una función aislada.
class Pipeline<T> {
  final List<Transformer<T, T>> _steps;

  /// Constructor privado — solo se usa internamente.
  const Pipeline._(this._steps);

  /// Crea un pipeline vacío sin pasos.
  const Pipeline.empty() : _steps = const [];

  /// Añade un paso al pipeline.
  ///
  /// Retorna un NUEVO Pipeline con el paso adicional.
  /// El pipeline original no se modifica (inmutabilidad).
  Pipeline<T> addStep(Transformer<T, T> step) => Pipeline._([..._steps, step]);

  /// Ejecuta todos los pasos secuencialmente sobre el valor de entrada.
  ///
  /// Usa [fold] que es el equivalente a `reduce` de JavaScript:
  /// toma un valor inicial y aplica cada función acumulativamente.
  T execute(T input) => _steps.fold(input, (value, step) => step(value));
}
