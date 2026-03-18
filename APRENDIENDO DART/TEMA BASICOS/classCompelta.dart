void main(){
    final windPlant = WindPlant(InitialEnergy: 100);
    final nuclaerPlant = NuclaerPlant( energyLefth: 100);
    print('nuclear: ${nuclaerPlant}');

    print(windPlant.energyLefth);
    print(windPlant.type);
    print(windPlant);

    print('wind ${chargePhone(windPlant)}');
    print('wind ${chargePhone(nuclaerPlant)}');

}

double chargePhone (EnergyPlant plant){
    if(plant.energyLefth < 10){
        throw Exception("No hay suficiente energia");
    }
    return plant.energyLefth -10;
}



enum PlantType{
    Fire,
    Water,
    Earth
}

abstract class Shape{
    double energyLefth;
    final PlantType type;

    Shape({
        required this.energyLefth,
        required this.type
    });


    //pripiedad de la calse abstrapta
    void consumeEnergy(double amount);

}


//extiende solo un emtodo
//extends or implements
class WidnPlant extends Shape{

    WidnPlant({ required double InitialEnergy})
        :super(
            energyLefth: InitialEnergy,
            type: PlantType.Earth
        )

//sobrescribiendo
    @override
    void consumeEnergy(double amount){
        energyLefth -= amount;
        print("WindPlant: $energyLefth");
    }
        
}



//extiende elemenetos especidficos de la clase padre

class NuclaerPlant implements Shape{
    @override
    double energyLefth;
    @override
    PlantType type = PlantType.Water;
    NuclaerPlant({
        required this.energyLefth,
    }): 

    @override
    void consumeEnergy(double amount){
        energyLefth -= (amount * 0.5);
    }

}










