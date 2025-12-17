import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rebuild_page_bug/flutter_scan.dart';

void main() {
  runApp(FlutterScan(child: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _routerDelegate = AppRouterDelegate();
  final _routeInformationParser = AppRouteInformationParser();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerDelegate: _routerDelegate,
      routeInformationParser: _routeInformationParser,
    );
  }
}

// Route configuration classes
abstract class AppRoute {
  String get path;
}

class TabARoute extends AppRoute {
  @override
  String get path => '/tab-a';
}

class TabBRoute extends AppRoute {
  @override
  String get path => '/tab-b';
}

class SettingsRoute extends AppRoute {
  @override
  String get path => '/settings';
}

// Route information parser
class AppRouteInformationParser extends RouteInformationParser<AppRoute> {
  @override
  Future<AppRoute> parseRouteInformation(
    RouteInformation routeInformation,
  ) async {
    final uri = routeInformation.uri;

    if (uri.path == '/settings') {
      return SettingsRoute();
    } else if (uri.path == '/tab-b') {
      return TabBRoute();
    }

    return TabARoute();
  }

  @override
  RouteInformation? restoreRouteInformation(AppRoute configuration) {
    return RouteInformation(uri: Uri.parse(configuration.path));
  }
}

// Router delegate
class AppRouterDelegate extends RouterDelegate<AppRoute>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<AppRoute> {
  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  int _selectedTabIndex = 0;
  bool _showSettings = false;

  int get selectedTabIndex => _selectedTabIndex;
  bool get showSettings => _showSettings;

  void selectTab(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  void pushSettings() {
    _showSettings = true;
    notifyListeners();
  }

  void popSettings() {
    _showSettings = false;
    notifyListeners();
  }

  @override
  AppRoute get currentConfiguration {
    if (_showSettings) {
      return SettingsRoute();
    }

    return _selectedTabIndex == 0 ? TabARoute() : TabBRoute();
  }

  @override
  Future<void> setNewRoutePath(AppRoute configuration) async {
    if (configuration is SettingsRoute) {
      _showSettings = true;
    } else {
      _showSettings = false;
      if (configuration is TabARoute) {
        _selectedTabIndex = 0;
      } else if (configuration is TabBRoute) {
        _selectedTabIndex = 1;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      pages: [
        // Home page with tabs
        CupertinoPage(
          key: const ValueKey('home'),
          child: HomeScreen(
            selectedTabIndex: _selectedTabIndex,
            onTabSelected: selectTab,
            onSettingsTapped: pushSettings,
          ),
        ),

        // Settings page (conditional)
        if (_showSettings)
          MaterialPage(
            key: const ValueKey('settings'),
            child: SettingsScreen(onBack: popSettings),
          ),
      ],
      onDidRemovePage: (page) {
        if (_showSettings && page.key == const ValueKey('settings')) {
          popSettings();
        }
      },
    );
  }
}

// Home screen with IndexedStack tabs
class HomeScreen extends StatelessWidget {
  final int selectedTabIndex;
  final Function(int) onTabSelected;
  final VoidCallback onSettingsTapped;

  const HomeScreen({
    super.key,
    required this.selectedTabIndex,
    required this.onTabSelected,
    required this.onSettingsTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home'), backgroundColor: Colors.blue),
      body: HomeLayoutScreen(
        selectedTabIndex: selectedTabIndex,
        onTabSelected: onTabSelected,
        onSettingsTapped: onSettingsTapped,
      ),
    );
  }
}

class HomeLayoutScreen extends StatelessWidget {
  final int selectedTabIndex;
  final Function(int) onTabSelected;
  final VoidCallback onSettingsTapped;

  const HomeLayoutScreen({
    super.key,
    required this.selectedTabIndex,
    required this.onTabSelected,
    required this.onSettingsTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cupertino Page & Material Page'),
        actions: [
          TextButton(
            onPressed: onSettingsTapped,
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
                      color: selectedTabIndex == 0 ? Colors.red : null,
                    ),
                  ),
                  onPressed: () => onTabSelected(0),
                ),
                TextButton(
                  child: Text(
                    'Tab B',
                    style: TextStyle(
                      color: selectedTabIndex == 1 ? Colors.red : null,
                    ),
                  ),
                  onPressed: () => onTabSelected(1),
                ),
              ],
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: selectedTabIndex,
              children: const [TabAScreen(), TabBScreen()],
            ),
          ),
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
  final VoidCallback onBack;

  const SettingsScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: TextButton(onPressed: onBack, child: const Text('Go back')),
      ),
    );
  }
}
