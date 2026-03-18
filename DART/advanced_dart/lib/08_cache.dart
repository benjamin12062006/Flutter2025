// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 8: FACTORY CONSTRUCTORS + PATRÓN SINGLETON — Caché en memoria
// ═══════════════════════════════════════════════════════════════════════════════
//
// 📚 ¿QUÉ ES UN FACTORY CONSTRUCTOR?
//
//   Un constructor normal (`const User(...)`) SIEMPRE crea una nueva instancia.
//   Un `factory` constructor puede:
//   - Retornar una instancia existente (Singleton/Caché).
//   - Retornar una subclase.
//   - Ejecutar lógica compleja antes de decidir qué retornar.
//
//   ```dart
//   // Constructor normal — SIEMPRE crea un nuevo Logger:
//   Logger() → nuevo Logger
//   Logger() → otro nuevo Logger
//
//   // Factory — puede retornar el MISMO Logger:
//   factory Logger() => _instance ??= Logger._();
//   Logger() → instancia #1
//   Logger() → instancia #1 (misma!)
//   ```
//
// 📚 ¿QUÉ ES EL PATRÓN SINGLETON?
//
//   Garantiza que solo exista UNA instancia de una clase en toda la app.
//   Útil para: conexiones a BD, loggers, configuración global, cachés.
//
//   En Dart se implementa con:
//   1. Un constructor privado `._()` (nadie externo puede instanciar).
//   2. Un static que guarda la instancia única.
//   3. Un factory que retorna siempre esa instancia.
//
// ═══════════════════════════════════════════════════════════════════════════════

/// Entrada individual en la caché con tiempo de expiración.
///
/// Cada valor guardado tiene un TTL (Time To Live):
/// el tiempo máximo que permanecerá en caché.
class CacheEntry<T> {
  /// El valor almacenado.
  final T value;

  /// Momento en que esta entrada expira.
  final DateTime expiresAt;

  CacheEntry(this.value, Duration ttl) : expiresAt = DateTime.now().add(ttl);

  /// ¿Ha expirado esta entrada?
  bool get isExpired => DateTime.now().isAfter(expiresAt);
}

/// Caché en memoria genérica con TTL y tamaño máximo.
///
/// Usa un **factory constructor** para implementar el patrón Singleton
/// por tipo: todas las instancias de `InMemoryCache<String, User>`
/// comparten la misma instancia.
///
/// ```dart
/// final cache1 = InMemoryCache<String, User>();
/// final cache2 = InMemoryCache<String, User>();
/// identical(cache1, cache2); // true — ¡es la misma instancia!
///
/// cache1.put('key', user);
/// cache2.get('key'); // → user (porque es la misma caché)
/// ```
class InMemoryCache<K, V> {
  /// Número máximo de entradas en la caché.
  final int maxSize;

  /// Tiempo de vida por defecto para nuevas entradas.
  final Duration defaultTtl;

  /// Almacenamiento interno.
  final _store = <K, CacheEntry<V>>{};

  // ── Singleton por tipo ───────────────────────────────────────────────────

  /// Mapa estático que guarda una instancia por combinación de tipos `K-V`.
  static final _instances = <String, InMemoryCache>{};

  /// **FACTORY CONSTRUCTOR** — el corazón del patrón.
  ///
  /// 1. Genera una clave basada en los tipos genéricos (ej. "String-User").
  /// 2. Busca si ya existe una instancia para esos tipos.
  /// 3. Si existe, la retorna. Si no, crea una nueva y la guarda.
  ///
  /// `putIfAbsent` es atómico: si la clave no existe, ejecuta la factory
  /// y guarda el resultado en una sola operación.
  factory InMemoryCache({int maxSize = 100, Duration? ttl}) {
    final key = '$K-$V';
    return _instances.putIfAbsent(
          key,
          () => InMemoryCache._(maxSize, ttl ?? const Duration(minutes: 5)),
        )
        as InMemoryCache<K, V>;
  }

  /// Constructor privado — solo el factory puede crear instancias.
  InMemoryCache._(this.maxSize, this.defaultTtl);

  // ── Operaciones de caché ─────────────────────────────────────────────────

  /// Guarda un valor con TTL opcional.
  ///
  /// Si la caché está llena, primero elimina las entradas expiradas.
  void put(K key, V value, {Duration? ttl}) {
    if (_store.length >= maxSize) _evictExpired();
    _store[key] = CacheEntry(value, ttl ?? defaultTtl);
  }

  /// Obtiene un valor si existe y NO ha expirado.
  ///
  /// Si la entrada existe pero expiró, la elimina y retorna `null`.
  V? get(K key) {
    final entry = _store[key];
    if (entry == null) return null;
    if (entry.isExpired) {
      _store.remove(key);
      return null;
    }
    return entry.value;
  }

  /// Obtiene de caché, o computa y guarda si no está.
  ///
  /// Patrón "Cache-Aside": la caché actúa como intermediario.
  /// ```dart
  /// final user = await cache.getOrCompute('user-123', () async {
  ///   return await api.fetchUser('123'); // Solo se llama si no está en caché
  /// });
  /// ```
  Future<V> getOrCompute(K key, Future<V> Function() compute) async {
    final cached = get(key);
    if (cached != null) return cached;
    final value = await compute();
    put(key, value);
    return value;
  }

  /// Elimina todas las entradas expiradas.
  void _evictExpired() {
    _store.removeWhere((_, entry) => entry.isExpired);
  }

  /// Número actual de entradas en la caché.
  int get size => _store.length;
}
