import 'package:flutter/material.dart';

class ThemeEditorController extends ChangeNotifier {
  ThemeEditorController({ThemeData? initialTheme})
      : _theme = initialTheme ?? ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal);

  ThemeData _theme;

  ThemeData get theme => _theme;

  set theme(ThemeData value) {
    _theme = value;
    notifyListeners();
  }

  void update(ThemeData Function(ThemeData current) updater) {
    _theme = updater(_theme);
    notifyListeners();
  }

  void reset(ThemeData theme) {
    _theme = theme;
    notifyListeners();
  }
}
