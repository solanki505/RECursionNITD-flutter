import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/neo_nav_bar.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.child});

  final Widget child;

  static const _tabs = <_TabItem>[
    _TabItem(label: 'Home', icon: Icons.home_rounded, route: '/home'),
    _TabItem(
      label: 'Contests',
      icon: Icons.emoji_events_rounded,
      route: '/contests',
    ),
    _TabItem(label: 'Events', icon: Icons.event_rounded, route: '/events'),
    _TabItem(
      label: 'Resources',
      icon: Icons.menu_book_rounded,
      route: '/resources',
    ),
    _TabItem(label: 'Profile', icon: Icons.person_rounded, route: '/profile'),
  ];

  int _locationToIndex(String location) {
    for (var i = 0; i < _tabs.length; i++) {
      if (location.startsWith(_tabs[i].route)) {
        return i;
      }
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final selectedIndex = _locationToIndex(location);

    return Scaffold(
      body: child,
      bottomNavigationBar: NeoNavBar(
        items: _tabs,
        currentIndex: selectedIndex,
        onTap: (index) => context.go(_tabs[index].route),
      ),
    );
  }
}

class _TabItem implements NeoNavItem {
  const _TabItem({
    required this.label,
    required this.icon,
    required this.route,
  });

  @override
  final String label;
  @override
  final IconData icon;
  final String route;
}
