import 'dart:convert';

import 'package:flutter/material.dart';

class ThemeSerializer {
  ThemeSerializer._();

  static const String format = 'feme';
  static const int version = 1;

  static String toFeme(ThemeData theme) => const JsonEncoder.withIndent('  ').convert(toMap(theme));

  static ThemeData fromFeme(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid .feme document');
    }
    return fromMap(decoded);
  }

  static Map<String, dynamic> toMap(ThemeData theme) {
    return {
      'format': format,
      'version': version,
      'theme': {
        'useMaterial3': theme.useMaterial3,
        'brightness': theme.brightness.name,
        'visualDensity': _encodeVisualDensity(theme.visualDensity),
        'fontFamily': theme.fontFamily,
        'scaffoldBackgroundColor': _colorToInt(theme.scaffoldBackgroundColor),
        'colorScheme': _colorSchemeToMap(theme.colorScheme),
        'appBarTheme': _appBarThemeToMap(theme.appBarTheme),
        'textTheme': _textThemeToMap(theme.textTheme),
        'iconTheme': _iconThemeToMap(theme.iconTheme),
        'cardTheme': _cardThemeToMap(theme.cardTheme),
        'dividerTheme': _dividerThemeToMap(theme.dividerTheme),
        'inputDecorationTheme': _inputDecorationThemeToMap(theme.inputDecorationTheme),
        'buttons': _buttonsToMap(theme),
        'chipTheme': _chipThemeToMap(theme.chipTheme),
        'sliderTheme': _sliderThemeToMap(theme.sliderTheme),
        'switchTheme': _switchThemeToMap(theme.switchTheme),
        'checkboxTheme': _checkboxThemeToMap(theme.checkboxTheme),
        'radioTheme': _radioThemeToMap(theme.radioTheme),
        'tabBarTheme': _tabBarThemeToMap(theme.tabBarTheme),
      },
    };
  }

  static ThemeData fromMap(Map<String, dynamic> map) {
    if (map['format'] != format) {
      throw const FormatException('Unsupported theme format');
    }

    final themeMap = (map['theme'] as Map?)?.cast<String, dynamic>() ?? <String, dynamic>{};
    final brightness = _decodeBrightness(themeMap['brightness'] as String?);
    final useMaterial3 = themeMap['useMaterial3'] as bool? ?? true;
    final colorScheme = _colorSchemeFromMap(themeMap['colorScheme'] as Map?, brightness);

    ThemeData theme = ThemeData(
      useMaterial3: useMaterial3,
      brightness: brightness,
      colorScheme: colorScheme,
    );

    final fontFamily = themeMap['fontFamily'] as String?;
    if (fontFamily != null && fontFamily.trim().isNotEmpty) {
      theme = theme.copyWith(fontFamily: fontFamily.trim());
    }

    final scaffoldBackgroundColor = _colorFromInt(themeMap['scaffoldBackgroundColor']);
    if (scaffoldBackgroundColor != null) {
      theme = theme.copyWith(scaffoldBackgroundColor: scaffoldBackgroundColor);
    }

    theme = theme.copyWith(
      visualDensity: _decodeVisualDensity(themeMap['visualDensity'] as String?),
      appBarTheme: _appBarThemeFromMap(themeMap['appBarTheme'] as Map?),
      textTheme: _textThemeFromMap(themeMap['textTheme'] as Map?),
      iconTheme: _iconThemeFromMap(themeMap['iconTheme'] as Map?),
      cardTheme: _cardThemeFromMap(themeMap['cardTheme'] as Map?),
      dividerTheme: _dividerThemeFromMap(themeMap['dividerTheme'] as Map?),
      inputDecorationTheme: _inputDecorationThemeFromMap(themeMap['inputDecorationTheme'] as Map?),
      elevatedButtonTheme: _elevatedButtonThemeFromMap(themeMap['buttons'] as Map?),
      filledButtonTheme: _filledButtonThemeFromMap(themeMap['buttons'] as Map?),
      outlinedButtonTheme: _outlinedButtonThemeFromMap(themeMap['buttons'] as Map?),
      textButtonTheme: _textButtonThemeFromMap(themeMap['buttons'] as Map?),
      chipTheme: _chipThemeFromMap(themeMap['chipTheme'] as Map?),
      sliderTheme: _sliderThemeFromMap(themeMap['sliderTheme'] as Map?),
      switchTheme: _switchThemeFromMap(themeMap['switchTheme'] as Map?),
      checkboxTheme: _checkboxThemeFromMap(themeMap['checkboxTheme'] as Map?),
      radioTheme: _radioThemeFromMap(themeMap['radioTheme'] as Map?),
      tabBarTheme: _tabBarThemeFromMap(themeMap['tabBarTheme'] as Map?),
    );

    return theme;
  }

  static String _encodeVisualDensity(VisualDensity density) {
    if (density == VisualDensity.compact) return 'compact';
    if (density == VisualDensity.comfortable) return 'comfortable';
    return 'standard';
  }

  static VisualDensity _decodeVisualDensity(String? value) {
    switch (value) {
      case 'compact':
        return VisualDensity.compact;
      case 'comfortable':
        return VisualDensity.comfortable;
      default:
        return VisualDensity.standard;
    }
  }

  static Brightness _decodeBrightness(String? value) {
    return value == 'dark' ? Brightness.dark : Brightness.light;
  }

  static int _colorToInt(Color color) => color.value;

  static Color? _colorFromInt(Object? value) {
    if (value is int) return Color(value);
    return null;
  }

  static Map<String, dynamic> _colorSchemeToMap(ColorScheme scheme) {
    return {
      'primary': _colorToInt(scheme.primary),
      'onPrimary': _colorToInt(scheme.onPrimary),
      'primaryContainer': _colorToInt(scheme.primaryContainer),
      'onPrimaryContainer': _colorToInt(scheme.onPrimaryContainer),
      'secondary': _colorToInt(scheme.secondary),
      'onSecondary': _colorToInt(scheme.onSecondary),
      'secondaryContainer': _colorToInt(scheme.secondaryContainer),
      'onSecondaryContainer': _colorToInt(scheme.onSecondaryContainer),
      'tertiary': _colorToInt(scheme.tertiary),
      'onTertiary': _colorToInt(scheme.onTertiary),
      'tertiaryContainer': _colorToInt(scheme.tertiaryContainer),
      'onTertiaryContainer': _colorToInt(scheme.onTertiaryContainer),
      'error': _colorToInt(scheme.error),
      'onError': _colorToInt(scheme.onError),
      'errorContainer': _colorToInt(scheme.errorContainer),
      'onErrorContainer': _colorToInt(scheme.onErrorContainer),
      'background': _colorToInt(scheme.background),
      'onBackground': _colorToInt(scheme.onBackground),
      'surface': _colorToInt(scheme.surface),
      'onSurface': _colorToInt(scheme.onSurface),
      'surfaceVariant': _colorToInt(scheme.surfaceVariant),
      'onSurfaceVariant': _colorToInt(scheme.onSurfaceVariant),
      'outline': _colorToInt(scheme.outline),
      'outlineVariant': _colorToInt(scheme.outlineVariant),
      'shadow': _colorToInt(scheme.shadow),
      'scrim': _colorToInt(scheme.scrim),
      'inverseSurface': _colorToInt(scheme.inverseSurface),
      'onInverseSurface': _colorToInt(scheme.onInverseSurface),
      'inversePrimary': _colorToInt(scheme.inversePrimary),
      'surfaceTint': _colorToInt(scheme.surfaceTint),
    };
  }

  static ColorScheme _colorSchemeFromMap(Map? map, Brightness brightness) {
    final base = ColorScheme.fromSeed(seedColor: const Color(0xFF00897B), brightness: brightness);
    if (map == null) return base;
    final data = map.cast<String, dynamic>();
    ColorScheme scheme = base.copyWith(
      primary: _colorFromInt(data['primary']) ?? base.primary,
      onPrimary: _colorFromInt(data['onPrimary']) ?? base.onPrimary,
      primaryContainer: _colorFromInt(data['primaryContainer']) ?? base.primaryContainer,
      onPrimaryContainer: _colorFromInt(data['onPrimaryContainer']) ?? base.onPrimaryContainer,
      secondary: _colorFromInt(data['secondary']) ?? base.secondary,
      onSecondary: _colorFromInt(data['onSecondary']) ?? base.onSecondary,
      secondaryContainer: _colorFromInt(data['secondaryContainer']) ?? base.secondaryContainer,
      onSecondaryContainer: _colorFromInt(data['onSecondaryContainer']) ?? base.onSecondaryContainer,
      tertiary: _colorFromInt(data['tertiary']) ?? base.tertiary,
      onTertiary: _colorFromInt(data['onTertiary']) ?? base.onTertiary,
      tertiaryContainer: _colorFromInt(data['tertiaryContainer']) ?? base.tertiaryContainer,
      onTertiaryContainer: _colorFromInt(data['onTertiaryContainer']) ?? base.onTertiaryContainer,
      error: _colorFromInt(data['error']) ?? base.error,
      onError: _colorFromInt(data['onError']) ?? base.onError,
      errorContainer: _colorFromInt(data['errorContainer']) ?? base.errorContainer,
      onErrorContainer: _colorFromInt(data['onErrorContainer']) ?? base.onErrorContainer,
      background: _colorFromInt(data['background']) ?? base.background,
      onBackground: _colorFromInt(data['onBackground']) ?? base.onBackground,
      surface: _colorFromInt(data['surface']) ?? base.surface,
      onSurface: _colorFromInt(data['onSurface']) ?? base.onSurface,
      surfaceVariant: _colorFromInt(data['surfaceVariant']) ?? base.surfaceVariant,
      onSurfaceVariant: _colorFromInt(data['onSurfaceVariant']) ?? base.onSurfaceVariant,
      outline: _colorFromInt(data['outline']) ?? base.outline,
      outlineVariant: _colorFromInt(data['outlineVariant']) ?? base.outlineVariant,
      shadow: _colorFromInt(data['shadow']) ?? base.shadow,
      scrim: _colorFromInt(data['scrim']) ?? base.scrim,
      inverseSurface: _colorFromInt(data['inverseSurface']) ?? base.inverseSurface,
      onInverseSurface: _colorFromInt(data['onInverseSurface']) ?? base.onInverseSurface,
      inversePrimary: _colorFromInt(data['inversePrimary']) ?? base.inversePrimary,
      surfaceTint: _colorFromInt(data['surfaceTint']) ?? base.surfaceTint,
    );
    return scheme;
  }

  static Map<String, dynamic> _appBarThemeToMap(AppBarTheme theme) {
    return {
      'backgroundColor': theme.backgroundColor?.value,
      'foregroundColor': theme.foregroundColor?.value,
      'elevation': theme.elevation,
      'centerTitle': theme.centerTitle,
      'titleTextStyle': _textStyleToMap(theme.titleTextStyle),
      'iconTheme': theme.iconTheme == null ? null : _iconThemeToMap(theme.iconTheme!),
    };
  }

  static AppBarTheme _appBarThemeFromMap(Map? map) {
    if (map == null) return const AppBarTheme();
    final data = map.cast<String, dynamic>();
    return AppBarTheme(
      backgroundColor: _colorFromInt(data['backgroundColor']),
      foregroundColor: _colorFromInt(data['foregroundColor']),
      elevation: (data['elevation'] as num?)?.toDouble(),
      centerTitle: data['centerTitle'] as bool?,
      titleTextStyle: _textStyleFromMap(data['titleTextStyle'] as Map?),
      iconTheme: _iconThemeFromMap(data['iconTheme'] as Map?),
    );
  }

  static Map<String, dynamic>? _textStyleToMap(TextStyle? style) {
    if (style == null) return null;
    return {
      'fontSize': style.fontSize,
      'fontWeight': style.fontWeight?.value,
      'letterSpacing': style.letterSpacing,
      'height': style.height,
      'color': style.color?.value,
      'fontStyle': style.fontStyle?.name,
    };
  }

  static TextStyle? _textStyleFromMap(Map? map) {
    if (map == null) return null;
    final data = map.cast<String, dynamic>();
    final fontStyleRaw = data['fontStyle'];
    return TextStyle(
      fontSize: (data['fontSize'] as num?)?.toDouble(),
      fontWeight: _fontWeightFromValue(data['fontWeight']),
      letterSpacing: (data['letterSpacing'] as num?)?.toDouble(),
      height: (data['height'] as num?)?.toDouble(),
      color: _colorFromInt(data['color']),
      fontStyle: fontStyleRaw == null
          ? null
          : (fontStyleRaw == 'italic' ? FontStyle.italic : FontStyle.normal),
    );
  }

  static Map<String, dynamic> _textThemeToMap(TextTheme theme) {
    return {
      'displayLarge': _textStyleToMap(theme.displayLarge),
      'displayMedium': _textStyleToMap(theme.displayMedium),
      'displaySmall': _textStyleToMap(theme.displaySmall),
      'headlineLarge': _textStyleToMap(theme.headlineLarge),
      'headlineMedium': _textStyleToMap(theme.headlineMedium),
      'headlineSmall': _textStyleToMap(theme.headlineSmall),
      'titleLarge': _textStyleToMap(theme.titleLarge),
      'titleMedium': _textStyleToMap(theme.titleMedium),
      'titleSmall': _textStyleToMap(theme.titleSmall),
      'bodyLarge': _textStyleToMap(theme.bodyLarge),
      'bodyMedium': _textStyleToMap(theme.bodyMedium),
      'bodySmall': _textStyleToMap(theme.bodySmall),
      'labelLarge': _textStyleToMap(theme.labelLarge),
      'labelMedium': _textStyleToMap(theme.labelMedium),
      'labelSmall': _textStyleToMap(theme.labelSmall),
    };
  }

  static TextTheme _textThemeFromMap(Map? map) {
    if (map == null) return const TextTheme();
    final data = map.cast<String, dynamic>();
    return TextTheme(
      displayLarge: _textStyleFromMap(data['displayLarge'] as Map?),
      displayMedium: _textStyleFromMap(data['displayMedium'] as Map?),
      displaySmall: _textStyleFromMap(data['displaySmall'] as Map?),
      headlineLarge: _textStyleFromMap(data['headlineLarge'] as Map?),
      headlineMedium: _textStyleFromMap(data['headlineMedium'] as Map?),
      headlineSmall: _textStyleFromMap(data['headlineSmall'] as Map?),
      titleLarge: _textStyleFromMap(data['titleLarge'] as Map?),
      titleMedium: _textStyleFromMap(data['titleMedium'] as Map?),
      titleSmall: _textStyleFromMap(data['titleSmall'] as Map?),
      bodyLarge: _textStyleFromMap(data['bodyLarge'] as Map?),
      bodyMedium: _textStyleFromMap(data['bodyMedium'] as Map?),
      bodySmall: _textStyleFromMap(data['bodySmall'] as Map?),
      labelLarge: _textStyleFromMap(data['labelLarge'] as Map?),
      labelMedium: _textStyleFromMap(data['labelMedium'] as Map?),
      labelSmall: _textStyleFromMap(data['labelSmall'] as Map?),
    );
  }

  static FontWeight? _fontWeightFromValue(Object? value) {
    if (value is int) return FontWeight.values.firstWhere(
      (weight) => weight.value == value,
      orElse: () => FontWeight.w400,
    );
    return null;
  }

  static Map<String, dynamic> _iconThemeToMap(IconThemeData theme) {
    return {
      'color': theme.color?.value,
      'size': theme.size,
    };
  }

  static IconThemeData _iconThemeFromMap(Map? map) {
    if (map == null) return const IconThemeData();
    final data = map.cast<String, dynamic>();
    return IconThemeData(
      color: _colorFromInt(data['color']),
      size: (data['size'] as num?)?.toDouble(),
    );
  }

  static Map<String, dynamic> _cardThemeToMap(CardTheme theme) {
    final shape = theme.shape;
    double? radius;
    if (shape is RoundedRectangleBorder) {
      final borderRadius = shape.borderRadius;
      if (borderRadius is BorderRadius) {
        radius = borderRadius.topLeft.x;
      }
    }
    return {
      'color': theme.color?.value,
      'elevation': theme.elevation,
      'radius': radius,
    };
  }

  static CardTheme _cardThemeFromMap(Map? map) {
    if (map == null) return const CardTheme();
    final data = map.cast<String, dynamic>();
    final radius = (data['radius'] as num?)?.toDouble();
    return CardTheme(
      color: _colorFromInt(data['color']),
      elevation: (data['elevation'] as num?)?.toDouble(),
      shape: radius == null ? null : RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
    );
  }

  static Map<String, dynamic> _dividerThemeToMap(DividerThemeData theme) {
    return {
      'color': theme.color?.value,
      'thickness': theme.thickness,
    };
  }

  static DividerThemeData _dividerThemeFromMap(Map? map) {
    if (map == null) return const DividerThemeData();
    final data = map.cast<String, dynamic>();
    return DividerThemeData(
      color: _colorFromInt(data['color']),
      thickness: (data['thickness'] as num?)?.toDouble(),
    );
  }

  static Map<String, dynamic> _inputDecorationThemeToMap(InputDecorationTheme theme) {
    final border = theme.border;
    double? radius;
    Color? borderColor;
    if (border is OutlineInputBorder) {
      radius = border.borderRadius.topLeft.x;
      borderColor = border.borderSide.color;
    }
    return {
      'filled': theme.filled,
      'fillColor': theme.fillColor?.value,
      'radius': radius,
      'borderColor': borderColor?.value,
    };
  }

  static InputDecorationTheme _inputDecorationThemeFromMap(Map? map) {
    if (map == null) return const InputDecorationTheme();
    final data = map.cast<String, dynamic>();
    final radius = (data['radius'] as num?)?.toDouble();
    final borderColor = _colorFromInt(data['borderColor']);
    return InputDecorationTheme(
      filled: data['filled'] as bool?,
      fillColor: _colorFromInt(data['fillColor']),
      border: radius == null
          ? null
          : OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: borderColor == null ? BorderSide.none : BorderSide(color: borderColor),
            ),
    );
  }

  static Map<String, dynamic> _buttonsToMap(ThemeData theme) {
    return {
      'elevated': _buttonStyleToMap(theme.elevatedButtonTheme.style),
      'filled': _buttonStyleToMap(theme.filledButtonTheme.style),
      'outlined': _buttonStyleToMap(theme.outlinedButtonTheme.style),
      'text': _buttonStyleToMap(theme.textButtonTheme.style),
    };
  }

  static Map<String, dynamic> _buttonStyleToMap(ButtonStyle? style) {
    if (style == null) return {};
    final shape = style.shape?.resolve(const <MaterialState>{});
    double? radius;
    if (shape is RoundedRectangleBorder) {
      radius = shape.borderRadius.topLeft.x;
    }
    final padding = style.padding?.resolve(const <MaterialState>{});
    return {
      'backgroundColor': _resolveColor(style.backgroundColor)?.value,
      'foregroundColor': _resolveColor(style.foregroundColor)?.value,
      'elevation': style.elevation?.resolve(const <MaterialState>{}),
      'radius': radius,
      'paddingH': padding?.horizontal,
      'paddingV': padding?.vertical,
    };
  }

  static ElevatedButtonThemeData _elevatedButtonThemeFromMap(Map? map) {
    final data = map?['elevated'];
    if (data is! Map) return const ElevatedButtonThemeData();
    return ElevatedButtonThemeData(style: _buttonStyleFromMap(data));
  }

  static FilledButtonThemeData _filledButtonThemeFromMap(Map? map) {
    final data = map?['filled'];
    if (data is! Map) return const FilledButtonThemeData();
    return FilledButtonThemeData(style: _buttonStyleFromMap(data));
  }

  static OutlinedButtonThemeData _outlinedButtonThemeFromMap(Map? map) {
    final data = map?['outlined'];
    if (data is! Map) return const OutlinedButtonThemeData();
    return OutlinedButtonThemeData(style: _buttonStyleFromMap(data));
  }

  static TextButtonThemeData _textButtonThemeFromMap(Map? map) {
    final data = map?['text'];
    if (data is! Map) return const TextButtonThemeData();
    return TextButtonThemeData(style: _buttonStyleFromMap(data));
  }

  static ButtonStyle _buttonStyleFromMap(Map map) {
    final data = map.cast<String, dynamic>();
    final radius = (data['radius'] as num?)?.toDouble();
    final paddingH = (data['paddingH'] as num?)?.toDouble();
    final paddingV = (data['paddingV'] as num?)?.toDouble();
    return ButtonStyle(
      backgroundColor: _materialColor(data['backgroundColor']),
      foregroundColor: _materialColor(data['foregroundColor']),
      elevation: _materialDouble(data['elevation']),
      padding: paddingH == null || paddingV == null
          ? null
          : MaterialStatePropertyAll(EdgeInsets.symmetric(horizontal: paddingH / 2, vertical: paddingV / 2)),
      shape: radius == null
          ? null
          : MaterialStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius))),
    );
  }

  static MaterialStateProperty<Color?>? _materialColor(Object? value) {
    final color = _colorFromInt(value);
    if (color == null) return null;
    return MaterialStatePropertyAll(color);
  }

  static MaterialStateProperty<double?>? _materialDouble(Object? value) {
    if (value is num) return MaterialStatePropertyAll(value.toDouble());
    return null;
  }

  static Color? _resolveColor(MaterialStateProperty<Color?>? property) {
    return property?.resolve(const <MaterialState>{});
  }

  static Map<String, dynamic> _chipThemeToMap(ChipThemeData theme) {
    return {
      'backgroundColor': theme.backgroundColor?.value,
      'labelStyle': _textStyleToMap(theme.labelStyle),
    };
  }

  static ChipThemeData _chipThemeFromMap(Map? map) {
    if (map == null) return const ChipThemeData();
    final data = map.cast<String, dynamic>();
    final base = const ChipThemeData();
    return base.copyWith(
      backgroundColor: _colorFromInt(data['backgroundColor']),
      labelStyle: _textStyleFromMap(data['labelStyle'] as Map?),
    );
  }

  static Map<String, dynamic> _sliderThemeToMap(SliderThemeData theme) {
    return {
      'activeTrackColor': theme.activeTrackColor?.value,
      'inactiveTrackColor': theme.inactiveTrackColor?.value,
      'thumbColor': theme.thumbColor?.value,
    };
  }

  static SliderThemeData _sliderThemeFromMap(Map? map) {
    if (map == null) return const SliderThemeData();
    final data = map.cast<String, dynamic>();
    return SliderThemeData(
      activeTrackColor: _colorFromInt(data['activeTrackColor']),
      inactiveTrackColor: _colorFromInt(data['inactiveTrackColor']),
      thumbColor: _colorFromInt(data['thumbColor']),
    );
  }

  static Map<String, dynamic> _switchThemeToMap(SwitchThemeData theme) {
    return {
      'thumbColor': _resolveColor(theme.thumbColor)?.value,
      'trackColor': _resolveColor(theme.trackColor)?.value,
    };
  }

  static SwitchThemeData _switchThemeFromMap(Map? map) {
    if (map == null) return const SwitchThemeData();
    final data = map.cast<String, dynamic>();
    return SwitchThemeData(
      thumbColor: _materialColor(data['thumbColor']),
      trackColor: _materialColor(data['trackColor']),
    );
  }

  static Map<String, dynamic> _checkboxThemeToMap(CheckboxThemeData theme) {
    return {
      'fillColor': _resolveColor(theme.fillColor)?.value,
    };
  }

  static CheckboxThemeData _checkboxThemeFromMap(Map? map) {
    if (map == null) return const CheckboxThemeData();
    final data = map.cast<String, dynamic>();
    return CheckboxThemeData(
      fillColor: _materialColor(data['fillColor']),
    );
  }

  static Map<String, dynamic> _radioThemeToMap(RadioThemeData theme) {
    return {
      'fillColor': _resolveColor(theme.fillColor)?.value,
    };
  }

  static RadioThemeData _radioThemeFromMap(Map? map) {
    if (map == null) return const RadioThemeData();
    final data = map.cast<String, dynamic>();
    return RadioThemeData(
      fillColor: _materialColor(data['fillColor']),
    );
  }

  static Map<String, dynamic> _tabBarThemeToMap(TabBarTheme theme) {
    return {
      'labelColor': theme.labelColor?.value,
      'unselectedLabelColor': theme.unselectedLabelColor?.value,
      'indicatorColor': theme.indicatorColor?.value,
    };
  }

  static TabBarTheme _tabBarThemeFromMap(Map? map) {
    if (map == null) return const TabBarTheme();
    final data = map.cast<String, dynamic>();
    return TabBarTheme(
      labelColor: _colorFromInt(data['labelColor']),
      unselectedLabelColor: _colorFromInt(data['unselectedLabelColor']),
      indicatorColor: _colorFromInt(data['indicatorColor']),
    );
  }
}
