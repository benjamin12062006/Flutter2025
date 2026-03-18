
void main(List<String> args) {

  //abastrapcion del operado r ?? ? :
  int? a = null; // este operdao? sirve para verificar si una variable es null
  int b = 10;
  print(a ?? b);

  int? c = null;
  print((c ?? 20)+ 10); // este le asigna un valor a c si es null
  print((c ??= 20)+ 20); // este le asigna un valor a c si es null y lo retorna con el valor asignado

  int condicional = 20;
  String resultado = condicional >= 18 ? "Adulto" : "Menor";
  print(resultado);

  // operadores literales:

  int i = 10;
  int z = 2;
  // ignore: unnecessary_type_check
  print(i is int); // division entera
  // ignore: unnecessary_type_check
  print(z is! int); // division entera


  

}