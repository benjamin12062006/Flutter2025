import 'package:flutter/material.dart';
import 'package:iosapp/presentation/screens/counter/counter_fuctions_screen.dart';
// import 'package:iosapp/presentation/screens/counter/counter_screen.dart';

void main(){
  runApp(const Myapp());
}

class Myapp extends StatelessWidget{
  const Myapp({super.key});
  
  @override 
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
      ),
      home: const CounterFunctionScreen(),
      
    ); 
  }
}