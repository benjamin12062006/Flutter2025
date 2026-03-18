// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 12: CASO DE USO — Lógica de negocio aislada
// ═══════════════════════════════════════════════════════════════════════════════
//
// 📚 ¿QUÉ ES UN CASO DE USO (USE CASE)?
//
//   En Clean Architecture, un Use Case encapsula UNA sola operación de negocio.
//   Recibe dependencias por constructor (DI) y retorna `Result<T>`.
//
// ═══════════════════════════════════════════════════════════════════════════════

import '01_result.dart';
import '02_repository.dart';
import '04_user.dart';
import '05_extensions.dart';
import '07_pipeline.dart';
import '09_event_bus.dart';

/// Caso de uso: Crear un nuevo usuario.
class CreateUserUseCase {
  final Repository<User, String> _repository;
  final EventBus _eventBus;
  final Validator<String> _nameValidator;

  CreateUserUseCase({
    required Repository<User, String> repository,
    required EventBus eventBus,
    Validator<String>? nameValidator,
  })  : _repository = repository,
        _eventBus = eventBus,
        _nameValidator = nameValidator ?? _defaultNameValidator;

  static String? _defaultNameValidator(String name) {
    if (name.trim().isEmpty) return 'El nombre no puede estar vacío';
    if (name.length < 2) return 'El nombre debe tener al menos 2 caracteres';
    return null;
  }

  Future<Result<User>> execute({
    required String name,
    required String email,
    UserRole role = UserRole.viewer,
  }) async {
    // 1. Validar nombre
    final nameError = _nameValidator(name);
    if (nameError != null) {
      return Failure(
        ValidationError(nameError, fieldErrors: {'name': nameError}),
      );
    }

    // 2. Validar y construir Email
    final Email validEmail;
    try {
      validEmail = Email(email);
    } on FormatException catch (e) {
      return Failure(
        ValidationError(e.message, fieldErrors: {'email': e.message}),
      );
    }

    // 3. Construir la entidad
    final user = User(
      id: _generateId(),
      name: name.trim(),
      email: validEmail,
      role: role,
      createdAt: DateTime.now(),
    );

    // 4. Persistir
    final result = await _repository.save(user);

    // 5. Publicar evento si fue exitoso
    if (result.isSuccess) {
      _eventBus.publish(UserCreated(user, timestamp: DateTime.now()));
    }

    return result;
  }

  String _generateId() =>
      DateTime.now().microsecondsSinceEpoch.toRadixString(36);
}

