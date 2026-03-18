void main(){
    // final welvering = Hero ( "Welvering", "Fire");
    final Hero welvering = Hero(
        name: "Welvering",
        power: "Fire"
    );
    final Hero welvering2 = Hero(
        name: "Welvering"
    );

    print("""
        ${welvering}
        ${welvering.name}
        ${welvering.power}
    """);



}

class Hero{
    String? name;
    String? power;

//     Hero( String name , String power){
//         this.name = name;
//         this.power = power;
//     }

    // Hero( String Pname , String Ppower)
    //     : name = Pname,
    //         power = Ppower;

    Hero({
        required this.name,
        // required this.power
        this.power = "Fire"
    })

    @override
    String toString() {
        return "Hero: $name, Power: $power";
    }

}


















void main(){
    final Map<String, dynamic> rawJson = {
        "name": "Ironman",
        "power": "Fire",
        "isAlive": true
    };
    final ironman = Hero.fromJson(rawJson);

    print("""
        ${ironman}
        ${ironman.name}
        ${ironman.power}
        ${ironman.isAlive}
    """);

}

class Hero{
    String? name;
    String? power;
    bool? isAlive;

    Hero({
        required this.name,
        required this.power
        required this.isAlive
    })
    Hero.fromJson(Map<String, dynamic> json)
        : name = json["name"] ?? 'No name',
            power = json["power"] ?? 'No power',
            isAlive = json["isAlive"] ?? false;
          
          

    @override
    String toString() {
        return "Hero: $name, Power: $power, isAlive: $isAlive";
    }
    

}

//simluando la consola

// Ironman
// No power
// true
// Hero: Ironman, Power: No power, isAlive: true
// Hero: Ironman, Power: No power, isAlive: true
// Ironman
// No power
// true








void main(){

    final mySquare = Square(side: 10);

    mySquare.side = -5;

    print(mySquare.area);


}

class Square{

    double? _side;

    Square({
        required double side
    }): 
        assert(side > 0, "side must be greater than 0"),
        _side = side


    double get area{
        return _side! * _side!;
    }

    double calculateArea(){
        return side! * side!;
    }

    set side(double value){
        print("setting side");
        if (value<0)throw Exception("side must be greater than 0");
        _side = value;
    }


}

//simluando la consola
// 10





