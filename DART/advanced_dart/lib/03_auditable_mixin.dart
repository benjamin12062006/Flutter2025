// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 3: MIXIN CON RESTRICCIÓN `on` — Auditoría automática
// ═══════════════════════════════════════════════════════════════════════════════
//
// 📚 ¿QUÉ ES UN MIXIN?
//
//   Un mixin es un bloque de código reutilizable que puedes "mezclar"
//   en una clase usando `with`. A diferencia de herencia (extends),
//   puedes usar MÚLTIPLES mixins en una sola clase.
//
// 📚 ¿QUÉ ES LA CLÁUSULA `on`?
//
//   La cláusula `on` RESTRINGE dónde puede usarse el mixin.
//   Un `mixin Foo on Bar` solo puede aplicarse a clases que ya
//   extiendan o implementen `Bar`.
//
// 🧠 ¿POR QUÉ USAR `on`?
//
//   - Garantiza que el mixin tenga acceso a métodos de la clase base.
//   - En este ejemplo, `AuditableRepository` puede llamar a `findById()`
//     porque SABE que la clase que lo usa es un `Repository`.
//   - Sin `on`, tendríamos que duplicar la lógica o usar casting inseguro.
//
// 🔑 PATRÓN "DECORATOR":
//
//   Este mixin implementa el patrón Decorator: envuelve las operaciones
//   del repositorio con logging, sin modificar la implementación original.
//
//   ```dart
//   class MiRepo extends _Base with AuditableRepository<User, String> { ... }
//   // Ahora MiRepo tiene `findByIdAudited()` que loguea automáticamente.
//   ```
//
// ═══════════════════════════════════════════════════════════════════════════════

import '01_result.dart';
import '02_repository.dart';

/// Mixin que añade auditoría (logging) automática a un [Repository].
///
/// La cláusula `on Repository<T, ID>` significa:
/// "Solo puedo ser usado por clases que YA sean un Repository".
///
/// Esto permite llamar a `findById()` directamente, porque el compilador
/// sabe que `this` es un `Repository`.
mixin AuditableRepository<T extends Entity<ID>, ID extends Comparable<ID>>
    on Repository<T, ID> {
  /// Hook de logging. Las clases consumidoras pueden sobreescribirlo
  /// para enviar logs a un servicio externo, archivo, etc.
  void log(String operation, String details) {
    print('[AUDIT ${DateTime.now().toIso8601String()}] $operation: $details');
  }

  /// Versión auditada de [findById].
  ///
  /// Demuestra el uso de pattern matching con `switch` sobre el resultado.
  /// Cada caso (`Success`, `Failure`, `Loading`) se maneja de forma
  /// exhaustiva gracias a la sealed class `Result`.
  Future<Result<T>> findByIdAudited(ID id) async {
    log('FIND_BY_ID', 'Buscando entidad con id=$id');

    // Llama al método original del Repository (accesible por la cláusula `on`)
    final result = await findById(id);

    // Pattern matching exhaustivo — si agregas un nuevo subtipo de Result,
    // el compilador te avisará que falta un caso aquí.
    switch (result) {
      case Success(:final value):
        log('FIND_BY_ID', 'Encontrada: ${value.id}');
      case Failure(:final error):
        log('FIND_BY_ID', 'Error: ${error.message}');
      case Loading():
        log('FIND_BY_ID', 'Cargando...');
    }

    return result;
  }
}
