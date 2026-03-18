
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithNavigation extends StatelessWidget {

  final StatefulNavigationShell navigationShell;
  const ScaffoldWithNavigation({super.key, required this.navigationShell});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell, // El contenido dinámico
      bottomNavigationBar: BottomNavigationBar( // ← Tu CustomBottomNavigationBar pero funcional
        currentIndex: navigationShell.currentIndex, // Indice actual
        onTap: (index) { // Al tocar un item
          navigationShell.goBranch(index); // Navegamos a la rama seleccionada
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_max), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: 'Favorites'),
        ],

      ),

    );
  }
}