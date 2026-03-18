# 🏋️ Ejercicio Final — Replica el proyecto completo

> **Meta**: Crear un proyecto desde cero que use **todos los conceptos** del proyecto
> `advanced_dart`, pero aplicados a un **sistema de tienda de productos**.
> Tu `main.dart` debe tener los mismos 8 pasos que el original, pero con otro dominio.

---

## 🎯 Tu proyecto: `tienda_dart`

En vez de **Usuarios**, trabajarás con **Productos** de una tienda.
En vez de **Email**, tendrás **SKU** (código de producto).
En vez de **UserCreated**, tendrás **ProductAdded**.
Todo lo demás sigue la misma estructura.

### 📋 Comparación directa: Original vs Tu ejercicio

| #   | Módulo original                       | En el ejercicio                          |
| --- | ------------------------------------- | ---------------------------------------- |
| 01  | `Result` + `AppError` (sealed)        | `Result` + `StoreError` (sealed)         |
| 02  | `Entity` + `Repository` (generics)    | Idéntico                                 |
| 03  | `AuditableRepository` (mixin `on`)    | Idéntico                                 |
| 04  | `User` + `Email` (extension type)     | `Product` + `SKU` (extension type)       |
| 05  | `ResultExtensions` + `groupBy`        | Idéntico + `ProductListExtensions` extra |
| 06  | `Vec2` (operadores + records)         | `Price` (operadores + records)           |
| 07  | `Pipeline` + `Transformer` (typedef)  | Idéntico                                 |
| 08  | `InMemoryCache` (factory + singleton) | Idéntico                                 |
| 09  | `EventBus` + `UserCreated` (streams)  | `EventBus` + `ProductAdded` (streams)    |
| 10  | `ServiceLocator` (DI)                 | Idéntico                                 |
| 11  | `InMemoryUserRepository`              | `InMemoryProductRepository`              |
| 12  | `CreateUserUseCase`                   | `AddProductUseCase`                      |
| —   | `main.dart` (8 pasos)                 | Mismos 8 pasos con datos de tienda       |
| —   | Barrel file + `pubspec.yaml`          | Igual                                    |

---

## 📁 Estructura que debes crear

```
tienda_dart/
├── pubspec.yaml                  ← sdk: ^3.3.0
├── main.dart                     ← punto de entrada (los 8 pasos)
└── lib/
    ├── tienda_dart.dart           ← barrel file (exporta todo)
    ├── result.dart                ← sealed class Result + errores
    ├── repository.dart            ← Entity + Repository genérico
    ├── auditable_mixin.dart       ← mixin con on Repository
    ├── product.dart               ← modelo Product + extension type SKU
    ├── extensions.dart            ← extension methods
    ├── vec2.dart                  ← Price con operadores (o reutiliza Vec2)
    ├── pipeline.dart              ← typedef + Pipeline
    ├── cache.dart                 ← InMemoryCache con factory singleton
    ├── event_bus.dart             ← EventBus + eventos de dominio
    ├── service_locator.dart       ← ServiceLocator (DI manual)
    ├── product_repository.dart    ← implementación concreta
    └── add_product_usecase.dart   ← caso de uso
```

---

## 🔧 Qué debe tener cada archivo

### `result.dart` — Sealed Classes

Igual que el original. Crea:

- `sealed class Result<T>` con `Success`, `Failure`, `Loading`
- `sealed class StoreError` con:
  - `StockError` — con `int availableStock`
  - `ValidationError` — con `Map<String, String> fieldErrors`
  - `NotFoundError` — con `String productId`

---

### `repository.dart` — Bounded Generics

Igual que el original:

- `abstract interface class Entity<ID extends Comparable<ID>>`
- `abstract interface class Repository<T extends Entity<ID>, ID extends Comparable<ID>>`
  con `findById`, `findAll`, `save`, `delete`

---

### `auditable_mixin.dart` — Mixin con `on`

Igual que el original:

- `mixin AuditableRepository<T, ID> on Repository<T, ID>` con un método
  `findByIdAudited` que haga log antes y después

---

### `product.dart` — Modelo + Extension Type

En vez de `User` + `Email`, crea:

- **Extension type `SKU`** wrapping `String`:
  - Valida formato: 3 letras + guion + 4 números (ej. `"ELC-0042"`, `"LIB-1234"`)
  - Getter `category` que extraiga las 3 letras (ej. `"ELC"`)
  - Lanza `FormatException` si es inválido

- **Modelo inmutable `Product`** que implemente `Entity<String>`:
  - Campos: `id`, `name`, `sku` (tipo `SKU`), `price` (double), `category` (enum), `createdAt`
  - Enum `ProductCategory { electronics, books, clothing, food }`
  - Método `copyWith`

---

### `extensions.dart` — Extension Methods

Crea las mismas extensiones pero para tu dominio:

- `extension ResultExtensions<T> on Result<T>` con `map`, `flatMap`, `getOrThrow`, `getOrElse`, `isSuccess`
  (esto es idéntico al original)
- `extension IterableExtensions<T> on Iterable<T>` con `groupBy`
  (también idéntico)
- **Extra**: `extension ProductListExtensions on List<Product>`:
  - `double get totalValue` — suma de todos los precios
  - `List<Product> cheaperThan(double maxPrice)` — filtra por precio

---

### `vec2.dart` — Sobrecarga de operadores

Crea una clase `Price` en vez de `Vec2`:

- Campos: `double amount`, `String currency`
- Operadores:
  - `+` suma dos precios (solo si misma moneda, sino lanza error)
  - `*` multiplica por cantidad (`Price operator *(int qty)`)
  - `-` para descuentos
  - `==` y `hashCode`
- Método `(double, String) toRecord()` para destructuración
- Getter `String get formatted` → `"$150.00 USD"`

---

### `pipeline.dart` — Typedef + Pipeline funcional

Igual que el original:

- `typedef Transformer<In, Out>`
- `typedef Validator<T>`
- `composeValidators`
- clase `Pipeline<T>` inmutable con `addStep` y `execute`

---

### `cache.dart` — Factory + Singleton

Igual que el original: `InMemoryCache<K, V>` con factory singleton, TTL, `put`, `get`, `getOrCompute`.

---

### `event_bus.dart` — Streams + Async Generators

Igual que el original pero con eventos de tienda:

- `sealed class DomainEvent`
- `ProductAdded extends DomainEvent` — con `Product product`
- `ProductSold extends DomainEvent` — con `Product product`, `int quantity`
- Clase `EventBus` con `on<T>()`, `publish()`, `dispose()`

---

### `service_locator.dart` — Inyección de dependencias

Idéntico al original: `ServiceLocator` con `registerSingleton`, `registerFactory`,
`registerLazySingleton`, `get<T>()`, `reset()`.

---

### `product_repository.dart` — Implementación concreta

Como `InMemoryUserRepository` pero para productos:

- Clase abstracta base para satisfacer el mixin `on`
- `InMemoryProductRepository extends _Base with AuditableRepository`
- Implementa `findById`, `findAll`, `save`, `delete` usando un `Map`

---

### `add_product_usecase.dart` — Caso de uso

Como `CreateUserUseCase` pero para agregar productos:

- Recibe `Repository` y `EventBus` por constructor
- Método `execute({required String name, required String sku, required double price, required ProductCategory category})`
- Valida nombre (no vacío, mín 2 chars)
- Valida SKU con el extension type
- Valida precio (> 0)
- Guarda en repositorio
- Publica `ProductAdded` si fue exitoso
- Retorna `Result<Product>`

---

## 🚀 Tu `main.dart` — Los 8 pasos

Tu `main.dart` debe seguir **exactamente** esta estructura:

```
═══════════════════════════════════════════════════
 DEMOSTRACIÓN: Tienda Dart — Conceptos Avanzados
═══════════════════════════════════════════════════

📦 1. INYECCIÓN DE DEPENDENCIAS
   → Configura ServiceLocator con EventBus, Repository y UseCase

📡 2. STREAMS + EVENTOS
   → Suscríbete a ProductAdded e imprime cuando se agregue un producto

🛒 3. CASO DE USO
   → Usa AddProductUseCase para crear un producto:
     Nombre: "MacBook Pro M3"
     SKU: "ELC-0042"
     Precio: 2499.99
     Categoría: electronics

🔍 4. PATTERN MATCHING EXHAUSTIVO
   → Haz switch sobre el Result del paso 3 y maneja Success/Failure/Loading
   → Dentro de Failure, haz switch sobre StoreError

🔧 5. EXTENSION METHODS
   → Usa .map() sobre el resultado para obtener el nombre en mayúsculas

⛓️ 6. PIPELINE FUNCIONAL
   → Crea un pipeline que: trim → lowercase → reemplace espacios por guiones
   → Procesa "  MacBook   Pro   M3  " → "macbook-pro-m3" (slug)

💰 7. SOBRECARGA DE OPERADORES + RECORDS
   → Crea Price(49.99, "USD") y Price(29.99, "USD")
   → Súmalos, multiplica uno por cantidad 3
   → Destructura con toRecord()

📊 8. AGRUPACIÓN CON groupBy
   → Crea una lista de 5 productos de distintas categorías
   → Agrúpalos por categoría e imprime cuántos hay en cada una
   → Usa tu extension .totalValue para mostrar el valor total por grupo

═══════════════════════════════════════════════════
 ¡Ejecución completada!
═══════════════════════════════════════════════════

🧹 Limpieza
   → cancel subscription, dispose eventBus, reset locator
```

---

## ✅ Checklist de verificación

Cuando termines tu proyecto, comprueba:

- [ ] `dart run main.dart` ejecuta sin errores
- [ ] `dart doc` genera documentación de todas las librerías
- [ ] Los 8 pasos del main imprimen resultados correctos
- [ ] Si agregas un nuevo subtipo a `StoreError`, el compilador te avisa
- [ ] Si pasas un SKU inválido (ej. `"XXXX"`), obtienes un `Failure`
- [ ] El evento `ProductAdded` se imprime cuando creas un producto exitosamente
- [ ] El pipeline transforma correctamente el texto
- [ ] `Price(10, "USD") + Price(5, "EUR")` lanza error (monedas distintas)
- [ ] `groupBy` agrupa correctamente por categoría
