// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 2: GENERICS CON RESTRICCIONES — Repositorio genérico
// ═══════════════════════════════════════════════════════════════════════════════
//
// 📚 ¿QUÉ SON LOS BOUNDED GENERICS?
//
//   Son tipos genéricos que usan `extends` para limitar qué tipos pueden
//   usarse. En lugar de aceptar CUALQUIER tipo `T`, exigimos que `T`
//   cumpla con cierta interfaz.
//
// 🧠 ¿POR QUÉ USARLOS?
//
//   - Garantizan que `T` tenga las propiedades necesarias (ej. `id`).
//   - El compilador puede verificar en tiempo de compilación que los
//     tipos usados son correctos.
//   - Evitan errores en runtime por tipos incompatibles.
//
// 📖 EJEMPLO SIMPLE:
//
//   ```dart
//   // Sin restricción — T puede ser CUALQUIER cosa:
//   class Box<T> { T value; }
//
//   // Con restricción — T DEBE ser Comparable:
//   class SortedBox<T extends Comparable<T>> { T value; }
//   ```
//
// 🔑 EN ESTE ARCHIVO:
//
//   Repository<T extends Entity<ID>, ID extends Comparable<ID>>
//   └── T debe ser Entity  ─── que a su vez tiene un ID
//       └── ID debe ser Comparable ─── para poder buscar/ordenar
//
// ═══════════════════════════════════════════════════════════════════════════════

import '01_result.dart';

/// Contrato base para TODA entidad del dominio.
///
/// `abstract interface class` es la forma de Dart 3 de declarar una
/// interfaz pura (sin implementación). Es equivalente a `interface` en Java.
///
/// - `ID extends Comparable<ID>`: El identificador debe ser comparable,
///   lo que permite buscar, ordenar y comparar entidades.
/// - `createdAt`: Toda entidad tiene una marca temporal de creación.
abstract interface class Entity<ID extends Comparable<ID>> {
  /// Identificador único de la entidad.
  ID get id;

  /// Fecha y hora de creación.
  DateTime get createdAt;
}

/// Contrato de repositorio genérico con operaciones CRUD.
///
/// Observa la doble restricción genérica:
/// - `T extends Entity<ID>`: Solo acepta entidades con un ID.
/// - `ID extends Comparable<ID>`: El ID debe ser comparable.
///
/// Esto significa que NO puedes crear un `Repository<String, int>`,
/// porque `String` no implementa `Entity<int>`.
///
/// ```dart
/// // ✅ Correcto — User implementa Entity<String>:
/// class UserRepo implements Repository<User, String> { ... }
///
/// // ❌ Error de compilación — String no es Entity:
/// class BadRepo implements Repository<String, int> { ... }
/// ```
abstract interface class Repository<
  T extends Entity<ID>,
  ID extends Comparable<ID>
> {
  /// Busca una entidad por su ID.
  Future<Result<T>> findById(ID id);

  /// Lista entidades con paginación.
  Future<Result<List<T>>> findAll({int page = 0, int pageSize = 20});

  /// Guarda (crea o actualiza) una entidad.
  Future<Result<T>> save(T entity);

  /// Elimina una entidad por su ID.
  Future<Result<void>> delete(ID id);
}
