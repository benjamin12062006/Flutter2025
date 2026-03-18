// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 11: IMPLEMENTACIÓN CONCRETA — Repositorio en memoria
// ═══════════════════════════════════════════════════════════════════════════════
//
// 📚 Aquí conectamos varios conceptos anteriores:
//   - Implements → cumplir un contrato de interfaz (módulo 02).
//   - Mixin with → agregar funcionalidad (módulo 03).
//   - Sealed class → manejar resultados tipados (módulo 01).
//
// 🧠 TRUCO TÉCNICO:
//   El mixin `AuditableRepository` tiene `on Repository`.
//   Para satisfacer esa cláusula, necesitamos una clase abstracta
//   intermedia `_UserRepositoryBase` que implemente Repository.
//
// ═══════════════════════════════════════════════════════════════════════════════

import 'dart:math';
import '01_result.dart';
import '02_repository.dart';
import '03_auditable_mixin.dart';
import '04_user.dart';

/// Clase base abstracta necesaria para que el mixin `on Repository`
/// pueda aplicarse.
abstract class _UserRepositoryBase implements Repository<User, String> {}

/// Implementación concreta del repositorio usando un Map en memoria.
class InMemoryUserRepository extends _UserRepositoryBase
    with AuditableRepository<User, String> {
  final _users = <String, User>{};

  @override
  Future<Result<User>> findById(String id) async {
    final user = _users[id];
    return user != null
        ? Success(user)
        : Failure(NetworkError('Usuario no encontrado: $id'));
  }

  @override
  Future<Result<List<User>>> findAll({int page = 0, int pageSize = 20}) async {
    final allUsers = _users.values.toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));

    final start = page * pageSize;
    if (start >= allUsers.length) return const Success([]);

    final end = min(start + pageSize, allUsers.length);
    return Success(allUsers.sublist(start, end));
  }

  @override
  Future<Result<User>> save(User entity) async {
    _users[entity.id] = entity;
    return Success(entity);
  }

  @override
  Future<Result<void>> delete(String id) async {
    _users.remove(id);
    return const Success(null);
  }
}
