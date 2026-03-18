mixin Animal{
}

abstract class Mamifero extends Animal{
}
abstract class Ave extends Animal{
}
abstract class Pez extends Animal{
}

abstract class Volador{
    void volar() => print("Volando");
}

abstract class Nadador{
    void nadar() => print("Nadando");
}

abstract class Terrestre{
    void caminar() => print("Caminando");
}

class Delfin extends Mamifero with Nadador{
}
class Murcielago extends Mamifero with Volador, Terrestre{
}
class Paloma extends Ave with Volador, Terrestre{
}

void main (){
    final delfin = Delfin();
    final murcielago = Murcielago();
    final paloma = Paloma();

    delfin.nadar();
    murcielago.volar();
    paloma.caminar();

    print(delfin);
    print(murcielago);
    print(paloma);
}