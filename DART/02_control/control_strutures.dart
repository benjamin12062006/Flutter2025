import 'dart:io';

void main(List<String> args) {
  // stdout.writeln("ingresa tu nombre");

  // String nombre = stdin.readLineSync() ?? "no hay valor";

  // stdout.writeln("hola $nombre");

  stdout.writeln("ingresa tu edad");
  // Variables declaradas afuera
  double edad;
  int intentos = 4;
  bool ejecutarRange = false;
  bool ejecutarAge24 = false;
  List<String> puntos = ["."];
  outerLoop:
  for (var i = 0; i < intentos; i++) {
    try {
      edad = double.parse(stdin.readLineSync() ?? "0");
      if (edad == 0) {
        stdout.writeln("perdiste un intento");
        continue;
      }
      switch (edad) {
        case 28:
          stdout.writeln("you can vote and you have a house");
          break;

        case 18:
          stdout.writeln("you can vote");
          ejecutarRange = true;
          break;

        case 17:
          stdout.writeln("you can't vote but you can drive");
          break;

        default:
          stdout.writeln("you can't vote and you can't drive");
          break;
      }

      // range28_18 loop (separado, sin anidamiento)
      if (ejecutarRange) {
        range28_18:
        for (var i = 0; i < (28 - 18); i++) {
          if (edad <= 25) {
            stdout.writeln("In what range are you of 18 to 28");
            stdout.writeln("you're a veteran");
            if (edad > 24 && edad < 25) {
              ejecutarAge24 = true;
              stdout.writeln("you're a young veteran");
              break range28_18; 
            }
            break range28_18; 
          } 
        }
      }

      // age_24_loop (separado, sin anidamiento)
      if (ejecutarAge24) {
        age_24_loop:
        for (var i = 0; i < 10; i++) {
          puntos.add(".");
          print("but ${puntos.join()}");
          sleep(Duration(seconds: 1, milliseconds: 250));
          if (i == 6) {
            if (edad == 24.5) {
              stdout.writeln("you're in an situation complicated");
              break outerLoop;
            }
            stdout.writeln("you're still young");
            break age_24_loop;
          }
        }
      }

      break;
    } catch (e) {
      stdout.writeln("ingresa un numero valido");
    }
    if (i == intentos) {
      stdout.writeln("fin del programa");
    }
  }

  // // for in

  // List<String> nombres = ["benji", "juan", "maria", "pedro"];
  // for (String nombre in nombres) {
  //   stdout.writeln(nombre);
  // }

  // // for each
  // nombres.forEach((nombre) {
  //   stdout.writeln(nombre);
  // });

  // // while
  // int i = 0;
  // while (i < nombres.length) {
  //   stdout.writeln(nombres[i]);
  //   i++;
  // }

  // // do while
  // int j = 0;
  // do {
  //   stdout.writeln(nombres[j]);
  //   j++;
  // } while (j < nombres.length);
}
