/// Librería de conceptos avanzados de Dart + Código Limpio.
///
/// Esta librería demuestra 12 conceptos avanzados de Dart organizados
/// en módulos independientes, desde sealed classes hasta Clean Architecture.
///
/// ## Orden de lectura recomendado
///
/// 1. [Result], [AppError] — Sealed Classes + Pattern Matching
/// 2. [Entity], [Repository] — Bounded Generics
/// 3. [AuditableRepository] — Mixins con `on`
/// 4. [User], [Email] — Modelo inmutable + Extension Type
/// 5. [ResultExtensions], [IterableExtensions] — Extension Methods
/// 6. [Vec2] — Sobrecarga de operadores + Records
/// 7. [Pipeline], [Transformer], [Validator] — Typedef + Pipeline funcional
/// 8. [InMemoryCache] — Factory Constructor + Singleton
/// 9. [EventBus], [DomainEvent] — Streams + async generators
/// 10. [ServiceLocator] — Inyección de dependencias
/// 11. [InMemoryUserRepository] — Implementación concreta
/// 12. [CreateUserUseCase] — Caso de uso (Clean Architecture)
///
/// ## Ejemplo de uso
///
/// ```dart
/// import 'package:advanced_dart/advanced_dart.dart';
///
/// void main() async {
///   final locator = ServiceLocator.instance;
///   locator.registerSingleton<EventBus>(EventBus());
///   // ...configurar dependencias y ejecutar use cases
/// }
/// ```
library advanced_dart;

export '01_result.dart';
export '02_repository.dart';
export '03_auditable_mixin.dart';
export '04_user.dart';
export '05_extensions.dart';
export '06_vec2.dart';
export '07_pipeline.dart';
export '08_cache.dart';
export '09_event_bus.dart';
export '10_service_locator.dart';
export '11_user_repository.dart';
export '12_create_user_usecase.dart';
