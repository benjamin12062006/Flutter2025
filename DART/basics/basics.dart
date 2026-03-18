/**
 * Este seccion es para explocar los comentarios de documentacion en dart
 * [creadoEn]:Hoy 18/02/2026 
 * [autor]:Benji Rodriguez
 * [version]:1.0.0
 * [descripcion]:Este seccion es para explocar los comentarios de documentacion en dart
 */
void main(List<String> args) {
  
  int a= 10;
  double b = 20.5;
  print(a+b);

  int? _a = null;
  double $php = 3.14;
  print(_a ?? 2 + $php);


  String name = "benji";
  String apellido = 'Rodriguez';

  String nombreCompleto = '$name $apellido';
  String multilinea = '''
    $nombreCompleto
    nose
  ''';
  print(multilinea);

  bool isActive = true;
  bool isNotActive = !isActive;
  
  print(isNotActive);

  List<String> list = ['a', 'b', 'c'];
  list[0] = "nose";
  list.add('nose');
  list.add('nose');
  list.add('nose');
  list.add('nose');
  print(list);

  var villanosSet = list.toSet(); // convierte la lista en un set
  print(villanosSet.toList()); // convierte el set en una lista


  Set<String> villanos = {'nombre', 'poder', 'edad'};
  villanos.add('nose');
  villanos.add('nose');
  villanos.add('nose');
  print(villanos);

  Map<int, dynamic> heroes= {
    1: 'Tony',
    2: 'Steve',
    3: 'Thor',
    4: 'Hulk',
  };

  print(heroes[1]);

  Map<int, dynamic> mapa = new Map();

  // mapa.addAll({
  //   'nombre': 'Tony',
  //   'poder': 'Iron Man',
  //   'edad': 45,
  //   'isAlive': true,
  //   'spiderman': {
  //     'nombre': 'Peter Parker',
  //     'poder': 'Spider-Man',
  //     'edad': 25,
  //     'isAlive': true,
  //   },
  // });
  // print(mapa);
  mapa.addAll(heroes);
  print(mapa);

  final List<String>  personaFinal = ["Benji", "Rodriguez", "25"];
  const List<String> personaConst = ["Benji", "Rodriguez", "25"];

  personaFinal.add("nose");
  // personaConst.add("nose"); // Esto daria error porque es una constante

  print(personaConst);
  print(personaFinal);

  late final String nombre;
  // final String apellido;// Esto daria error porque es una constante
  // apellido = "Rodriguez";
  nombre = "Benji";
  print(nombre);





}


///Funciona para saludar
/// Recibe un [nombre] y un [mensaje]
/// Retorna un String 
String saludar(int nombre, String mensaje) {
  return 'Hola $nombre, $mensaje';
}
///Ejemplo de uso:
/// ```dart
/// print(saludar(1, "nose"));
/// ``` 