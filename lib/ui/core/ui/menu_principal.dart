import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: navigationShell,
    bottomNavigationBar: NavigationBar(
      selectedIndex: navigationShell.currentIndex,
      onDestinationSelected: (index) => navigationShell.goBranch(
        index,
        initialLocation: index == navigationShell.currentIndex,
      ),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.photo_library_outlined),
          label: 'Plantillas',
        ),
        NavigationDestination(icon: Icon(Icons.public), label: 'Muro'),
        NavigationDestination(
          icon: Icon(Icons.collections_bookmark_outlined),
          label: 'Mis memes',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined),
          label: 'Ajustes',
        ),
      ],
    ),
  );
}
