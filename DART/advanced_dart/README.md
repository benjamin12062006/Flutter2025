# 🎓 Dart Avanzado — Guía de Estudio Modular

Proyecto didáctico que demuestra **13 conceptos avanzados de Dart** organizados en módulos independientes con documentación extensa para estudio.

---

## 🚀 Cómo ejecutar

```bash
cd advanced_dart
dart run main.dart
```

---

## 📖 Orden de lectura recomendado

Lee los módulos en orden numérico. Cada uno construye sobre los anteriores.

| #   | Archivo                       | Concepto                                                         | Dificultad |
| --- | ----------------------------- | ---------------------------------------------------------------- | :--------: |
| 01  | `01_result.dart`              | **Sealed Classes** — Tipos cerrados, pattern matching exhaustivo |    ⭐⭐    |
| 02  | `02_repository.dart`          | **Bounded Generics** — Restricciones de tipo en genéricos        |   ⭐⭐⭐   |
| 03  | `03_auditable_mixin.dart`     | **Mixins con `on`** — Composición restringida                    |   ⭐⭐⭐   |
| 04  | `04_user.dart`                | **Extension Types** + Modelo inmutable con `copyWith`            |    ⭐⭐    |
| 05  | `05_extensions.dart`          | **Extension Methods** — Añadir métodos a tipos existentes        |    ⭐⭐    |
| 06  | `06_vec2.dart`                | **Operator Overloading** + Records y destructuración             |    ⭐⭐    |
| 07  | `07_pipeline.dart`            | **Typedef** + Funciones de primer orden + Pipeline funcional     |   ⭐⭐⭐   |
| 08  | `08_cache.dart`               | **Factory Constructor** + Patrón Singleton                       |    ⭐⭐    |
| 09  | `09_event_bus.dart`           | **Streams** + Async Generators (`async*` / `yield`)              |   ⭐⭐⭐   |
| 10  | `10_service_locator.dart`     | **Inyección de Dependencias** — Service Locator manual           |   ⭐⭐⭐   |
| 11  | `11_user_repository.dart`     | **Implementación concreta** — Composición de todo lo anterior    |    ⭐⭐    |
| 12  | `12_create_user_usecase.dart` | **Use Case** — Clean Architecture, lógica de negocio aislada     |   ⭐⭐⭐   |
| 🚀  | `main.dart`                   | **Orquestación** — Todo conectado en un programa funcional       |     ⭐     |

---

## 🏗️ Arquitectura del proyecto

```
advanced_dart/
├── 01_result.dart              ← CAPA: Dominio (tipos base)
├── 02_repository.dart          ← CAPA: Dominio (contratos)
├── 03_auditable_mixin.dart     ← CAPA: Dominio (cross-cutting)
├── 04_user.dart                ← CAPA: Dominio (entidades)
├── 05_extensions.dart          ← CAPA: Utilidades
├── 06_vec2.dart                ← CAPA: Utilidades (matemáticas)
├── 07_pipeline.dart            ← CAPA: Utilidades (funcional)
├── 08_cache.dart               ← CAPA: Infraestructura
├── 09_event_bus.dart           ← CAPA: Infraestructura
├── 10_service_locator.dart     ← CAPA: Infraestructura (DI)
├── 11_user_repository.dart     ← CAPA: Datos (implementación)
├── 12_create_user_usecase.dart ← CAPA: Aplicación (casos de uso)
├── main.dart                   ← Punto de entrada
└── README.md                   ← Esta guía
```

---

## 🧠 Principios de código limpio aplicados

- **Inmutabilidad**: `User`, `Vec2`, `Pipeline` son inmutables.
- **Separación de responsabilidades**: Cada archivo = un concepto.
- **Composición > herencia**: Mixins + inyección de dependencias.
- **Tipado fuerte**: Todo tiene tipos, sin `dynamic`.
- **Nombres descriptivos**: Sin abreviaciones crípticas.
- **Documentación**: Cada clase y método tiene `///` doc comments.
