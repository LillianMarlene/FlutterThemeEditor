import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterthemeeditor/flutterthemeeditor.dart';

void main() {
  test('exports and imports .feme themes', () {
    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
    );

    final raw = ThemeSerializer.toFeme(theme);
    final parsed = ThemeSerializer.fromFeme(raw);

    expect(parsed.colorScheme.primary, theme.colorScheme.primary);
    expect(parsed.useMaterial3, theme.useMaterial3);
  });
}
