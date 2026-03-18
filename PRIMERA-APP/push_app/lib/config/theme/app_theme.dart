import 'package:flutter/material.dart';

class AppTheme {
  ThemeData getTheme()=> ThemeData(
        primarySwatch: Colors.red,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      );
}