import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class ColorPickerField extends StatelessWidget {
  const ColorPickerField({
    super.key,
    required this.label,
    required this.color,
    required this.onChanged,
    this.showAlpha = false,
  });

  final String label;
  final Color color;
  final ValueChanged<Color> onChanged;
  final bool showAlpha;

  @override
  Widget build(BuildContext context) {
    final colorValue = '#${color.value.toRadixString(16).padLeft(8, '0').toUpperCase()}';
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      subtitle: Text(colorValue),
      leading: CircleAvatar(backgroundColor: color),
      trailing: const Icon(Icons.color_lens_outlined),
      onTap: () => _openPicker(context),
    );
  }

  void _openPicker(BuildContext context) {
    Color draft = color;
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(label),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: draft,
              onColorChanged: (value) => draft = value,
              enableAlpha: showAlpha,
              displayThumbColor: true,
              labelTypes: const [],
              portraitOnly: true,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                onChanged(draft);
              },
              child: const Text('Select'),
            ),
          ],
        );
      },
    );
  }
}
