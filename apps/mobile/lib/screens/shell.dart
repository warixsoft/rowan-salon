import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rowan/theme.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        backgroundColor: blush,
        indicatorColor: rose.withOpacity(0.2),
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: navigationShell.goBranch,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Menu'),
          NavigationDestination(icon: Icon(Icons.content_cut), label: 'Chair'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'You'),
        ],
      ),
    );
  }
}
