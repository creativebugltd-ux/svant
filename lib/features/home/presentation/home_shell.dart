import 'package:flutter/material.dart';

import '../../../core/brand/svant_icons.dart';
import '../../aarti/presentation/aarti_list_screen.dart';
import '../../favorites/presentation/favorites_screen.dart';

/// The app's root: a two-tab shell (Library, Favourites). Bottom navigation
/// is where the daily-practice and calendar tabs will slot in next.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _tabs = [AartiListScreen(), FavoritesScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: SvantIcon(SvantIconData.book, size: 24),
            label: 'Library',
          ),
          NavigationDestination(
            icon: SvantIcon(SvantIconData.heart, size: 24),
            selectedIcon: SvantIcon(SvantIconData.heartFilled, size: 24),
            label: 'Favourites',
          ),
        ],
      ),
    );
  }
}
