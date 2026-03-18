void main(){
    print("inicio");

    try{
        final value = await httpGet("https://pokeapi.co/api/v2/pokemon/1")
        print(value); 
    }on Exception catch(e){
        print("Error: $e");
    }on Error catch(e){
        print("Error: $e");
    }on String catch(e){
        print("Error: $e");
    }on int catch(e){
        print("Error: $e");
    }on bool catch(e){
        print("Error: $e");
    }on List catch(e){
        print("Error: $e");
    }on Map catch(e){
        print("Error: $e");
    }on Set catch(e){
        print("Error: $e");
    }on double catch(e){
        print("Error: $e");
    }on num catch(e){
        print("Error: $e");
    }on StringBuffer catch(e){
        print("Error: $e");
    }on StringSink catch(e){
        print("Error: $e");
    }catch(e){
        print("Error: $e");
    }finally{
        print("Finalizado");
    }

    print("fin")
}

Future<String> httpGet(String url) async {

    await Future.delayed(
        Duration(seconds: 2),
        () => "Hola mundo"
    )

    throw Exception("Error de red");
    throw Error();
    throw String();
    throw int();
    throw bool();
    throw List();
    throw Map();
    throw Set();
    throw double();
    throw num();
    throw StringBuffer();
    throw StringSink();
    
}