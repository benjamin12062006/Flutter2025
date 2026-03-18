// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 4: MODELO INMUTABLE + EXTENSION TYPE
// ═══════════════════════════════════════════════════════════════════════════════
//
// Este módulo contiene dos conceptos distintos pero relacionados:
//
// A) MODELO INMUTABLE CON copyWith
// B) EXTENSION TYPE (Value Object de costo cero)
//
// ─────────────────────────────────────────────────────────────────────────────
// A) 📚 MODELO INMUTABLE
//
//   Un modelo inmutable es una clase cuyos campos son `final` y no pueden
//   cambiar después de la creación. Para "modificar" un objeto, se crea una
//   COPIA con los cambios deseados usando el patrón `copyWith`.
//
//   Ventajas:
//   - Thread-safe: no hay mutaciones inesperadas.
//   - Predecible: el estado nunca cambia por debajo.
//   - Ideal para state management (Flutter: Bloc, Riverpod, etc).
//
// ─────────────────────────────────────────────────────────────────────────────
// B) 📚 EXTENSION TYPE (Dart 3.2+)
//
//   Un extension type envuelve un tipo existente dándole un significado
//   diferente, pero SIN costo en runtime. En el ejecutable final,
//   `Email` es simplemente un `String` — no hay objeto wrapper.
//
//   Comparación:
//   ┌──────────────────┬─────────────┬──────────────────┐
//   │                  │ Clase       │ Extension Type   │
//   ├──────────────────┼─────────────┼──────────────────┤
//   │ Costo runtime    │ Sí (objeto) │ No (zero-cost)   │
//   │ Puede tener get  │ Sí          │ Sí               │
//   │ Herencia         │ Sí          │ No               │
//   │ Type checks (is) │ Sí          │ No (en general)  │
//   └──────────────────┴─────────────┴──────────────────┘
//
// ═══════════════════════════════════════════════════════════════════════════════

import '02_repository.dart';

// ─────────────────────────────────────────────────────────────────────────────
// EXTENSION TYPE: Email
// ─────────────────────────────────────────────────────────────────────────────

/// Value Object que garantiza que un String es un email válido.
///
/// Al ser un extension type, en runtime esto ES un String — no hay
/// objeto adicional en memoria. Pero en compilación, Dart lo trata
/// como un tipo distinto, evitando confundir un email con un nombre.
///
/// ```dart
/// // ✅ Correcto:
/// final email = Email('user@example.com');
/// print(email.domain); // "example.com"
///
/// // ❌ Lanza FormatException:
/// final bad = Email('no-es-email');
/// ```
extension type Email._(String value) {
  /// Factory que valida el formato antes de construir.
  factory Email(String raw) {
    if (!_emailRegex.hasMatch(raw)) {
      throw FormatException('Email inválido: $raw');
    }
    return Email._(raw.toLowerCase().trim());
  }

  /// Regex para validar formato de email.
  static final _emailRegex = RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$');

  /// Extrae el dominio del email.
  String get domain => value.split('@').last;
}

// ─────────────────────────────────────────────────────────────────────────────
// MODELO INMUTABLE: User
// ─────────────────────────────────────────────────────────────────────────────

/// Roles disponibles para un usuario en el sistema.
enum UserRole { admin, editor, viewer }

/// Modelo de dominio inmutable para un usuario.
///
/// Implementa [Entity<String>] del módulo 02, cumpliendo el contrato
/// del repositorio genérico. Todos los campos son `final`.
///
/// Para "modificar" un usuario, usa [copyWith]:
/// ```dart
/// final admin = user.copyWith(role: UserRole.admin);
/// // `user` original no cambia — `admin` es una nueva instancia.
/// ```
final class User implements Entity<String> {
  @override
  final String id;

  final String name;

  /// Usa el extension type [Email] en lugar de String.
  final Email email;

  final UserRole role;

  @override
  final DateTime createdAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.createdAt,
  });

  /// Crea una copia del usuario con cambios selectivos.
  User copyWith({String? name, Email? email, UserRole? role}) {
    return User(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      createdAt: createdAt,
    );
  }

  @override
  String toString() => 'User(id: $id, name: $name, role: ${role.name})';
}
