import 'package:flutter/material.dart';

class CounterFunctionScreen extends StatefulWidget {
   const CounterFunctionScreen({super.key});

  @override
  State<CounterFunctionScreen> createState()=> _CounterFunctionScreenState();
}

class _CounterFunctionScreenState extends State<CounterFunctionScreen>{

  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title:const  Text('Counter Function screen'),
        actions:[
          IconButton(
            onPressed: (){
              setState(() {
                counter = 0;
              });
            },
            icon: const  Icon(Icons.refresh_rounded),
          ),
        ]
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
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end ,
        children: [
          CustomButton(icon: Icons.exposure_plus_1, 
          onPressed: (){
            setState(() {
              counter++;
            });
          },),
          
          const SizedBox(height: 10),
          CustomButton(icon: Icons.refresh_outlined,
          onPressed: (){
            setState(() {
              counter = 0;
            });
          },),
          const SizedBox(height: 10),
          CustomButton(icon: Icons.exposure_minus_1,
          onPressed: (){
            setState(() {
              if(counter == 0) return;
              counter--;
            });
          },), 
        ],
      )
    );
  }
}

class CustomButton extends StatelessWidget {
  final IconData icon; 
  final VoidCallback? onPressed;//? dice que es opcional

  const CustomButton({
    super.key,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: const StadiumBorder(),
      onPressed: onPressed,
      child: Icon(icon),
    );
  }
}


























































































