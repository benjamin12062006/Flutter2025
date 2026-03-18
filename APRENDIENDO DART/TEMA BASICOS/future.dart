void main(){
    print("inicio");

    httpGet("https://pokeapi.co/api/v2/pokemon/1")
        .then((value)=> {
            print(value);
        }).catchError((error) => {
            print("Error: $error")
        }).whenComplete(() => {
            print("Finalizado")
        });

    print("fin")
}

Future<String> httpGet(String url) async {
    return Future.delayed(
        Duration(seconds: 2),
        () => "Hola mundo"
    )
}