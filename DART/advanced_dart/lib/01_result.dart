// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 1: SEALED CLASSES — Modelado de dominio exhaustivo
// ═══════════════════════════════════════════════════════════════════════════════

// 📚 ¿QUÉ SON LAS SEALED CLASSES?

//   Una clase `sealed` es una clase abstracta cuyas subclases SOLO pueden
//   definirse en el mismo archivo. Esto le da al compilador una lista cerrada
//   de todos los tipos posibles, habilitando el "pattern matching exhaustivo".

// 🧠 ¿POR QUÉ USARLAS?

//   - Si agregas un nuevo subtipo (ej. `Cancelled`), el compilador te
//     obligará a manejar ese caso en TODOS los `switch` del proyecto.
//   - Eliminas la necesidad de un `default:` peligroso que esconde errores.
//   - Sirven como "union types" o "algebraic data types" de otros lenguajes
//     (como Rust `enum`, Kotlin `sealed class`, Swift `enum` con datos).

// 🔑 REGLAS:
//   - Las subclases deben estar en el MISMO archivo que la clase sealed.
//   - Usa `final class` para impedir que otras clases las extiendan.
//   - Siempre agrega `const` si las instancias son inmutables.

// ═══════════════════════════════════════════════════════════════════════════════

/// Representa el resultado de cualquier operación que puede fallar.
///
/// Es el equivalente a `Either<Error, T>` de programación funcional,
/// pero con un tercer estado `Loading` para operaciones asíncronas.
///
/// ```dart
/// // Ejemplo de uso:
/// final resultado = await repositorio.findById('123');
/// final texto = switch (resultado) {
///   Success(:final value) => 'Encontrado: $value',
///   Failure(:final error) => 'Error: ${error.message}',
///   Loading()             => 'Cargando...',
/// };
/// ```
sealed class Result<T> {
  const Result();
}

/// Operación exitosa que contiene el valor resultante.
final class Success<T> extends Result<T> {
  final T value;
  const Success(this.value);
}

/// Operación fallida que contiene un error tipado del dominio.
final class Failure<T> extends Result<T> {
  final AppError error;
  const Failure(this.error);
}

/// Estado intermedio: la operación aún está en progreso.
final class Loading<T> extends Result<T> {
  const Loading();
}

// ─────────────────────────────────────────────────────────────────────────────
// ERRORES TIPADOS DEL DOMINIO
// ─────────────────────────────────────────────────────────────────────────────
//
// También son `sealed` para garantizar exhaustividad al manejarlos.
// Cada error tiene datos específicos de su contexto (statusCode, fieldErrors).
//
// Ventaja sobre usar solo `Exception`:
//   - Puedes hacer `switch` sobre el tipo de error.
//   - Cada error carga información relevante a su contexto.
//   - No necesitas try/catch con múltiples `on` clauses.
// ─────────────────────────────────────────────────────────────────────────────

/// Clase base de todos los errores del dominio.
sealed class AppError {
  final String message;
  final StackTrace? stackTrace;
  const AppError(this.message, {this.stackTrace});
}

/// Error de comunicación con servicios externos (API, BD remota).
final class NetworkError extends AppError {
  /// Código HTTP del error (ej. 404, 500).
  final int? statusCode;
  const NetworkError(super.message, {this.statusCode, super.stackTrace});
}

/// Error de validación de datos de entrada.
final class ValidationError extends AppError {
  /// Mapa de campo → mensaje de error para formularios.
  final Map<String, String> fieldErrors;
  const ValidationError(super.message, {this.fieldErrors = const {}});
}

/// Error al leer/escribir en caché local.
final class CacheError extends AppError {
  const CacheError(super.message, {super.stackTrace});
}
