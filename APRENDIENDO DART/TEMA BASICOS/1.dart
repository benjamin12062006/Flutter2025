void main(){
    /* var myName = "John Doe"; */
    String myName = "John Doe";
    /* late final  String myName2 = "John Doe"; */



    print("Hello, $myName");
    print("Hello, ${myName.toUpperCase()}");
}

//simula lo que saldra por consola
// Hello, John Doe
// Hello, JOHN DOE


void main(){
    // itipos de datos
    final String myName = "John Doe";
    final int hp = 100;
    final bool isAlive = true;
    final abilities = <String>["Fire", "Water", "Earth"];
    final List<String> abilities = ["Fire", "Water", "Earth"];

    //dynamic
       dynamic? error = "Error";
        error = 100;
        error = true;
        error = <String>["Fire", "Water", "Earth"];
        error = <int>[1, 2, 3];

    print("""
        $myName
        $hp
        $isAlive
        $abilities
        ${abilities[0]}
        $error
    """);

}
//simula lo que saldra por consola
// John Doe
// 100
// true
// [Fire, Water, Earth]
// Fire



void main(){
    // maps

    final pokemon = <String, dynamic>{
        "name": "Pikachu",
        "hp": 100,
        "isAlive": true,
        "abilities": <String>["Electric", "Thunder"],
        'sprites':<int, String>{
            1: "https://pokeapi.co/media/sprites/pokemon/other/official-artwork/4.png",
            2: "https://pokeapi.co/media/sprites/pokemon/other/official-artwork/4.png",
            3: "https://pokeapi.co/media/sprites/pokemon/other/official-artwork/4.png",
        }
    }

    print("""
        ${pokemon["name"]}
        ${pokemon["hp"]}
        ${pokemon["isAlive"]}
        ${pokemon["abilities"]}
        ${pokemon["abilities"][0]}
        ${pokemon["sprites"][1]}
    """);


}
//simula lo que saldra por consola
// Pikachu
// 100
// true
// [Electric, Thunder]
// Electric
// https://pokeapi.co/media/sprites/pokemon/other/official-artwork/4.png
// https://pokeapi.co/media/sprites/pokemon/other/official-artwork/4.png






void main(){
    final numbers = <int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 7, 8, 9, 10, 11, 12, 13, 14, 15];
    print(numbers);
    print('lenght: ${numbers.length}');
    print('first: ${numbers.first}');
    print('reversed: ${numbers.reversed}');

    final reversedNumbers = numbers.reversed;
    print('Iterable: $reversedNumbers');
    print('List: ${reversedNumbers.toList()}');
    print('Set: ${reversedNumbers.toSet()}');

    final numersGreaterThanFive = numbers.where((int number){
        return number > 5;
    })

    print('numbers greater than 5: $numersGreaterThanFive');
    print('numbers greater than 5: ${numersGreaterThanFive.toList()}');
    print('numbers greater than 5: ${numersGreaterThanFive.toSet()}');

}
//simula lo que saldra por consola

// [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 7, 8, 9, 10, 11, 12, 13, 14, 15]
// lenght: 19
// first: 1
// reversed: (15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
// Iterable: (15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
// List: [15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1]
// Set: {15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1}
// numbers greater than 5: (15, 14, 13, 12, 11, 10, 9, 8, 7, 6)
// numbers greater than 5: [15, 14, 13, 12, 11, 10, 9, 8, 7, 6]
// numbers greater than 5: {15, 14, 13, 12, 11, 10, 9, 8, 7, 6}






void main(){
    greetEveryone("John Doe");
    print(add(1, 2));
}
//simula lo que saldra por consola

greetEveryone(String name) => print("Hello $name");

int add(int a, int b) => a + b;

int addOpcional( int a, [int b = 0]) {
    //b??= 0;
    return a + b;
}



void main(){
    greetEveryone("John Doe");
    print(add(1, 2));

    print(greetPerson(name: "John Doe",));//truw
    print(greetPerson(name: "John Doe", message: "Hello"));//true

}
//simula lo que saldra por consola

greetEveryone(String name) => print("Hello $name");

int add(int a, int b) => a + b;

int addOpcional( int a, [int b = 0]) {
    //b??= 0;
    return a + b;
}

String greetPerson({ required String? name, String?  message ='hola'}){
    return "Hello $name, $message";
}