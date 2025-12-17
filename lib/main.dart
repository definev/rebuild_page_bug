import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rebuild Page Bug Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Rebuild Page Bug Examples'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Select a routing library to see the material bug demonstration:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 20),
            _ExampleCard(
              title: 'ZenRouter Example',
              description: 'Material bug demo using ZenRouter',
              onTap: () {
                // Note: Cannot dynamically load main() from different files
                // User needs to change the import in main.dart
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Switch to ZenRouter'),
                    content: const Text(
                      'To run this example:\n\n'
                      '1. Change main.dart import to:\n'
                      '   import \'rebuild_page_bug_main.dart\';\n\n'
                      '2. Or run:\n'
                      '   flutter run -t lib/rebuild_page_bug_main.dart',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _ExampleCard(
              title: 'GoRouter Example',
              description: 'Material bug demo using go_router',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Switch to GoRouter'),
                    content: const Text(
                      'To run this example:\n\n'
                      'Run:\n'
                      'flutter run -t lib/rebuild_page_bug_go_router_main.dart',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _ExampleCard(
              title: 'AutoRoute Example',
              description: 'Material bug demo using auto_route',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Switch to AutoRoute'),
                    content: const Text(
                      'To run this example:\n\n'
                      'Run:\n'
                      'flutter run -t lib/rebuild_page_bug_autoroute_main.dart',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _ExampleCard(
              title: 'Navigator 2.0 Example',
              description: 'Material bug demo using plain Navigator Page API',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Switch to Navigator 2.0'),
                    content: const Text(
                      'To run this example:\n\n'
                      'Run:\n'
                      'flutter run -t lib/rebuild_page_bug_navigator_main.dart',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;

  const _ExampleCard({
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 32),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SizedBox(
            width: 300,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
