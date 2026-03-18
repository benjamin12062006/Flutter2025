import 'package:flutter/material.dart';

class GradienteVideo extends StatelessWidget {
  final List<Color> colors;
  final List<double> stops;

  const GradienteVideo({
    super.key,
    this.colors = const [
      Colors.transparent,
      Colors.black54,
    ],
    this.stops = const [0.0, 1.0],
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: colors,
            stops: stops,
          ),
        ),
      ),
    );
  }
}
