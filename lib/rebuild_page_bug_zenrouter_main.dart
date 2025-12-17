import 'dart:async';
import 'dart:math';

import 'package:rebuild_page_bug/flutter_scan.dart';
import 'package:flutter/material.dart';
import 'package:zenrouter/zenrouter.dart';

void main() {
  runApp(FlutterScan(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static final coordinator = AppCoordinator();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerDelegate: coordinator.routerDelegate,
      routeInformationParser: coordinator.routeInformationParser,
    );
  }
}

abstract class AppRoute extends RouteTarget with RouteUnique {}

class HomeRootLayout extends AppRoute with RouteLayout, RouteTransition {
  @override
  NavigationPath<AppRoute> resolvePath(covariant AppCoordinator coordinator) =>
      coordinator.homeStack;

  @override
  Widget build(AppCoordinator coordinator, BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home'), backgroundColor: Colors.blue),
      body: RouteLayout.buildPrimitivePath(
        NavigationPath,
        coordinator,
        coordinator.homeStack,
        this,
      ),
    );
  }

  @override
  StackTransition<T> transition<T extends RouteUnique>(
    AppCoordinator coordinator,
  ) => StackTransition.cupertino(
    Builder(builder: (context) => build(coordinator, context)),
  );
}

class HomeLayout extends AppRoute with RouteLayout {
  @override
  Type? get layout => HomeRootLayout;

  @override
  IndexedStackPath<AppRoute> resolvePath(AppCoordinator coordinator) =>
      coordinator.homeIndexed;

  @override
  Widget build(covariant AppCoordinator coordinator, BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cupertino Page & Material Page'),
        actions: [
          TextButton(
            onPressed: () => coordinator.push(Settings()),
            child: Text('Settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          ListenableBuilder(
            listenable: coordinator.homeIndexed,
            builder: (context, child) => ColoredBox(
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
                        color: coordinator.homeIndexed.activeIndex == 0
                            ? Colors.red
                            : null,
                      ),
                    ),
                    onPressed: () => coordinator.push(TabA()),
                  ),
                  TextButton(
                    child: Text(
                      'Tab B',
                      style: TextStyle(
                        color: coordinator.homeIndexed.activeIndex == 1
                            ? Colors.red
                            : null,
                      ),
                    ),
                    onPressed: () => coordinator.push(TabB()),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: RouteLayout.buildPrimitivePath(
              IndexedStackPath,
              coordinator,
              coordinator.homeIndexed,
              this,
            ),
          ),
        ],
      ),
    );
  }
}

class TabA extends AppRoute {
  @override
  Type? get layout => HomeLayout;

  @override
  Widget build(AppCoordinator coordinator, BuildContext context) {
    return Center(child: Text('Tab A'));
  }

  @override
  Uri toUri() => Uri.parse('/tab-a');
}

class TabB extends AppRoute {
  @override
  Type? get layout => HomeLayout;

  @override
  Widget build(AppCoordinator coordinator, BuildContext context) {
    return Center(child: Text('Tab B'));
  }

  @override
  Uri toUri() => Uri.parse('/tab-b');
}

class Settings extends AppRoute {
  @override
  Widget build(AppCoordinator coordinator, BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: TextButton(
          child: Text('Go back'),
          onPressed: () => coordinator.pop(),
        ),
      ),
    );
  }

  @override
  Uri toUri() => Uri.parse('/settings');
}

class AppCoordinator extends Coordinator<AppRoute> {
  late final homeStack = NavigationPath<AppRoute>.createWith(
    coordinator: this,
    label: 'home-root',
  );

  late final homeIndexed = IndexedStackPath<AppRoute>.createWith(
    coordinator: this,
    label: 'home',
    [TabA(), TabB()],
  );

  @override
  void defineLayout() {
    super.defineLayout();
    RouteLayout.defineLayout(HomeRootLayout, HomeRootLayout.new);
    RouteLayout.defineLayout(HomeLayout, HomeLayout.new);
  }

  @override
  DefaultTransitionStrategy get transitionStrategy =>
      DefaultTransitionStrategy.cupertino;

  @override
  FutureOr<AppRoute> parseRouteFromUri(Uri uri) {
    return switch (uri.pathSegments) {
      [] => TabA(),
      ['tab-a'] => TabA(),
      ['tab-b'] => TabB(),
      ['settings'] => Settings(),
      _ => throw UnimplementedError(),
    };
  }
}
