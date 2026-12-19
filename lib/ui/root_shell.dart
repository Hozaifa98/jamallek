import 'package:flutter/material.dart';

import 'screens/all_recipes_screen.dart';
import 'screens/favourites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/settings_screen.dart';
import 'theme.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class ShellScope extends InheritedWidget {
  final VoidCallback openAllRecipes;

  const ShellScope({super.key, required this.openAllRecipes, required super.child});

  static ShellScope? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ShellScope>();

  @override
  bool updateShouldNotify(ShellScope oldWidget) => false;
}

class _RootShellState extends State<RootShell> {
  static const int _allRecipesIndex = 4;
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return ShellScope(
      openAllRecipes: () => setState(() => _index = _allRecipesIndex),
      child: Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          const HomeScreen(),
          const SearchScreen(),
          const FavouritesScreen(),
          const SettingsScreen(),
          AllRecipesScreen(onBack: () => setState(() => _index = 0)),
        ],
      ),
      bottomNavigationBar: Container(
        decoration:
            BoxDecoration(border: Border(top: BorderSide(color: p.line))),
        child: NavigationBar(
          selectedIndex: _index == _allRecipesIndex ? 0 : _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'الرئيسية'),
            NavigationDestination(
                icon: Icon(Icons.search),
                selectedIcon: Icon(Icons.search),
                label: 'بحث'),
            NavigationDestination(
                icon: Icon(Icons.favorite_border),
                selectedIcon: Icon(Icons.favorite),
                label: 'المفضلة'),
            NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: 'إعدادات'),
          ],
        ),
      ),
      ),
    );
  }
}
