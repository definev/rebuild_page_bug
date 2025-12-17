# Rebuild Page Bug Demo

This project demonstrates a Material framework bug related to page rebuilds when switching between tabs using different Flutter routing libraries.

## Overview

The bug manifests when mixing **CupertinoPage** and **MaterialPage** in navigation, causing unnecessary rebuilds of the indexed stack tabbar. This project includes identical examples using three different routing libraries to show that the issue is inherent to the Flutter framework, not specific to any routing solution.

## Examples Included

1. **ZenRouter** - `rebuild_page_bug_zenrouter_main.dart`
2. **GoRouter** - `rebuild_page_bug_go_router_main.dart`
3. **AutoRoute** - `rebuild_page_bug_autoroute_main.dart`
4. **Navigator 2.0** - `rebuild_page_bug_navigator_main.dart`

All examples use `FlutterScan` to visualize widget rebuilds, making the bug clearly visible.

## The Bug

Each example has two pages:
- **Home Page**: Contains an indexed stack (or shell route in other routing libraries) with a tabbar. Uses **CupertinoPage**.
- **Settings Page**: A regular page. Uses **MaterialPage**.

The bug behavior:
1. When pushing to the Settings page, the indexed stack tabbar in the Home page **rebuilds once**
2. When popping the Settings page, the tabbar **rebuilds again**
3. A colored box with a random color changes on every rebuild, making this visible
4. **This behavior does NOT occur** when both pages use the same page type (both Cupertino or both Material)

This demonstrates that mixing page types causes unnecessary rebuilds of parent widgets, which can cause performance issues and visual glitches in production apps.

## Running the Examples

### Method 1: Using Flutter Run with Target Flag

```bash
# Run ZenRouter example
flutter run -t lib/rebuild_page_bug_zenrouter_main.dart

# Run GoRouter example
flutter run -t lib/rebuild_page_bug_go_router_main.dart

# Run AutoRoute example
flutter run -t lib/rebuild_page_bug_autoroute_main.dart

# Run Navigator 2.0 example
flutter run -t lib/rebuild_page_bug_navigator_main.dart
```

### Method 2: Default Main

Run the default `main.dart` which provides a selection UI with instructions:

```bash
flutter run
```

## Project Structure

```
lib/
├── flutter_scan.dart                       # Widget rebuild visualizer
├── rebuild_page_bug_zenrouter_main.dart    # ZenRouter example
├── rebuild_page_bug_go_router_main.dart    # GoRouter example
├── rebuild_page_bug_autoroute_main.dart    # AutoRoute example
├── rebuild_page_bug_autoroute_main.gr.dart # AutoRoute generated code
└── rebuild_page_bug_navigator_main.dart    # Navigator 2.0 example
```

## Dependencies

- **zenrouter** - Local path dependency to `../packages/zenrouter`
- **go_router: ^17.0.1**
- **auto_route: ^11.0.0**
- **auto_route_generator: ^10.2.4** (dev dependency)
- **build_runner: ^2.4.0** (dev dependency)

## Rebuilding Generated Code

If you need to regenerate the AutoRoute code:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## What to Observe

When you run any example and switch between tabs:
- Watch for the colored box changing colors
- FlutterScan will show green rectangles around rebuilt widgets
- Notice that switching tabs causes unnecessary rebuilds of the entire page layout

## Purpose

This project serves as a minimal reproducible example to demonstrate the rebuild behavior across different routing solutions, helping to identify whether issues are routing-library-specific or framework-level.
