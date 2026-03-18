// ═══════════════════════════════════════════════════════════════════════════════
// MAIN — Punto de entrada: Orquestación y demostración
// ═══════════════════════════════════════════════════════════════════════════════
//
// Este archivo conecta TODOS los módulos y demuestra su uso en conjunto.
//
// Para ejecutar:
//   dart run main.dart
//
// Orden de lectura recomendado:
//   01 → 02 → 03 → 04 → 05 → 06 → 07 → 08 → 09 → 10 → 11 → 12 → main
//
// ═══════════════════════════════════════════════════════════════════════════════

import 'package:advanced_dart/advanced_dart.dart';

Future<void> main() async {
  print('═' * 60);
  print(' DEMOSTRACIÓN: Dart Avanzado + Código Limpio');
  print('═' * 60);
  print('');

  // ── 1. INYECCIÓN DE DEPENDENCIAS (Módulo 10) ────────────────────────────
  print('📦 Configurando dependencias...');
  final locator = ServiceLocator.instance;
  locator
    ..registerSingleton<EventBus>(EventBus())
    ..registerLazySingleton<Repository<User, String>>(
      InMemoryUserRepository.new,
    )
    ..registerFactory<CreateUserUseCase>(
      () => CreateUserUseCase(
        repository: locator.get<Repository<User, String>>(),
        eventBus: locator.get<EventBus>(),
      ),
    );
  print('');

  // ── 2. STREAMS + EVENTOS (Módulo 09) ────────────────────────────────────
  final eventBus = locator.get<EventBus>();
  final subscription = eventBus.on<UserCreated>().listen((event) {
    print('   📢 Evento: Usuario "${event.user.name}" creado');
  });

  // ── 3. CASO DE USO (Módulo 12) ─────────────────────────────────────────
  print('👤 Creando usuario...');
  final createUser = locator.get<CreateUserUseCase>();

  final result = await createUser.execute(
    name: 'Ada Lovelace',
    email: 'ada@example.com',
    role: UserRole.admin,
  );

  // ── 4. PATTERN MATCHING EXHAUSTIVO (Módulos 01 + 04) ───────────────────
  final message = switch (result) {
    Success(:final value) => '   ✅ Usuario creado: $value',
    Failure(:final error) => switch (error) {
        NetworkError(:final statusCode) =>
          '   🌐 Error de red (código: $statusCode)',
        ValidationError(:final fieldErrors) =>
          '   ⚠️ Validación fallida: $fieldErrors',
        CacheError(:final message) => '   💾 Error de caché: $message',
      },
    Loading() => '   ⏳ Cargando...',
  };
  print(message);
  print('');

  // ── 5. EXTENSION METHODS (Módulo 05) ───────────────────────────────────
  print('🔧 Extension Methods:');
  final mapped = result.map((user) => user.name.toUpperCase());
  print('   Nombre en mayúsculas: ${mapped.getOrElse("N/A")}');
  print('');

  // ── 6. PIPELINE FUNCIONAL (Módulo 07) ──────────────────────────────────
  print('⛓️ Pipeline Funcional:');
  final textPipeline = const Pipeline<String>.empty()
      .addStep((s) => s.trim())
      .addStep((s) => s.toLowerCase())
      .addStep((s) => s.replaceAll(RegExp(r'\s+'), '-'));

  final input = '  Hola   Mundo  Dart  ';
  print('   Input:  "$input"');
  print('   Output: "${textPipeline.execute(input)}"');
  print('');

  // ── 7. SOBRECARGA DE OPERADORES + RECORDS (Módulo 06) ──────────────────
  print('📐 Vectores con operadores:');
  const a = Vec2(3, 4);
  const b = Vec2(1, 2);
  print('   $a + $b = ${a + b}');
  print('   magnitud($a) = ${a.magnitude}');

  final (x, y) = a.toRecord();
  print('   Destructurado: x=$x, y=$y');
  print('');

  // ── 8. EXTENSION METHOD groupBy (Módulo 05) ───────────────────────────
  print('📊 Agrupación con groupBy:');
  final users = [
    User(
        id: '1',
        name: 'Ana',
        email: Email('ana@a.com'),
        role: UserRole.admin,
        createdAt: DateTime.now()),
    User(
        id: '2',
        name: 'Bob',
        email: Email('bob@b.com'),
        role: UserRole.viewer,
        createdAt: DateTime.now()),
    User(
        id: '3',
        name: 'Clara',
        email: Email('clara@c.com'),
        role: UserRole.admin,
        createdAt: DateTime.now()),
  ];

  final porRol = users.groupBy((u) => u.role);
  porRol.forEach((role, group) {
    print('   Rol ${role.name}: ${group.map((u) => u.name).join(", ")}');
  });
  print('');

  // ── Limpieza ──
  print('═' * 60);
  print(' ¡Ejecución completada!');
  print('═' * 60);
  await subscription.cancel();
  await eventBus.dispose();
  locator.reset();
}
