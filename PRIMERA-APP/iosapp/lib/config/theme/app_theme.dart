import 'package:flutter/material.dart';


const Color _customColor = Color(0xFF4A148C); // Purple color


const List<Color> _colors =[
  _customColor,
  Colors.red,
  Colors.green,
  Colors.blue,
  Colors.yellow,
  Colors.orange,
  Colors.pink,
  Colors.teal,
];



class AppTheme {

  final int selectedColorIndex;

  // AppTheme(this.selectedColorIndex);
  AppTheme({this.selectedColorIndex = 0})
    : assert(selectedColorIndex >= 0 && selectedColorIndex < _colors.length -1,
      'Los colores elegidos deben estar entre 0 and ${_colors.length - 1}' );
  Brightness _getBrightness(){
    switch(selectedColorIndex){
      case 0: // _customColor (purple)
        return Brightness.dark;
      case 1: // Colors.red
        return Brightness.light;
      case 2: // Colors.green
        return Brightness.light;
      case 3: // Colors.blue
        return Brightness.dark;
      case 4: // Colors.yellow
        return Brightness.dark;
      case 5: // Colors.orange
        return Brightness.light;
      case 6: // Colors.pink
        return Brightness.light;
      case 7: // Colors.teal
        return Brightness.light;
      default:
        return Brightness.light;
    }
  }

  ThemeData theme(){
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colors[selectedColorIndex],
      brightness: _getBrightness(),
    );
  }

}
