import 'package:flutter/material.dart';
import 'package:iosapp/domain/entities/message.dart';

class HisMessageBubble extends StatelessWidget {
  final Message message;
  
  const HisMessageBubble({
    super.key,
    required this.message,

    });

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: colors.secondary, borderRadius: BorderRadius.circular(20),            
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              message.text,
              style: TextStyle(
                color: Colors.white,                
            )),
          ),
        ),
        const SizedBox(height: 10),
        _ImageBubble(imageUrl: message.imageUrl),
        const SizedBox(height: 10),
      ],

    );
  }
}

class _ImageBubble extends StatelessWidget {
  final String? imageUrl;
  const _ImageBubble({
    this.imageUrl,
  });
  
  @override
  Widget build(BuildContext context) {
    if (imageUrl == null) return const SizedBox();
    
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        imageUrl!,
        width: 200,
        height: 150,
        fit: BoxFit.cover,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          // Si ya cargó o viene de cache, muestra la imagen
          if (wasSynchronouslyLoaded || frame != null) return child;
          // Placeholder mientras llega el primer frame
          return Container(
            width: 200,
            height: 150,
            alignment: Alignment.center,
            color: Theme.of(context).colorScheme.surface,
            child: Text(
              'Cargando imagen...',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
          );
        },
      ),
    );
  }
}




































