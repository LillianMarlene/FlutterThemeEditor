import 'package:flutter/material.dart';

import 'color_picker_field.dart';
import 'double_slider_field.dart';
import 'dropdown_field.dart';

class TextStyleEditor extends StatelessWidget {
  const TextStyleEditor({
    super.key,
    required this.label,
    required this.style,
    required this.onChanged,
  });

  final String label;
  final TextStyle? style;
  final ValueChanged<TextStyle?> onChanged;

  @override
  Widget build(BuildContext context) {
    final resolved = style ?? const TextStyle();
    final fontWeight = resolved.fontWeight ?? FontWeight.w400;
    final fontSize = resolved.fontSize ?? 14;
    final letterSpacing = resolved.letterSpacing ?? 0;
    final height = resolved.height ?? 1.2;
    final color = resolved.color ?? Theme.of(context).colorScheme.onSurface;
    final fontStyle = resolved.fontStyle ?? FontStyle.normal;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Text('The quick brown fox jumps over the lazy dog', style: resolved),
        const SizedBox(height: 12),
        DoubleSliderField(
          label: 'Font size',
          value: fontSize,
          min: 8,
          max: 64,
          divisions: 56,
          onChanged: (value) => _emit(resolved.copyWith(fontSize: value)),
        ),
        DoubleSliderField(
          label: 'Letter spacing',
          value: letterSpacing,
          min: -1,
          max: 5,
          divisions: 60,
          onChanged: (value) => _emit(resolved.copyWith(letterSpacing: value)),
        ),
        DoubleSliderField(
          label: 'Line height',
          value: height,
          min: 0.8,
          max: 2.0,
          divisions: 60,
          onChanged: (value) => _emit(resolved.copyWith(height: value)),
        ),
        const SizedBox(height: 8),
        DropdownField<FontWeight>(
          label: 'Font weight',
          value: fontWeight,
          items: _fontWeights
              .map((weight) => DropdownMenuItem(value: weight, child: Text(_weightLabel(weight))))
              .toList(),
          onChanged: (value) {
            if (value != null) _emit(resolved.copyWith(fontWeight: value));
          },
        ),
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: const Text('Italic'),
          value: fontStyle == FontStyle.italic,
          onChanged: (value) =>
              _emit(resolved.copyWith(fontStyle: value ? FontStyle.italic : FontStyle.normal)),
        ),
        ColorPickerField(
          label: 'Text color',
          color: color,
          onChanged: (value) => _emit(resolved.copyWith(color: value)),
        ),
      ],
    );
  }

  void _emit(TextStyle style) => onChanged(style);

  static String _weightLabel(FontWeight weight) {
    switch (weight) {
      case FontWeight.w100:
        return 'w100';
      case FontWeight.w200:
        return 'w200';
      case FontWeight.w300:
        return 'w300';
      case FontWeight.w400:
        return 'w400';
      case FontWeight.w500:
        return 'w500';
      case FontWeight.w600:
        return 'w600';
      case FontWeight.w700:
        return 'w700';
      case FontWeight.w800:
        return 'w800';
      case FontWeight.w900:
        return 'w900';
    }
    return 'w400';
  }
}

const List<FontWeight> _fontWeights = [
  FontWeight.w100,
  FontWeight.w200,
  FontWeight.w300,
  FontWeight.w400,
  FontWeight.w500,
  FontWeight.w600,
  FontWeight.w700,
  FontWeight.w800,
  FontWeight.w900,
];
