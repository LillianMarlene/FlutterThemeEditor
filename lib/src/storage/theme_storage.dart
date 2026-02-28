import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ThemeStorage {
  ThemeStorage._();

  static const String _boxName = 'feme_themes';
  static bool _initialized = false;

  static Future<void> ensureInitialized() async {
    if (_initialized) return;
    WidgetsFlutterBinding.ensureInitialized();
    await Hive.initFlutter();
    _initialized = true;
  }

  static Future<Box<Map>> _openBox() async {
    await ensureInitialized();
    return Hive.openBox<Map>(_boxName);
  }

  static Future<void> saveTheme({
    required String name,
    required String json,
  }) async {
    final box = await _openBox();
    final createdAt = DateTime.now().toIso8601String();
    final id = '${createdAt}_${name.replaceAll(' ', '_')}';
    await box.put(id, {
      'name': name,
      'json': json,
      'createdAt': createdAt,
    });
  }

  static Future<void> renameTheme({
    required String id,
    required String name,
  }) async {
    final box = await _openBox();
    final existing = box.get(id);
    if (existing is! Map) return;
    final data = existing.cast<String, dynamic>();
    data['name'] = name;
    await box.put(id, data);
  }

  static Future<List<SavedTheme>> listThemes() async {
    final box = await _openBox();
    final entries = <SavedTheme>[];
    for (final entry in box.toMap().entries) {
      final value = entry.value;
      if (value is! Map) continue;
      final data = value.cast<String, dynamic>();
      final name = (data['name'] as String?)?.trim();
      final json = data['json'] as String?;
      if (name == null || name.isEmpty || json == null || json.isEmpty) continue;
      final createdAtRaw = data['createdAt'] as String?;
      final createdAt = DateTime.tryParse(createdAtRaw ?? '') ?? DateTime.fromMillisecondsSinceEpoch(0);
      entries.add(SavedTheme(id: entry.key.toString(), name: name, json: json, createdAt: createdAt));
    }
    entries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return entries;
  }

  static Future<void> deleteTheme(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }
}

class SavedTheme {
  const SavedTheme({
    required this.id,
    required this.name,
    required this.json,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String json;
  final DateTime createdAt;
}
