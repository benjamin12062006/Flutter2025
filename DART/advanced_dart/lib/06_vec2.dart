// ═══════════════════════════════════════════════════════════════════════════════
// MÓDULO 6: SOBRECARGA DE OPERADORES + RECORDS
// ═══════════════════════════════════════════════════════════════════════════════
//
// Este módulo demuestra dos conceptos:
//
// A) SOBRECARGA DE OPERADORES (Operator Overloading)
// B) RECORDS Y DESTRUCTURACIÓN
//
// ─────────────────────────────────────────────────────────────────────────────
// A) 📚 SOBRECARGA DE OPERADORES
//
//   Dart permite definir cómo se comportan los operadores (+, -, *, ==, etc.)
//   en tus propias clases. Esto te da una sintaxis natural:
//
//   ```dart
//   // Sin sobrecarga — verboso:
//   final resultado = vectorA.add(vectorB);
//
//   // Con sobrecarga — natural:
//   final resultado = vectorA + vectorB;
//   ```
//
//   Operadores que puedes sobrecargar:
//   +, -, *, /, ~/, %, ==, <, >, <=, >=, [], []=, ^, |, &, ~, <<, >>
//   Unarios: -, ~
//
// ─────────────────────────────────────────────────────────────────────────────
// B) 📚 RECORDS (Dart 3+)
//
//   Los Records son tuplas tipadas con nombre o posición.
//   Permiten retornar múltiples valores sin crear una clase.
//
//   ```dart
//   // Record posicional:
//   (int, String) tupla = (42, 'hola');
//
//   // Destructuración:
//   final (numero, texto) = tupla;
//   ```
//
// ═══════════════════════════════════════════════════════════════════════════════

import 'dart:math';

/// Vector 2D inmutable con operadores matemáticos sobrecargados.
///
/// Esta clase demuestra:
/// - Sobrecarga de operadores binarios (+, -, *)
/// - Sobrecarga de operador unario (-)
/// - Propiedades derivadas (magnitude, normalized)
/// - Records para destructuración
/// - Igualdad por valor (operator ==, hashCode)
final class Vec2 {
  final double x;
  final double y;

  /// Constructor principal.
  const Vec2(this.x, this.y);

  /// Constructor nombrado — crea el vector (0, 0).
  const Vec2.zero() : x = 0, y = 0;

  // ── Operadores binarios ──────────────────────────────────────────────────

  /// Suma de vectores: `(1,2) + (3,4) = (4,6)`.
  Vec2 operator +(Vec2 other) => Vec2(x + other.x, y + other.y);

  /// Resta de vectores: `(3,4) - (1,2) = (2,2)`.
  Vec2 operator -(Vec2 other) => Vec2(x - other.x, y - other.y);

  /// Producto escalar (dot product): `(1,2) * (3,4) = 11`.
  ///
  /// Nota: retorna `double`, no `Vec2`, porque el dot product
  /// es un escalar (un solo número), no un vector.
  double operator *(Vec2 other) => x * other.x + y * other.y;

  /// División entera por un factor escalar.
  Vec2 operator ~/(int factor) => Vec2(x / factor, y / factor);

  // ── Operador unario ──────────────────────────────────────────────────────

  /// Negación: `-Vec2(1,2) = Vec2(-1,-2)`.
  Vec2 operator -() => Vec2(-x, -y);

  // ── Propiedades derivadas ────────────────────────────────────────────────

  /// Magnitud (longitud) del vector usando el teorema de Pitágoras.
  ///
  /// ```
  /// Vec2(3, 4).magnitude → 5.0  (triángulo 3-4-5)
  /// ```
  double get magnitude => sqrt(x * x + y * y);

  /// Vector normalizado (unitario): misma dirección, magnitud = 1.
  ///
  /// Útil en videojuegos para representar direcciones independientes de velocidad.
  Vec2 get normalized {
    final mag = magnitude;
    return mag == 0 ? const Vec2.zero() : Vec2(x / mag, y / mag);
  }

  // ── Records ──────────────────────────────────────────────────────────────

  /// Convierte a un Record posicional para destructuración.
  ///
  /// ```dart
  /// final (x, y) = vec.toRecord();
  /// print('x=$x, y=$y');
  /// ```
  (double, double) toRecord() => (x, y);

  // ── Igualdad por valor ───────────────────────────────────────────────────

  /// Dos vectores son iguales si tienen los mismos componentes.
  ///
  /// Sin esta sobrecarga, `Vec2(1,2) == Vec2(1,2)` sería `false`
  /// porque Dart compara por referencia (identidad) por defecto.
  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Vec2 && x == other.x && y == other.y;

  /// hashCode debe ser consistente con ==.
  /// `Object.hash` genera un hash combinado de múltiples valores.
  @override
  int get hashCode => Object.hash(x, y);

  @override
  String toString() => 'Vec2($x, $y)';
}
