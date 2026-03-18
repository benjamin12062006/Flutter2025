import 'package:flutter/material.dart';

class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({super.key});


  Stream<String> getLoadingMessages(){
    final messages = <String>[
      'Cargando...',
      'Por favor espera',
      'Estamos trabajando en ello',
      'Casi listo...',
      'Preparando todo para ti',
      'Un momento por favor',
      'Gracias por tu paciencia',
    ];
    return Stream.periodic(const Duration(milliseconds: 1500), (step) {
      return messages[step];//cargando mensajes de forma ciclica
    }).take(messages.length);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Espera un momento por favor'),
          const SizedBox(height: 20), 
          const CircularProgressIndicator(strokeWidth: 2),
          const SizedBox(height: 20), 

          StreamBuilder( // escuchar los mensajes
            stream: getLoadingMessages(),
            builder: (context, snapshot) {
              if( !snapshot.hasData) return const Text('Cargando...');
              return Text(snapshot.data!);
            },
          )
        ],
      ),
    );
  }
}