import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
   const CounterScreen({super.key});

  @override
  State<CounterScreen> createState()=> _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen>{

  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title:const  Text('Counter screen'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          //usaremos ternarios para condicioniar click/clicks
          children: [
            Text(
              '$counter', 
              style: const TextStyle(fontSize: 160, fontWeight: FontWeight.w100 )
              ),
             Text('Click${counter == 1 ? '' : 's' }', style: TextStyle(fontSize: 20 )),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => {
          setState(() {
            counter++;
          }),
        },
        child: const Icon(Icons.plus_one),
      ),
    );
  }
}


























































































