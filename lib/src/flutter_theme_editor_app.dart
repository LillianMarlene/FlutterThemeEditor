import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'controller/theme_editor_controller.dart';
import 'screens/editor_screen.dart';
import 'screens/preview_screen.dart';
import 'serialization/theme_serializer.dart';
import 'storage/theme_storage.dart';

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
  bool _saving = false;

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
                leading: const Icon(Icons.save_outlined),
                title: const Text('Save current theme'),
                subtitle: const Text('Store a local theme snapshot'),
                onTap: () {
                  Navigator.pop(context);
                  _showSaveDialog(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.collections_bookmark_outlined),
                title: const Text('Saved themes'),
                subtitle: const Text('Open a stored theme in the editor'),
                onTap: () {
                  Navigator.pop(context);
                  _showSavedThemes(context);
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

  void _showSaveDialog(BuildContext context) {
    final nameController = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Save current theme'),
          content: TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Theme name',
              hintText: 'My custom theme',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final name = nameController.text.trim();
                if (name.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter a theme name')),
                  );
                  return;
                }
                Navigator.pop(context);
                await _saveTheme(context, name);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _saveTheme(BuildContext context, String name) async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final json = ThemeSerializer.toFeme(_controller.theme);
      await ThemeStorage.saveTheme(name: name, json: json);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Theme \"$name\" saved')),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Save failed: ${error.toString()}')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showSavedThemes(BuildContext context) {
    Future<List<SavedTheme>> future = ThemeStorage.listThemes();
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            Future<void> reload() async {
              setState(() {
                future = ThemeStorage.listThemes();
              });
            }

            return FutureBuilder<List<SavedTheme>>(
              future: future,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const SizedBox(
                    height: 200,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final themes = snapshot.data ?? [];
                if (themes.isEmpty) {
                  return const SizedBox(
                    height: 200,
                    child: Center(child: Text('No saved themes yet')),
                  );
                }
                return ListView.separated(
                  shrinkWrap: true,
                  itemCount: themes.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final item = themes[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: _previewColor(item.json, Theme.of(context).colorScheme.primary),
                      ),
                      title: Text(item.name),
                      subtitle: Text(_formatDate(item.createdAt)),
                      onTap: () {
                        Navigator.pop(context);
                        _applySavedTheme(context, item);
                      },
                      trailing: PopupMenuButton<_SavedThemeAction>(
                        onSelected: (action) async {
                          if (action == _SavedThemeAction.rename) {
                            final renamed = await _showRenameDialog(context, item.name);
                            if (renamed == null) return;
                            await ThemeStorage.renameTheme(id: item.id, name: renamed);
                            await reload();
                          } else if (action == _SavedThemeAction.delete) {
                            final confirmed = await _confirmDelete(context, item.name);
                            if (!confirmed) return;
                            await ThemeStorage.deleteTheme(item.id);
                            await reload();
                          }
                        },
                        itemBuilder: (context) => const [
                          PopupMenuItem(
                            value: _SavedThemeAction.rename,
                            child: Text('Rename'),
                          ),
                          PopupMenuItem(
                            value: _SavedThemeAction.delete,
                            child: Text('Delete'),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  void _applySavedTheme(BuildContext context, SavedTheme item) {
    try {
      final theme = ThemeSerializer.fromFeme(item.json);
      _controller.reset(theme);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Theme \"${item.name}\" loaded')),
      );
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Load failed: ${error.toString()}')),
      );
    }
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

enum _SavedThemeAction { rename, delete }

Future<String?> _showRenameDialog(BuildContext context, String currentName) {
  final controller = TextEditingController(text: currentName);
  return showDialog<String>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Rename theme'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Theme name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isEmpty) return;
              Navigator.pop(context, name);
            },
            child: const Text('Save'),
          ),
        ],
      );
    },
  );
}

Future<bool> _confirmDelete(BuildContext context, String name) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Delete theme'),
        content: Text('Delete \"$name\"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
        ],
      );
    },
  );
  return result ?? false;
}

Color _previewColor(String json, Color fallback) {
  try {
    final decoded = jsonDecode(json);
    if (decoded is! Map<String, dynamic>) return fallback;
    final theme = decoded['theme'];
    if (theme is! Map) return fallback;
    final scheme = theme['colorScheme'];
    if (scheme is! Map) return fallback;
    final primary = scheme['primary'];
    if (primary is int) return Color(primary);
  } catch (_) {}
  return fallback;
}

String _formatDate(DateTime value) {
  final local = value.toLocal();
  final date = '${local.year.toString().padLeft(4, '0')}-'
      '${local.month.toString().padLeft(2, '0')}-'
      '${local.day.toString().padLeft(2, '0')}';
  final time = '${local.hour.toString().padLeft(2, '0')}:'
      '${local.minute.toString().padLeft(2, '0')}';
  return '$date $time';
}

ThemeData _defaultTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00897B)),
  );
}
