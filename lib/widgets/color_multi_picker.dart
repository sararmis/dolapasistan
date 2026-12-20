// Birden fazla renk seçilebilen çip listesi (profil formunda iki kez kullanılır).
import 'package:flutter/material.dart';

import '../data/mock_data.dart';

class ColorMultiPicker extends StatelessWidget {
  const ColorMultiPicker({
    super.key,
    required this.selected,
    required this.onChanged,
    this.disabled = const {},
  });

  // Şu an seçili renk adları.
  final Set<String> selected;

  // Seçim değişince yeni kümeyi üst widget'a bildirir.
  final ValueChanged<Set<String>> onChanged;

  // Diğer listede seçili olduğu için burada seçilemeyen renkler.
  final Set<String> disabled;

  // Çipe dokununca rengi kümeye ekler veya kümeden çıkarır.
  void _toggle(String colorName, bool isSelected) {
    final next = Set<String>.of(selected);
    if (isSelected) {
      next.add(colorName);
    } else {
      next.remove(colorName);
    }
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final entry in AppColors.palette.entries)
          FilterChip(
            avatar: ColorDot(color: entry.value),
            label: Text(entry.key),
            selected: selected.contains(entry.key),
            // Diğer listede seçiliyse çip pasif olur; böylece çelişki oluşmaz.
            onSelected: disabled.contains(entry.key)
                ? null
                : (isSelected) => _toggle(entry.key, isSelected),
          ),
      ],
    );
  }
}

// Çiplerde ve profil özetinde kullanılan küçük renk dairesi.
class ColorDot extends StatelessWidget {
  const ColorDot({super.key, required this.color, this.size = 18});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
    );
  }
}
