import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:rebuild_page_bug/flutter_scan.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(FlutterScan(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: router);
  }
}

// StatefulShellRoute with IndexedStack for tabs
final router = GoRouter(
  initialLocation: '/tab-a',
  routes: [
    StatefulShellRoute.indexedStack(
      pageBuilder: (context, state, navigationShell) => CupertinoPage(
        child: HomeRootLayout(navigationShell: navigationShell),
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/tab-a',
              builder: (context, state) => const TabAScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/tab-b',
              builder: (context, state) => const TabBScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);

class HomeRootLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const HomeRootLayout({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home'), backgroundColor: Colors.blue),
      body: HomeLayout(navigationShell: navigationShell),
    );
  }
}

class HomeLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const HomeLayout({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cupertino Page & Material Page'),
        actions: [
          TextButton(
            onPressed: () => context.push('/settings'),
            child: const Text('Settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          // This ColoredBox regenerates with random colors, causing the flicker bug
          ColoredBox(
            color: Colors
                .primaries[Random().nextInt(Colors.primaries.length)]
                .shade100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 12,
              children: [
                TextButton(
                  child: Text(
                    'Tab A',
                    style: TextStyle(
                      color: navigationShell.currentIndex == 0
                          ? Colors.red
                          : null,
                    ),
                  ),
                  onPressed: () => navigationShell.goBranch(0),
                ),
                TextButton(
                  child: Text(
                    'Tab B',
                    style: TextStyle(
                      color: navigationShell.currentIndex == 1
                          ? Colors.red
                          : null,
                    ),
                  ),
                  onPressed: () => navigationShell.goBranch(1),
                ),
              ],
            ),
          ),
          Expanded(child: navigationShell),
        ],
      ),
    );
  }
}

class TabAScreen extends StatelessWidget {
  const TabAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Tab A'));
  }
}

class TabBScreen extends StatelessWidget {
  const TabBScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Tab B'));
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: TextButton(
          child: const Text('Go back'),
          onPressed: () => context.pop(),
        ),
      ),
    );
  }
}
