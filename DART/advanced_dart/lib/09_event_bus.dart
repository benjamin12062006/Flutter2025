// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 9: STREAMS + ASYNC GENERATORS — Event Bus reactivo
// ═══════════════════════════════════════════════════════════════════════════════
//
// 📚 ¿QUÉ SON LOS STREAMS?
//
//   Un Stream es una secuencia asíncrona de datos que llegan con el tiempo.
//
//   Comparación rápida:
//   ┌────────────┬──────────────────────────────────┐
//   │ Future<T>  │ UN solo valor, asíncrono         │
//   │ Stream<T>  │ MÚLTIPLES valores, asíncronos    │
//   │ Iterable   │ MÚLTIPLES valores, síncronos     │
//   └────────────┴──────────────────────────────────┘
//
// 📚 ¿QUÉ ES UN ASYNC GENERATOR?
//
//   Una función marcada con `async*` que produce valores uno por uno
//   usando `yield` en lugar de `return`.
//
// 📚 ¿QUÉ ES UN EVENT BUS?
//
//   Un patrón donde componentes publican eventos y otros se suscriben
//   para recibirlos, sin conocerse mutuamente.
//
// ═══════════════════════════════════════════════════════════════════════════════

import 'dart:async';
import '04_user.dart';

/// Clase base de todos los eventos del sistema.
sealed class DomainEvent {
  final DateTime timestamp;
  const DomainEvent({required this.timestamp});
}

/// Evento emitido cuando se crea un nuevo usuario.
final class UserCreated extends DomainEvent {
  final User user;
  const UserCreated(this.user, {required super.timestamp});
}

/// Evento emitido cuando se actualiza un usuario existente.
final class UserUpdated extends DomainEvent {
  final User oldUser;
  final User newUser;
  const UserUpdated({
    required this.oldUser,
    required this.newUser,
    required super.timestamp,
  });
}

/// Bus de eventos reactivo usando Streams de Dart.
class EventBus {
  final _controller = StreamController<DomainEvent>.broadcast();

  /// Stream de todos los eventos.
  Stream<DomainEvent> get events => _controller.stream;

  /// Stream filtrado por tipo.
  Stream<T> on<T extends DomainEvent>() =>
      _controller.stream.where((event) => event is T).cast<T>();

  /// Publica un evento.
  void publish(DomainEvent event) => _controller.add(event);

  /// Async generator con debounce.
  Stream<T> debounced<T extends DomainEvent>(Duration duration) async* {
    await for (final event in on<T>()) {
      await Future.delayed(duration);
      yield event;
    }
  }

  Future<void> dispose() => _controller.close();
}
