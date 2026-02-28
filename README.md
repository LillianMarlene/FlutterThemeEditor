# FlutterThemeEditor

A visual theme editor for Flutter with a built-in preview surface. It ships as a Flutter package so it can be embedded into any app or launched as a standalone editor app.

## Features
- Bottom navigation with `Editor` and `View` tabs.
- Comprehensive controls for core `ThemeData`, `ColorScheme`, typography, buttons, inputs, cards, chips, sliders, tabs, and more.
- Export/import via a JSON-based `.feme` format.

## Usage

```dart
import 'package:flutter/material.dart';
import 'package:flutterthemeeditor/flutterthemeeditor.dart';

void main() {
  runApp(const FlutterThemeEditorApp());
}
```

To embed into an existing app:

```dart
FlutterThemeEditor(
  initialTheme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
  onThemeChanged: (theme) {
    // Persist or apply theme externally
  },
)
```

## Export format
Flutter does not provide a built-in theme serialization format. This package exports/imports themes in a JSON-based `.feme` format (versioned). You can copy it from the settings menu in the editor.
