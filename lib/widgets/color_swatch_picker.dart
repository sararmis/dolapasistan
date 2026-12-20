// Kıyafet formundaki tıklanabilir renk kutucukları.
import 'package:flutter/material.dart';

import '../data/mock_data.dart';

class ColorSwatchPicker extends StatelessWidget {
  const ColorSwatchPicker({
    super.key,
    required this.selectedColorName,
    required this.onSelected,
  });

  final String selectedColorName;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final entry in AppColors.palette.entries)
          _ColorBox(
            name: entry.key,
            color: entry.value,
            selected: entry.key == selectedColorName,
            borderColor: scheme.outline,
            selectedBorderColor: scheme.primary,
            onTap: () => onSelected(entry.key),
          ),
      ],
    );
  }
}

// Tek bir renk seçeneğini kutu ve etiket olarak çizer.
class _ColorBox extends StatelessWidget {
  const _ColorBox({
    required this.name,
    required this.color,
    required this.selected,
    required this.borderColor,
    required this.selectedBorderColor,
    required this.onTap,
  });

  final String name;
  final Color color;
  final bool selected;
  final Color borderColor;
  final Color selectedBorderColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final checkColor =
        color.computeLuminance() > 0.55 ? Colors.black87 : Colors.white;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: selected ? selectedBorderColor : borderColor,
                width: selected ? 3 : 1,
              ),
            ),
            child: selected ? Icon(Icons.check, color: checkColor) : null,
          ),
          const SizedBox(height: 4),
          Text(name, style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
    );
  }
}
