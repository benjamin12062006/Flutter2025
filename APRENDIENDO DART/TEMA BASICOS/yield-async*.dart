void main(){
    emitNumbers()
        .listen((number) => print("Number: $number"))
        .onDone(() => print("Done emitting numbers"))
        .onError((error) => print("Error: $error"));
}

Stream<int> emitNumbers() async*{
   final valoresToemeit = <int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

   for (int i in valoresToemeit){
         await Future.delayed(const Duration(seconds: 1));
         yield i
   }
}
