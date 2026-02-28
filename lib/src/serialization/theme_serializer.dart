import 'dart:convert';

import 'package:flutter/material.dart';

class ThemeSerializer {
  ThemeSerializer._();

  static const String format = 'feme';
  static const int version = 2;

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
        'snackBarTheme': _snackBarThemeToMap(theme.snackBarTheme),
        'dialogTheme': _dialogThemeToMap(theme.dialogTheme),
        'navigationBarTheme': _navigationBarThemeToMap(theme.navigationBarTheme),
        'tooltipTheme': _tooltipThemeToMap(theme.tooltipTheme),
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
      snackBarTheme: _snackBarThemeFromMap(themeMap['snackBarTheme'] as Map?),
      dialogTheme: _dialogThemeFromMap(themeMap['dialogTheme'] as Map?),
      navigationBarTheme: _navigationBarThemeFromMap(themeMap['navigationBarTheme'] as Map?),
      tooltipTheme: _tooltipThemeFromMap(themeMap['tooltipTheme'] as Map?),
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

  static Map<String, dynamic> _appBarThemeToMap(AppBarThemeData theme) {
    return {
      'backgroundColor': theme.backgroundColor?.value,
      'foregroundColor': theme.foregroundColor?.value,
      'elevation': theme.elevation,
      'centerTitle': theme.centerTitle,
      'titleTextStyle': _textStyleToMap(theme.titleTextStyle),
      'iconTheme': theme.iconTheme == null ? null : _iconThemeToMap(theme.iconTheme!),
    };
  }

  static AppBarThemeData _appBarThemeFromMap(Map? map) {
    if (map == null) return const AppBarThemeData();
    final data = map.cast<String, dynamic>();
    return AppBarThemeData(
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

  static Map<String, dynamic> _cardThemeToMap(CardThemeData theme) {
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

  static CardThemeData _cardThemeFromMap(Map? map) {
    if (map == null) return const CardThemeData();
    final data = map.cast<String, dynamic>();
    final radius = (data['radius'] as num?)?.toDouble();
    return CardThemeData(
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

  static Map<String, dynamic> _inputDecorationThemeToMap(InputDecorationThemeData theme) {
    final border = theme.border;
    double? radius;
    Color? borderColor;
    if (border is OutlineInputBorder) {
      final borderRadius = border.borderRadius;
      if (borderRadius is BorderRadius) {
        radius = borderRadius.topLeft.x;
      }
      borderColor = border.borderSide.color;
    }
    return {
      'filled': theme.filled,
      'fillColor': theme.fillColor?.value,
      'radius': radius,
      'borderColor': borderColor?.value,
    };
  }

  static InputDecorationThemeData _inputDecorationThemeFromMap(Map? map) {
    if (map == null) return const InputDecorationThemeData();
    final data = map.cast<String, dynamic>();
    final radius = (data['radius'] as num?)?.toDouble();
    final borderColor = _colorFromInt(data['borderColor']);
    return InputDecorationThemeData(
      filled: (data['filled'] as bool?) ?? false,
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
      final borderRadius = shape.borderRadius;
      if (borderRadius is BorderRadius) {
        radius = borderRadius.topLeft.x;
      }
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

  static Map<String, dynamic> _tabBarThemeToMap(TabBarThemeData theme) {
    return {
      'labelColor': theme.labelColor?.value,
      'unselectedLabelColor': theme.unselectedLabelColor?.value,
      'indicatorColor': theme.indicatorColor?.value,
    };
  }

  static TabBarThemeData _tabBarThemeFromMap(Map? map) {
    if (map == null) return const TabBarThemeData();
    final data = map.cast<String, dynamic>();
    return TabBarThemeData(
      labelColor: _colorFromInt(data['labelColor']),
      unselectedLabelColor: _colorFromInt(data['unselectedLabelColor']),
      indicatorColor: _colorFromInt(data['indicatorColor']),
    );
  }

  static Map<String, dynamic> _snackBarThemeToMap(SnackBarThemeData theme) {
    return {
      'backgroundColor': theme.backgroundColor?.value,
      'contentTextStyle': _textStyleToMap(theme.contentTextStyle),
      'actionTextColor': theme.actionTextColor?.value,
      'disabledActionTextColor': theme.disabledActionTextColor?.value,
      'elevation': theme.elevation,
      'behavior': theme.behavior?.name,
      'radius': _shapeRadius(theme.shape),
      'showCloseIcon': theme.showCloseIcon,
      'closeIconColor': theme.closeIconColor?.value,
    };
  }

  static SnackBarThemeData _snackBarThemeFromMap(Map? map) {
    if (map == null) return const SnackBarThemeData();
    final data = map.cast<String, dynamic>();
    final radius = (data['radius'] as num?)?.toDouble();
    return SnackBarThemeData(
      backgroundColor: _colorFromInt(data['backgroundColor']),
      contentTextStyle: _textStyleFromMap(data['contentTextStyle'] as Map?),
      actionTextColor: _colorFromInt(data['actionTextColor']),
      disabledActionTextColor: _colorFromInt(data['disabledActionTextColor']),
      elevation: (data['elevation'] as num?)?.toDouble(),
      behavior: _snackBarBehaviorFromString(data['behavior'] as String?),
      shape: radius == null ? null : RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
      showCloseIcon: data['showCloseIcon'] as bool?,
      closeIconColor: _colorFromInt(data['closeIconColor']),
    );
  }

  static SnackBarBehavior? _snackBarBehaviorFromString(String? value) {
    switch (value) {
      case 'floating':
        return SnackBarBehavior.floating;
      case 'fixed':
        return SnackBarBehavior.fixed;
      default:
        return null;
    }
  }

  static Map<String, dynamic> _dialogThemeToMap(DialogThemeData theme) {
    return {
      'backgroundColor': theme.backgroundColor?.value,
      'surfaceTintColor': theme.surfaceTintColor?.value,
      'elevation': theme.elevation,
      'titleTextStyle': _textStyleToMap(theme.titleTextStyle),
      'contentTextStyle': _textStyleToMap(theme.contentTextStyle),
      'radius': _shapeRadius(theme.shape),
    };
  }

  static DialogThemeData _dialogThemeFromMap(Map? map) {
    if (map == null) return const DialogThemeData();
    final data = map.cast<String, dynamic>();
    final radius = (data['radius'] as num?)?.toDouble();
    return DialogThemeData(
      backgroundColor: _colorFromInt(data['backgroundColor']),
      surfaceTintColor: _colorFromInt(data['surfaceTintColor']),
      elevation: (data['elevation'] as num?)?.toDouble(),
      titleTextStyle: _textStyleFromMap(data['titleTextStyle'] as Map?),
      contentTextStyle: _textStyleFromMap(data['contentTextStyle'] as Map?),
      shape: radius == null ? null : RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
    );
  }

  static Map<String, dynamic> _navigationBarThemeToMap(NavigationBarThemeData theme) {
    final selectedLabel = theme.labelTextStyle?.resolve(const {MaterialState.selected});
    final unselectedLabel = theme.labelTextStyle?.resolve(const <MaterialState>{});
    final selectedIcon = theme.iconTheme?.resolve(const {MaterialState.selected});
    final unselectedIcon = theme.iconTheme?.resolve(const <MaterialState>{});
    return {
      'backgroundColor': theme.backgroundColor?.value,
      'elevation': theme.elevation,
      'indicatorColor': theme.indicatorColor?.value,
      'labelStyle': _textStyleToMap(selectedLabel ?? unselectedLabel),
      'labelColorSelected': selectedLabel?.color?.value,
      'labelColorUnselected': unselectedLabel?.color?.value,
      'iconColorSelected': selectedIcon?.color?.value,
      'iconColorUnselected': unselectedIcon?.color?.value,
      'iconSize': selectedIcon?.size ?? unselectedIcon?.size,
    };
  }

  static NavigationBarThemeData _navigationBarThemeFromMap(Map? map) {
    if (map == null) return const NavigationBarThemeData();
    final data = map.cast<String, dynamic>();
    final baseLabelStyle = _textStyleFromMap(data['labelStyle'] as Map?);
    final labelSelected = _colorFromInt(data['labelColorSelected']);
    final labelUnselected = _colorFromInt(data['labelColorUnselected']);
    final iconSelected = _colorFromInt(data['iconColorSelected']);
    final iconUnselected = _colorFromInt(data['iconColorUnselected']);
    final iconSize = (data['iconSize'] as num?)?.toDouble();

    final labelTextStyle = _navigationLabelStyle(baseLabelStyle, labelSelected, labelUnselected);
    final iconTheme = _navigationIconTheme(iconSize, iconSelected, iconUnselected);

    return NavigationBarThemeData(
      backgroundColor: _colorFromInt(data['backgroundColor']),
      elevation: (data['elevation'] as num?)?.toDouble(),
      indicatorColor: _colorFromInt(data['indicatorColor']),
      labelTextStyle: labelTextStyle,
      iconTheme: iconTheme,
    );
  }

  static MaterialStateProperty<TextStyle?>? _navigationLabelStyle(
    TextStyle? base,
    Color? selectedColor,
    Color? unselectedColor,
  ) {
    if (base == null && selectedColor == null && unselectedColor == null) return null;
    final baseStyle = base ?? const TextStyle();
    return MaterialStateProperty.resolveWith((states) {
      final isSelected = states.contains(MaterialState.selected);
      final color = isSelected ? selectedColor ?? unselectedColor : unselectedColor ?? selectedColor;
      return baseStyle.copyWith(color: color);
    });
  }

  static MaterialStateProperty<IconThemeData?>? _navigationIconTheme(
    double? size,
    Color? selectedColor,
    Color? unselectedColor,
  ) {
    if (size == null && selectedColor == null && unselectedColor == null) return null;
    return MaterialStateProperty.resolveWith((states) {
      final isSelected = states.contains(MaterialState.selected);
      final color = isSelected ? selectedColor ?? unselectedColor : unselectedColor ?? selectedColor;
      return IconThemeData(color: color, size: size);
    });
  }

  static Map<String, dynamic> _tooltipThemeToMap(TooltipThemeData theme) {
    final decoration = theme.decoration;
    Color? backgroundColor;
    double? radius;
    if (decoration is BoxDecoration) {
      backgroundColor = decoration.color;
      final borderRadius = decoration.borderRadius;
      if (borderRadius is BorderRadius) {
        radius = borderRadius.topLeft.x;
      }
    }
    final padding = theme.padding;
    return {
      'backgroundColor': backgroundColor?.value,
      'textStyle': _textStyleToMap(theme.textStyle),
      'radius': radius,
      'paddingH': padding is EdgeInsets ? padding.horizontal : null,
      'paddingV': padding is EdgeInsets ? padding.vertical : null,
      'verticalOffset': theme.verticalOffset,
    };
  }

  static TooltipThemeData _tooltipThemeFromMap(Map? map) {
    if (map == null) return const TooltipThemeData();
    final data = map.cast<String, dynamic>();
    final radius = (data['radius'] as num?)?.toDouble();
    final paddingH = (data['paddingH'] as num?)?.toDouble();
    final paddingV = (data['paddingV'] as num?)?.toDouble();
    return TooltipThemeData(
      textStyle: _textStyleFromMap(data['textStyle'] as Map?),
      decoration: radius == null && data['backgroundColor'] == null
          ? null
          : BoxDecoration(
              color: _colorFromInt(data['backgroundColor']),
              borderRadius: radius == null ? null : BorderRadius.circular(radius),
            ),
      padding: paddingH == null || paddingV == null
          ? null
          : EdgeInsets.symmetric(horizontal: paddingH / 2, vertical: paddingV / 2),
      verticalOffset: (data['verticalOffset'] as num?)?.toDouble(),
    );
  }

  static double? _shapeRadius(ShapeBorder? shape) {
    if (shape is RoundedRectangleBorder) {
      final borderRadius = shape.borderRadius;
      if (borderRadius is BorderRadius) return borderRadius.topLeft.x;
    }
    return null;
  }
}
