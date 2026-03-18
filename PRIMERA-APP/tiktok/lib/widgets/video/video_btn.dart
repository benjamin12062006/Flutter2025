import 'package:flutter/material.dart';
import 'package:tiktok/domain/entities/video_post.dart';
import 'package:tiktok/config/helpers/human_formats.dart';
import 'package:animate_do/animate_do.dart'; // Importar animate_do

class VideoButton extends StatelessWidget {
  final VideoPost videoButtons; // Solo recibe esta variable

  const VideoButton({
    super.key,
    required this.videoButtons,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _CustomIconButton(
          value: videoButtons.likes, // Número de likes
          icon: Icons.favorite, // Ícono de corazón
          iconColor: Colors.red, // Color rojo
        ),
        _CustomIconButton(
          value: videoButtons.views, // Número de vistas
          icon: Icons.remove_red_eye, // Ícono de ojitos
          iconColor: Colors.white, // Color blanco
        ),
        SpinPerfect(
          infinite: true,
          duration: const Duration(seconds: 3),
          child: _CustomIconButton(
            value: 0, // Valor fijo en 0
            icon: Icons.loop, // Ícono de loop
            iconColor: Colors.blue, // Color azul
          ),
        ),
      ],
    );
  }
}

// Clase privada para un botón de ícono personalizado
class _CustomIconButton extends StatelessWidget {
  final int value; // Valor asociado al botón
  final IconData icon; // Ícono del botón
  final Color? color; // Color del ícono

  const _CustomIconButton({
    required this.value,
    required this.icon,
    Color? iconColor,
  }) : color = iconColor ?? Colors.white; // Color por defecto si no se proporciona

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(
            icon,
            color: color,
          ),
          onPressed: () {
            // Acción al presionar el botón
          },
        ),
        if(value>0)
        Text(
          HumanFormats.humanReadableNumber(value.toDouble()), // Formatear el valor
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
