import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'controller/theme_editor_controller.dart';
import 'screens/editor_screen.dart';
import 'screens/preview_screen.dart';
import 'serialization/theme_serializer.dart';

class FlutterThemeEditorApp extends StatefulWidget {
  const FlutterThemeEditorApp({
    super.key,
    this.title = 'Flutter Theme Editor',
    this.controller,
    this.initialTheme,
  });

  final String title;
  final ThemeEditorController? controller;
  final ThemeData? initialTheme;

  @override
  State<FlutterThemeEditorApp> createState() => _FlutterThemeEditorAppState();
}

class _FlutterThemeEditorAppState extends State<FlutterThemeEditorApp> {
  late final ThemeEditorController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? ThemeEditorController(initialTheme: widget.initialTheme);
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: widget.title,
          theme: _controller.theme,
          home: FlutterThemeEditor(
            controller: _controller,
            title: widget.title,
          ),
        );
      },
    );
  }
}

class FlutterThemeEditor extends StatefulWidget {
  const FlutterThemeEditor({
    super.key,
    this.controller,
    this.initialTheme,
    this.onThemeChanged,
    this.title = 'Flutter Theme Editor',
  });

  final ThemeEditorController? controller;
  final ThemeData? initialTheme;
  final ValueChanged<ThemeData>? onThemeChanged;
  final String title;

  @override
  State<FlutterThemeEditor> createState() => _FlutterThemeEditorState();
}

class _FlutterThemeEditorState extends State<FlutterThemeEditor> {
  late final ThemeEditorController _controller;
  late final bool _ownsController;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? ThemeEditorController(initialTheme: widget.initialTheme);
    _controller.addListener(_handleThemeChange);
  }

  @override
  void dispose() {
    _controller.removeListener(_handleThemeChange);
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _handleThemeChange() {
    widget.onThemeChanged?.call(_controller.theme);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Theme(
          data: _controller.theme,
          child: Scaffold(
            appBar: AppBar(title: Text(widget.title)),
            body: IndexedStack(
              index: _index,
              children: [
                EditorScreen(controller: _controller),
                const PreviewScreen(),
              ],
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => _showSettings(context),
              child: const Icon(Icons.settings),
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: (value) => setState(() => _index = value),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.edit_outlined), label: 'Editor'),
                NavigationDestination(icon: Icon(Icons.visibility_outlined), label: 'View'),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSettings(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.upload_outlined),
                title: const Text('Export .feme'),
                subtitle: const Text('Copy or view the theme JSON'),
                onTap: () {
                  Navigator.pop(context);
                  _showExportDialog(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.download_outlined),
                title: const Text('Import .feme'),
                subtitle: const Text('Paste a theme JSON to apply'),
                onTap: () {
                  Navigator.pop(context);
                  _showImportDialog(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.restore),
                title: const Text('Reset to default'),
                subtitle: const Text('Restore the example theme'),
                onTap: () {
                  Navigator.pop(context);
                  _controller.reset(_defaultTheme());
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showExportDialog(BuildContext context) {
    final json = ThemeSerializer.toFeme(_controller.theme);
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Theme export (.feme)'),
          content: SizedBox(
            width: 480,
            child: SingleChildScrollView(
              child: SelectableText(json),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            FilledButton(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: json));
                if (!context.mounted) return;
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Theme copied to clipboard')), 
                );
              },
              child: const Text('Copy'),
            ),
          ],
        );
      },
    );
  }

  void _showImportDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Import .feme'),
          content: SizedBox(
            width: 520,
            child: TextField(
              controller: controller,
              maxLines: 12,
              decoration: const InputDecoration(
                hintText: 'Paste .feme JSON here',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                try {
                  final theme = ThemeSerializer.fromFeme(controller.text);
                  _controller.reset(theme);
                  Navigator.pop(context);
                } catch (error) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Import failed: ${error.toString()}')),
                  );
                }
              },
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );
  }
}

ThemeData _defaultTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00897B)),
  );
}
