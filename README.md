# FlutterThemeEditor

A visual theme editor for Flutter with a live preview and export/import support. Designed as a Flutter package so you can embed it in any app or ship it as a standalone editor.

## Quick Start (copy‑paste)

### 1) Run the built‑in editor app

```dart
import 'package:flutter/material.dart';
import 'package:flutterthemeeditor/flutterthemeeditor.dart';

void main() {
  runApp(const FlutterThemeEditorApp());
}
```

### 2) Embed the editor in your own app

```dart
FlutterThemeEditor(
  initialTheme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
  onThemeChanged: (theme) {
    // Use the theme elsewhere in your app or persist it.
  },
)
```

### 3) Export or import a theme
Open the settings (FAB) and use **Export .feme** or **Import .feme**.

---

## What This Package Does

- **Editor** tab: edit a wide range of `ThemeData` values with color pickers and sliders.
- **View** tab: preview the theme on real widgets (buttons, inputs, chips, etc.).
- **Save themes locally** (Hive) with rename/delete and quick preview.
- **Export/import** using the `.feme` JSON format (versioned).

---

## Features

- Editor + View tabs with bottom navigation.
- Color picker for every color field.
- Live preview for common Material widgets.
- Local theme library (save, rename, delete, load).
- `.feme` import/export for sharing themes.

---

## Installation

Add the dependency in your `pubspec.yaml`:

```yaml
dependencies:
  flutterthemeeditor: ^0.0.1
```

Then run:

```bash
flutter pub get
```

---

## Usage

### Standalone editor app

```dart
void main() {
  runApp(const FlutterThemeEditorApp());
}
```

### Embedded editor

```dart
class MyEditorPage extends StatelessWidget {
  const MyEditorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterThemeEditor(
      initialTheme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      onThemeChanged: (theme) {
        // Apply or store the theme.
      },
    );
  }
}
```

---

## Theme Saving (Local Library)

The editor provides a local theme library using Hive (cross‑platform, including web).

- **Save current theme**: opens a name dialog and stores `.feme` JSON.
- **Saved themes**: list of stored themes with rename/delete and preview color.
- **Load**: tap a saved theme to apply it in the editor.

Storage is handled automatically; no extra setup required in most apps.

---

## `.feme` Format

Flutter has no built‑in theme serialization. This package uses a JSON‑based, versioned format.

- **Format**: `feme`
- **Version**: `2`

Example (short):

```json
{
  "format": "feme",
  "version": 2,
  "theme": {
    "useMaterial3": true,
    "brightness": "light",
    "colorScheme": {
      "primary": 4280391411,
      "onPrimary": 4294967295
    }
  }
}
```

You can also use the serializer directly:

```dart
final json = ThemeSerializer.toFeme(theme);
final restored = ThemeSerializer.fromFeme(json);
```

---

## What Is Editable Right Now

The editor covers these major areas:

- **Core**: brightness, visual density, scaffold background, Material 3 toggle.
- **ColorScheme**: full set of Material 3 colors.
- **Typography**: full `TextTheme` styles.
- **AppBar**, **Icons**, **Cards**, **Dividers**.
- **Buttons**: Elevated, Filled, Outlined, Text.
- **Inputs**: fill, border radius, border color.
- **Chips**, **Sliders**, **Switch/Checkbox/Radio**.
- **Tabs**.
- **SnackBar**, **Dialog**, **NavigationBar**, **Tooltip**.

If you need extra ThemeData sections, they can be added to both the editor UI and `.feme`.

---

## Platform Support

This package is pure Flutter and works on all platforms supported by Flutter:

- Android
- iOS (simulator & device)
- macOS
- Windows
- Linux
- Web

---

## Example App

There is a runnable example in `example/`:

```bash
cd example
flutter pub get
flutter run
```

---

## Notes & Nuances

- **Theme serialization**: `.feme` is versioned. Keep this in mind if you plan to store themes long‑term.
- **Saved themes**: stored locally with Hive. This data is device‑local and not synced automatically.
- **Flutter deprecations**: newer Flutter SDKs may show deprecation warnings. They do not break runtime behavior. If you need a warning‑free build, update the code to the latest APIs.

---

## License

MIT (see `LICENSE`).
