// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 5: EXTENSION METHODS — Añadir funcionalidad a tipos existentes
// ═══════════════════════════════════════════════════════════════════════════════
//
// 📚 ¿QUÉ SON LOS EXTENSION METHODS?
//
//   Permiten agregar métodos a clases existentes sin modificarlas ni
//   heredar de ellas. Son especialmente útiles para:
//   - Tipos que no controlas (librerías, SDK).
//   - Azúcar sintáctico que mejora la legibilidad.
//   - Funcionalidad que no pertenece al modelo pero sí a cómo lo usas.
//
// 🧠 DIFERENCIA CON FUNCIONES SUELTAS:
//
//   ```dart
//   // Sin extension — verboso:
//   final mapped = mapResult(result, (v) => v.toUpperCase());
//
//   // Con extension — fluido y encadenable:
//   final mapped = result.map((v) => v.toUpperCase());
//   ```
//
// 🔑 SINTAXIS:
//   ```dart
//   extension NombreDescriptivo<T> on TipoObjetivo<T> {
//     TipoRetorno nuevoMetodo() { ... }
//   }
//   ```
//
// ═══════════════════════════════════════════════════════════════════════════════

import '01_result.dart';

/// Extensiones sobre [Result<T>] para operaciones funcionales.
///
/// Estas extensiones transforman `Result` en un tipo "monádico",
/// similar a `Optional` de Java o `Result` de Rust, permitiendo
/// encadenar operaciones sin desenvolver manualmente.
extension ResultExtensions<T> on Result<T> {
  /// Transforma el valor interno de un [Success] sin desenvolverlo.
  ///
  /// Si `this` es [Failure] o [Loading], el error/estado se propaga sin cambios.
  ///
  /// ```dart
  /// Success(5).map((n) => n * 2)     // → Success(10)
  /// Failure(err).map((n) => n * 2)   // → Failure(err) — no se ejecuta
  /// ```
  Result<R> map<R>(R Function(T) transform) => switch (this) {
    Success(:final value) => Success(transform(value)),
    Failure(:final error) => Failure(error),
    Loading() => Loading(),
  };

  /// Encadena operaciones que también pueden fallar.
  ///
  /// Similar a `map`, pero la función de transformación devuelve
  /// otro `Result`, evitando resultados anidados como `Result<Result<T>>`.
  ///
  /// ```dart
  /// final resultado = await Success(userId)
  ///     .flatMap((id) => repository.findById(id));
  /// ```
  Future<Result<R>> flatMap<R>(Future<Result<R>> Function(T) transform) async {
    return switch (this) {
      Success(:final value) => await transform(value),
      Failure(:final error) => Failure(error),
      Loading() => Loading(),
    };
  }

  /// Extrae el valor o lanza una excepción.
  ///
  /// ⚠️ Usar con precaución — solo cuando SABES que es un Success.
  T getOrThrow() => switch (this) {
    Success(:final value) => value,
    Failure(:final error) => throw Exception(error.message),
    Loading() => throw StateError('Resultado aún en carga'),
  };

  /// Extrae el valor o devuelve un valor por defecto seguro.
  ///
  /// ```dart
  /// Failure(err).getOrElse('default')  // → 'default'
  /// Success('hola').getOrElse('default')  // → 'hola'
  /// ```
  T getOrElse(T defaultValue) => switch (this) {
    Success(:final value) => value,
    _ => defaultValue,
  };

  /// Verdadero solo si este resultado es un [Success].
  bool get isSuccess => this is Success<T>;
}

// ─────────────────────────────────────────────────────────────────────────────
// EXTENSION SOBRE Iterable — Utilidades de colección
// ─────────────────────────────────────────────────────────────────────────────

/// Extensiones sobre [Iterable<T>] con utilidades comunes.
extension IterableExtensions<T> on Iterable<T> {
  /// Agrupa los elementos por una clave derivada.
  ///
  /// Similar a `groupBy` de Lodash (JavaScript) o `Collectors.groupingBy` (Java).
  ///
  /// ```dart
  /// final usuarios = [User('Ana', admin), User('Bob', viewer), User('Clara', admin)];
  /// final porRol = usuarios.groupBy((u) => u.role);
  /// // {admin: [Ana, Clara], viewer: [Bob]}
  /// ```
  ///
  /// Implementación:
  /// - `fold` acumula un mapa vacío.
  /// - `??=` crea la lista la primera vez que aparece una clave.
  Map<K, List<T>> groupBy<K>(K Function(T) keyExtractor) {
    return fold<Map<K, List<T>>>({}, (map, element) {
      final key = keyExtractor(element);
      (map[key] ??= []).add(element);
      return map;
    });
  }
}
