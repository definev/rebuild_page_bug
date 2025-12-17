import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:rebuild_page_bug/flutter_scan.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// Run: dart run build_runner build to generate the router code
// This will create rebuild_page_bug_autoroute_main.gr.dart

part 'rebuild_page_bug_autoroute_main.gr.dart';

void main() {
  runApp(FlutterScan(child: MyApp()));
}

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    CustomRoute(
      page: HomeRootRoute.page,
      path: '/',
      initial: true,
      customRouteBuilder: <T>(context, child, page) =>
          CupertinoPageRoute(settings: page, builder: (context) => child),
      children: [
        AutoRoute(
          page: HomeLayoutRoute.page,
          path: '',
          initial: true,
          children: [
            AutoRoute(page: TabARoute.page, path: 'tab-a', initial: true),
            AutoRoute(page: TabBRoute.page, path: 'tab-b'),
          ],
        ),
      ],
    ),
    AutoRoute(page: SettingsRoute.page, path: '/settings'),
  ];
}

class MyApp extends StatelessWidget {
  final _appRouter = AppRouter();

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: _appRouter.config());
  }
}

@RoutePage()
class HomeRootScreen extends StatelessWidget {
  const HomeRootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home'), backgroundColor: Colors.blue),
      body: const AutoRouter(),
    );
  }
}

@RoutePage()
class HomeLayoutScreen extends StatelessWidget {
  const HomeLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [TabARoute(), TabBRoute()],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Cupertino Page & Material Page'),
            actions: [
              TextButton(
                onPressed: () => context.router.push(const SettingsRoute()),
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
                          color: tabsRouter.activeIndex == 0
                              ? Colors.red
                              : null,
                        ),
                      ),
                      onPressed: () => tabsRouter.setActiveIndex(0),
                    ),
                    TextButton(
                      child: Text(
                        'Tab B',
                        style: TextStyle(
                          color: tabsRouter.activeIndex == 1
                              ? Colors.red
                              : null,
                        ),
                      ),
                      onPressed: () => tabsRouter.setActiveIndex(1),
                    ),
                  ],
                ),
              ),
              Expanded(child: child),
            ],
          ),
        );
      },
    );
  }
}

@RoutePage()
class TabAScreen extends StatelessWidget {
  const TabAScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Tab A'));
  }
}

@RoutePage()
class TabBScreen extends StatelessWidget {
  const TabBScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Tab B'));
  }
}

@RoutePage()
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: TextButton(
          child: const Text('Go back'),
          onPressed: () => context.router.maybePop(),
        ),
      ),
    );
  }
}
