// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 10: INYECCIÓN DE DEPENDENCIAS — Service Locator manual
// ═══════════════════════════════════════════════════════════════════════════════
//
// 📚 ¿QUÉ ES LA INYECCIÓN DE DEPENDENCIAS (DI)?
//
//   Es un principio donde una clase NO crea sus propias dependencias,
//   sino que las RECIBE desde afuera. Esto permite:
//   - Intercambiar implementaciones fácilmente (testing, producción).
//   - Desacoplar la lógica de negocio de las implementaciones concretas.
//   - Testear con mocks sin modificar el código de producción.
//
//   ```dart
//   // ❌ Sin DI — acoplado a la implementación:
//   class UserService {
//     final repo = MySqlUserRepository(); // Dependencia FIJA
//   }
//
//   // ✅ Con DI — flexible y testeable:
//   class UserService {
//     final Repository<User, String> repo; // Acepta CUALQUIER Repository
//     UserService(this.repo);
//   }
//   ```
//
// 📚 ¿QUÉ ES UN SERVICE LOCATOR?
//
//   Es un registro centralizado que gestiona la creación y acceso a
//   las dependencias. Es un enfoque simple de DI que no requiere
//   frameworks externos (como get_it o injectable en Flutter).
//
//   Tipos de registro:
//   ┌──────────────────┬────────────────────────────────────────┐
//   │ Singleton        │ Se crea INMEDIATAMENTE, una sola vez   │
//   │ Lazy Singleton   │ Se crea la PRIMERA VEZ que se pide     │
//   │ Factory          │ Se crea una NUEVA instancia cada vez   │
//   └──────────────────┴────────────────────────────────────────┘
//
// ═══════════════════════════════════════════════════════════════════════════════

/// Tipo de función fábrica para crear instancias bajo demanda.
typedef Factory<T> = T Function();

/// Container IoC (Inversión de Control) minimalista.
///
/// Implementa el patrón Service Locator con soporte para:
/// - **Singletons**: registrados con [registerSingleton].
/// - **Lazy Singletons**: registrados con [registerLazySingleton].
/// - **Factories**: registradas con [registerFactory].
///
/// ```dart
/// final locator = ServiceLocator.instance;
///
/// // Registrar un singleton (la instancia ya existe):
/// locator.registerSingleton<EventBus>(EventBus());
///
/// // Registrar un lazy singleton (se crea cuando se pide):
/// locator.registerLazySingleton<Database>(() => Database.connect());
///
/// // Registrar una factory (nueva instancia cada vez):
/// locator.registerFactory<Logger>(() => Logger('app'));
///
/// // Resolver una dependencia:
/// final bus = locator.get<EventBus>();
/// ```
class ServiceLocator {
  /// Instancia única del locator (Singleton).
  static final instance = ServiceLocator._();

  /// Constructor privado — impide crear instancias externas.
  ServiceLocator._();

  /// Almacena instancias singleton ya creadas.
  final _singletons = <Type, Object>{};

  /// Almacena funciones factory para crear instancias bajo demanda.
  final _factories = <Type, Factory>{};

  /// Registra un singleton inmediato.
  ///
  /// La instancia se pasa directamente y se almacena.
  /// Cada llamada a `get<T>()` retornará ESTA misma instancia.
  void registerSingleton<T extends Object>(T service) {
    _singletons[T] = service;
  }

  /// Registra una factory: nueva instancia en CADA llamada a `get<T>()`.
  ///
  /// Útil para objetos que deben ser frescos cada vez
  /// (ej. controladores HTTP, transacciones).
  void registerFactory<T extends Object>(Factory<T> factory) {
    _factories[T] = factory;
  }

  /// Registra un lazy singleton: se crea la PRIMERA vez que se pide.
  ///
  /// Después de la primera creación, se mueve a `_singletons`
  /// y se elimina la factory, comportándose como un singleton normal.
  ///
  /// Es un truco elegante: la factory se reemplaza a sí misma.
  void registerLazySingleton<T extends Object>(Factory<T> factory) {
    _factories[T] = () {
      final instance = factory();
      _singletons[T] = instance; // Promueve a singleton
      _factories.remove(T); // Ya no necesita la factory
      return instance;
    };
  }

  /// Resuelve (obtiene) una dependencia por su tipo.
  ///
  /// Orden de búsqueda:
  /// 1. Busca en singletons.
  /// 2. Si no está, busca una factory y la ejecuta.
  /// 3. Si no hay ninguno, lanza [StateError].
  T get<T extends Object>() {
    final singleton = _singletons[T];
    if (singleton != null) return singleton as T;

    final factory = _factories[T];
    if (factory != null) return factory() as T;

    throw StateError('Servicio no registrado: $T');
  }

  /// Limpia todos los registros. Útil para testing.
  void reset() {
    _singletons.clear();
    _factories.clear();
  }
}
