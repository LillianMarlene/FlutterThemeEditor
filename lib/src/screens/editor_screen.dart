import 'package:flutter/material.dart';

import '../controller/theme_editor_controller.dart';
import '../widgets/color_picker_field.dart';
import '../widgets/double_slider_field.dart';
import '../widgets/dropdown_field.dart';
import '../widgets/section_card.dart';
import '../widgets/text_style_editor.dart';

class EditorScreen extends StatelessWidget {
  const EditorScreen({super.key, required this.controller});

  final ThemeEditorController controller;

  @override
  Widget build(BuildContext context) {
    final theme = controller.theme;
    final colorScheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        SectionCard(
          title: 'Core',
          initiallyExpanded: true,
          child: Column(
            children: [
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: const Text('Use Material 3'),
                value: theme.useMaterial3,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(useMaterial3: value),
                ),
              ),
              DropdownField<Brightness>(
                label: 'Brightness',
                value: theme.brightness,
                items: const [
                  DropdownMenuItem(value: Brightness.light, child: Text('Light')),
                  DropdownMenuItem(value: Brightness.dark, child: Text('Dark')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    controller.update((current) => current.copyWith(brightness: value));
                  }
                },
              ),
              const SizedBox(height: 8),
              DropdownField<VisualDensity>(
                label: 'Visual density',
                value: theme.visualDensity,
                items: const [
                  DropdownMenuItem(value: VisualDensity.standard, child: Text('Standard')),
                  DropdownMenuItem(value: VisualDensity.comfortable, child: Text('Comfortable')),
                  DropdownMenuItem(value: VisualDensity.compact, child: Text('Compact')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    controller.update((current) => current.copyWith(visualDensity: value));
                  }
                },
              ),
              const SizedBox(height: 8),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Font family (optional)'),
                initialValue: theme.fontFamily ?? '',
                onFieldSubmitted: (value) => controller.update(
                  (current) => current.copyWith(fontFamily: value.trim().isEmpty ? null : value.trim()),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Color scheme',
          child: Column(
            children: _colorSchemeFields()
                .map(
                  (field) => ColorPickerField(
                    label: field.label,
                    color: field.get(colorScheme),
                    onChanged: (value) => controller.update(
                      (current) => current.copyWith(
                        colorScheme: field.set(current.colorScheme, value),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        SectionCard(
          title: 'Scaffold background',
          child: ColorPickerField(
            label: 'Scaffold background',
            color: theme.scaffoldBackgroundColor,
            onChanged: (value) => controller.update(
              (current) => current.copyWith(scaffoldBackgroundColor: value),
            ),
          ),
        ),
        SectionCard(
          title: 'App bar',
          child: Column(
            children: [
              ColorPickerField(
                label: 'Background',
                color: theme.appBarTheme.backgroundColor ?? colorScheme.primary,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    appBarTheme: current.appBarTheme.copyWith(backgroundColor: value),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Foreground',
                color: theme.appBarTheme.foregroundColor ?? colorScheme.onPrimary,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    appBarTheme: current.appBarTheme.copyWith(foregroundColor: value),
                  ),
                ),
              ),
              DoubleSliderField(
                label: 'Elevation',
                value: (theme.appBarTheme.elevation ?? 0),
                min: 0,
                max: 12,
                divisions: 12,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    appBarTheme: current.appBarTheme.copyWith(elevation: value),
                  ),
                ),
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: const Text('Center title'),
                value: theme.appBarTheme.centerTitle ?? false,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    appBarTheme: current.appBarTheme.copyWith(centerTitle: value),
                  ),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Text theme',
          child: Column(
            children: _textThemeFields(theme.textTheme)
                .map(
                  (field) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: TextStyleEditor(
                      label: field.label,
                      style: field.get(theme.textTheme),
                      onChanged: (value) => controller.update(
                        (current) => current.copyWith(
                          textTheme: field.set(current.textTheme, value),
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        SectionCard(
          title: 'Icon theme',
          child: Column(
            children: [
              ColorPickerField(
                label: 'Icon color',
                color: theme.iconTheme.color ?? colorScheme.onSurface,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(iconTheme: current.iconTheme.copyWith(color: value)),
                ),
              ),
              DoubleSliderField(
                label: 'Icon size',
                value: theme.iconTheme.size ?? 24,
                min: 12,
                max: 64,
                divisions: 52,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(iconTheme: current.iconTheme.copyWith(size: value)),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Buttons',
          child: Column(
            children: [
              _ButtonThemeEditor(
                label: 'Elevated button',
                style: theme.elevatedButtonTheme.style,
                onChanged: (style) => controller.update(
                  (current) => current.copyWith(elevatedButtonTheme: ElevatedButtonThemeData(style: style)),
                ),
              ),
              _ButtonThemeEditor(
                label: 'Filled button',
                style: theme.filledButtonTheme.style,
                onChanged: (style) => controller.update(
                  (current) => current.copyWith(filledButtonTheme: FilledButtonThemeData(style: style)),
                ),
              ),
              _ButtonThemeEditor(
                label: 'Outlined button',
                style: theme.outlinedButtonTheme.style,
                onChanged: (style) => controller.update(
                  (current) => current.copyWith(outlinedButtonTheme: OutlinedButtonThemeData(style: style)),
                ),
              ),
              _ButtonThemeEditor(
                label: 'Text button',
                style: theme.textButtonTheme.style,
                onChanged: (style) => controller.update(
                  (current) => current.copyWith(textButtonTheme: TextButtonThemeData(style: style)),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Inputs',
          child: Column(
            children: [
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: const Text('Filled inputs'),
                value: theme.inputDecorationTheme.filled ?? false,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    inputDecorationTheme: current.inputDecorationTheme.copyWith(filled: value),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Fill color',
                color: theme.inputDecorationTheme.fillColor ?? colorScheme.surface,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    inputDecorationTheme: current.inputDecorationTheme.copyWith(fillColor: value),
                  ),
                ),
              ),
              DoubleSliderField(
                label: 'Border radius',
                value: _borderRadiusValue(theme.inputDecorationTheme.border),
                min: 0,
                max: 28,
                divisions: 28,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    inputDecorationTheme: current.inputDecorationTheme.copyWith(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(value)),
                    ),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Border color',
                color: _borderColor(theme.inputDecorationTheme.border) ?? colorScheme.outline,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    inputDecorationTheme: current.inputDecorationTheme.copyWith(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(_borderRadiusValue(current.inputDecorationTheme.border)),
                        borderSide: BorderSide(color: value),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Cards',
          child: Column(
            children: [
              ColorPickerField(
                label: 'Card color',
                color: theme.cardTheme.color ?? colorScheme.surface,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(cardTheme: current.cardTheme.copyWith(color: value)),
                ),
              ),
              DoubleSliderField(
                label: 'Card elevation',
                value: theme.cardTheme.elevation ?? 1,
                min: 0,
                max: 12,
                divisions: 12,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(cardTheme: current.cardTheme.copyWith(elevation: value)),
                ),
              ),
              DoubleSliderField(
                label: 'Card radius',
                value: _cardRadius(theme.cardTheme.shape),
                min: 0,
                max: 24,
                divisions: 24,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    cardTheme: current.cardTheme.copyWith(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(value)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Dividers',
          child: Column(
            children: [
              ColorPickerField(
                label: 'Divider color',
                color: theme.dividerTheme.color ?? colorScheme.outlineVariant,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(dividerTheme: current.dividerTheme.copyWith(color: value)),
                ),
              ),
              DoubleSliderField(
                label: 'Thickness',
                value: theme.dividerTheme.thickness ?? 1,
                min: 0.5,
                max: 8,
                divisions: 15,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(dividerTheme: current.dividerTheme.copyWith(thickness: value)),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Chips',
          child: Column(
            children: [
              ColorPickerField(
                label: 'Chip background',
                color: theme.chipTheme.backgroundColor ?? colorScheme.surfaceVariant,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    chipTheme: current.chipTheme.copyWith(backgroundColor: value),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Chip label color',
                color: theme.chipTheme.labelStyle?.color ?? colorScheme.onSurfaceVariant,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    chipTheme: current.chipTheme.copyWith(
                      labelStyle: (current.chipTheme.labelStyle ?? const TextStyle()).copyWith(color: value),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Sliders',
          child: Column(
            children: [
              ColorPickerField(
                label: 'Active track',
                color: theme.sliderTheme.activeTrackColor ?? colorScheme.primary,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    sliderTheme: current.sliderTheme.copyWith(activeTrackColor: value),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Inactive track',
                color: theme.sliderTheme.inactiveTrackColor ?? colorScheme.primary.withOpacity(0.3),
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    sliderTheme: current.sliderTheme.copyWith(inactiveTrackColor: value),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Thumb color',
                color: theme.sliderTheme.thumbColor ?? colorScheme.primary,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    sliderTheme: current.sliderTheme.copyWith(thumbColor: value),
                  ),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Switch / checkbox / radio',
          child: Column(
            children: [
              ColorPickerField(
                label: 'Switch thumb',
                color: theme.switchTheme.thumbColor?.resolve(const <MaterialState>{}) ?? colorScheme.primary,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    switchTheme: current.switchTheme.copyWith(thumbColor: MaterialStatePropertyAll(value)),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Switch track',
                color: theme.switchTheme.trackColor?.resolve(const <MaterialState>{}) ?? colorScheme.primaryContainer,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    switchTheme: current.switchTheme.copyWith(trackColor: MaterialStatePropertyAll(value)),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Checkbox fill',
                color: theme.checkboxTheme.fillColor?.resolve(const <MaterialState>{}) ?? colorScheme.primary,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    checkboxTheme: current.checkboxTheme.copyWith(fillColor: MaterialStatePropertyAll(value)),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Radio fill',
                color: theme.radioTheme.fillColor?.resolve(const <MaterialState>{}) ?? colorScheme.primary,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    radioTheme: current.radioTheme.copyWith(fillColor: MaterialStatePropertyAll(value)),
                  ),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          title: 'Tabs',
          child: Column(
            children: [
              ColorPickerField(
                label: 'Label color',
                color: theme.tabBarTheme.labelColor ?? colorScheme.primary,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    tabBarTheme: current.tabBarTheme.copyWith(labelColor: value),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Unselected label color',
                color: theme.tabBarTheme.unselectedLabelColor ?? colorScheme.onSurfaceVariant,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    tabBarTheme: current.tabBarTheme.copyWith(unselectedLabelColor: value),
                  ),
                ),
              ),
              ColorPickerField(
                label: 'Indicator color',
                color: theme.tabBarTheme.indicatorColor ?? colorScheme.primary,
                onChanged: (value) => controller.update(
                  (current) => current.copyWith(
                    tabBarTheme: current.tabBarTheme.copyWith(indicatorColor: value),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ColorSchemeField {
  const _ColorSchemeField({required this.label, required this.get, required this.set});

  final String label;
  final Color Function(ColorScheme) get;
  final ColorScheme Function(ColorScheme, Color) set;
}

List<_ColorSchemeField> _colorSchemeFields() => [
      _ColorSchemeField(
        label: 'Primary',
        get: (value) => value.primary,
        set: (value, color) => value.copyWith(primary: color),
      ),
      _ColorSchemeField(
        label: 'On primary',
        get: (value) => value.onPrimary,
        set: (value, color) => value.copyWith(onPrimary: color),
      ),
      _ColorSchemeField(
        label: 'Primary container',
        get: (value) => value.primaryContainer,
        set: (value, color) => value.copyWith(primaryContainer: color),
      ),
      _ColorSchemeField(
        label: 'On primary container',
        get: (value) => value.onPrimaryContainer,
        set: (value, color) => value.copyWith(onPrimaryContainer: color),
      ),
      _ColorSchemeField(
        label: 'Secondary',
        get: (value) => value.secondary,
        set: (value, color) => value.copyWith(secondary: color),
      ),
      _ColorSchemeField(
        label: 'On secondary',
        get: (value) => value.onSecondary,
        set: (value, color) => value.copyWith(onSecondary: color),
      ),
      _ColorSchemeField(
        label: 'Secondary container',
        get: (value) => value.secondaryContainer,
        set: (value, color) => value.copyWith(secondaryContainer: color),
      ),
      _ColorSchemeField(
        label: 'On secondary container',
        get: (value) => value.onSecondaryContainer,
        set: (value, color) => value.copyWith(onSecondaryContainer: color),
      ),
      _ColorSchemeField(
        label: 'Tertiary',
        get: (value) => value.tertiary,
        set: (value, color) => value.copyWith(tertiary: color),
      ),
      _ColorSchemeField(
        label: 'On tertiary',
        get: (value) => value.onTertiary,
        set: (value, color) => value.copyWith(onTertiary: color),
      ),
      _ColorSchemeField(
        label: 'Tertiary container',
        get: (value) => value.tertiaryContainer,
        set: (value, color) => value.copyWith(tertiaryContainer: color),
      ),
      _ColorSchemeField(
        label: 'On tertiary container',
        get: (value) => value.onTertiaryContainer,
        set: (value, color) => value.copyWith(onTertiaryContainer: color),
      ),
      _ColorSchemeField(
        label: 'Error',
        get: (value) => value.error,
        set: (value, color) => value.copyWith(error: color),
      ),
      _ColorSchemeField(
        label: 'On error',
        get: (value) => value.onError,
        set: (value, color) => value.copyWith(onError: color),
      ),
      _ColorSchemeField(
        label: 'Error container',
        get: (value) => value.errorContainer,
        set: (value, color) => value.copyWith(errorContainer: color),
      ),
      _ColorSchemeField(
        label: 'On error container',
        get: (value) => value.onErrorContainer,
        set: (value, color) => value.copyWith(onErrorContainer: color),
      ),
      _ColorSchemeField(
        label: 'Background',
        get: (value) => value.background,
        set: (value, color) => value.copyWith(background: color),
      ),
      _ColorSchemeField(
        label: 'On background',
        get: (value) => value.onBackground,
        set: (value, color) => value.copyWith(onBackground: color),
      ),
      _ColorSchemeField(
        label: 'Surface',
        get: (value) => value.surface,
        set: (value, color) => value.copyWith(surface: color),
      ),
      _ColorSchemeField(
        label: 'On surface',
        get: (value) => value.onSurface,
        set: (value, color) => value.copyWith(onSurface: color),
      ),
      _ColorSchemeField(
        label: 'Surface variant',
        get: (value) => value.surfaceVariant,
        set: (value, color) => value.copyWith(surfaceVariant: color),
      ),
      _ColorSchemeField(
        label: 'On surface variant',
        get: (value) => value.onSurfaceVariant,
        set: (value, color) => value.copyWith(onSurfaceVariant: color),
      ),
      _ColorSchemeField(
        label: 'Outline',
        get: (value) => value.outline,
        set: (value, color) => value.copyWith(outline: color),
      ),
      _ColorSchemeField(
        label: 'Outline variant',
        get: (value) => value.outlineVariant,
        set: (value, color) => value.copyWith(outlineVariant: color),
      ),
      _ColorSchemeField(
        label: 'Shadow',
        get: (value) => value.shadow,
        set: (value, color) => value.copyWith(shadow: color),
      ),
      _ColorSchemeField(
        label: 'Scrim',
        get: (value) => value.scrim,
        set: (value, color) => value.copyWith(scrim: color),
      ),
      _ColorSchemeField(
        label: 'Inverse surface',
        get: (value) => value.inverseSurface,
        set: (value, color) => value.copyWith(inverseSurface: color),
      ),
      _ColorSchemeField(
        label: 'On inverse surface',
        get: (value) => value.onInverseSurface,
        set: (value, color) => value.copyWith(onInverseSurface: color),
      ),
      _ColorSchemeField(
        label: 'Inverse primary',
        get: (value) => value.inversePrimary,
        set: (value, color) => value.copyWith(inversePrimary: color),
      ),
      _ColorSchemeField(
        label: 'Surface tint',
        get: (value) => value.surfaceTint,
        set: (value, color) => value.copyWith(surfaceTint: color),
      ),
    ];

class _TextThemeField {
  const _TextThemeField({required this.label, required this.get, required this.set});

  final String label;
  final TextStyle? Function(TextTheme) get;
  final TextTheme Function(TextTheme, TextStyle?) set;
}

List<_TextThemeField> _textThemeFields(TextTheme theme) => [
      _TextThemeField(
        label: 'Display large',
        get: (value) => value.displayLarge,
        set: (value, style) => value.copyWith(displayLarge: style),
      ),
      _TextThemeField(
        label: 'Display medium',
        get: (value) => value.displayMedium,
        set: (value, style) => value.copyWith(displayMedium: style),
      ),
      _TextThemeField(
        label: 'Display small',
        get: (value) => value.displaySmall,
        set: (value, style) => value.copyWith(displaySmall: style),
      ),
      _TextThemeField(
        label: 'Headline large',
        get: (value) => value.headlineLarge,
        set: (value, style) => value.copyWith(headlineLarge: style),
      ),
      _TextThemeField(
        label: 'Headline medium',
        get: (value) => value.headlineMedium,
        set: (value, style) => value.copyWith(headlineMedium: style),
      ),
      _TextThemeField(
        label: 'Headline small',
        get: (value) => value.headlineSmall,
        set: (value, style) => value.copyWith(headlineSmall: style),
      ),
      _TextThemeField(
        label: 'Title large',
        get: (value) => value.titleLarge,
        set: (value, style) => value.copyWith(titleLarge: style),
      ),
      _TextThemeField(
        label: 'Title medium',
        get: (value) => value.titleMedium,
        set: (value, style) => value.copyWith(titleMedium: style),
      ),
      _TextThemeField(
        label: 'Title small',
        get: (value) => value.titleSmall,
        set: (value, style) => value.copyWith(titleSmall: style),
      ),
      _TextThemeField(
        label: 'Body large',
        get: (value) => value.bodyLarge,
        set: (value, style) => value.copyWith(bodyLarge: style),
      ),
      _TextThemeField(
        label: 'Body medium',
        get: (value) => value.bodyMedium,
        set: (value, style) => value.copyWith(bodyMedium: style),
      ),
      _TextThemeField(
        label: 'Body small',
        get: (value) => value.bodySmall,
        set: (value, style) => value.copyWith(bodySmall: style),
      ),
      _TextThemeField(
        label: 'Label large',
        get: (value) => value.labelLarge,
        set: (value, style) => value.copyWith(labelLarge: style),
      ),
      _TextThemeField(
        label: 'Label medium',
        get: (value) => value.labelMedium,
        set: (value, style) => value.copyWith(labelMedium: style),
      ),
      _TextThemeField(
        label: 'Label small',
        get: (value) => value.labelSmall,
        set: (value, style) => value.copyWith(labelSmall: style),
      ),
    ];

class _ButtonThemeEditor extends StatelessWidget {
  const _ButtonThemeEditor({required this.label, required this.style, required this.onChanged});

  final String label;
  final ButtonStyle? style;
  final ValueChanged<ButtonStyle> onChanged;

  @override
  Widget build(BuildContext context) {
    final background = style?.backgroundColor?.resolve(const <MaterialState>{}) ??\n        Theme.of(context).colorScheme.primary;
    final foreground = style?.foregroundColor?.resolve(const <MaterialState>{}) ??\n        Theme.of(context).colorScheme.onPrimary;
    final elevation = style?.elevation?.resolve(const <MaterialState>{}) ?? 0;
    final radius = _buttonRadius(style) ?? 12;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          ColorPickerField(
            label: 'Background',
            color: background,
            onChanged: (value) => _emit(style, background: value),
          ),
          ColorPickerField(
            label: 'Foreground',
            color: foreground,
            onChanged: (value) => _emit(style, foreground: value),
          ),
          DoubleSliderField(
            label: 'Elevation',
            value: elevation,
            min: 0,
            max: 12,
            divisions: 12,
            onChanged: (value) => _emit(style, elevation: value),
          ),
          DoubleSliderField(
            label: 'Radius',
            value: radius,
            min: 0,
            max: 28,
            divisions: 28,
            onChanged: (value) => _emit(style, radius: value),
          ),
        ],
      ),
    );
  }

  void _emit(
    ButtonStyle? base, {
    Color? background,
    Color? foreground,
    double? elevation,
    double? radius,
  }) {
    final resolved = base ?? const ButtonStyle();
    onChanged(
      resolved.copyWith(
        backgroundColor: background == null ? null : MaterialStatePropertyAll(background),
        foregroundColor: foreground == null ? null : MaterialStatePropertyAll(foreground),
        elevation: elevation == null ? null : MaterialStatePropertyAll(elevation),
        shape: radius == null
            ? null
            : MaterialStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius))),
      ),
    );
  }
}

double _buttonRadius(ButtonStyle? style) {
  final shape = style?.shape?.resolve(const <MaterialState>{});
  if (shape is RoundedRectangleBorder) {
    final borderRadius = shape.borderRadius;
    if (borderRadius is BorderRadius) return borderRadius.topLeft.x;
  }
  return 12;
}

double _borderRadiusValue(InputBorder? border) {
  if (border is OutlineInputBorder) {
    return border.borderRadius.topLeft.x;
  }
  return 12;
}

Color? _borderColor(InputBorder? border) {
  if (border is OutlineInputBorder) return border.borderSide.color;
  return null;
}

double _cardRadius(ShapeBorder? shape) {
  if (shape is RoundedRectangleBorder) {
    return shape.borderRadius.topLeft.x;
  }
  return 16;
}
