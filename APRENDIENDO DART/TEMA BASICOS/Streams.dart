void main(){
    print("Hello, World!");

    emitNumbers()
        .listen((number) => print("Number: $number"))
        .onDone(() => print("Done emitting numbers"))
        .onError((error) => print("Error: $error"));
}

Stream<int> emitNumbers(){
   return Stream.periodic(const Duration(seconds: 1), (int count) => count)
        .take(10)
        .listen((number) => print(number));
}
