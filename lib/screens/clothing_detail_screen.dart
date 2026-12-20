// Seçilen kıyafetin büyük önizlemesi, düzenleme ve silme aksiyonları.
import 'package:flutter/material.dart';

import '../data/app_store.dart';
import '../models/clothing_item.dart';
import 'add_edit_clothing_screen.dart';

class ClothingDetailScreen extends StatelessWidget {
  const ClothingDetailScreen({super.key, required this.itemId});

  final String itemId;

  // Mevcut kayıtla düzenleme formunu açar.
  Future<void> _edit(BuildContext context, ClothingItem item) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AddEditClothingScreen(item: item),
      ),
    );
  }

  // Silmeden önce onay ister; onaylanırsa kaydı kaldırıp geri döner.
  Future<void> _confirmDelete(BuildContext context, ClothingItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Kıyafeti sil'),
          content: Text('${item.name} dolabından silinsin mi?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Sil'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) {
      return;
    }

    AppScope.of(context).deleteItem(item.id);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${item.name} silindi.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = AppScope.of(context);
    final item = store.findItem(itemId);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Kıyafet Detayı')),
        body: const Center(child: Text('Bu kıyafet artık dolapta yok.')),
      );
    }

    final iconColor = contrastOn(item.colorValue);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kıyafet Detayı'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Container(
            height: 220,
            decoration: BoxDecoration(
              color: item.colorValue,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Icon(
              clothingIconFor(item.category),
              size: 88,
              color: iconColor,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            item.name,
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          _DetailRow(label: 'Kategori', value: item.category.label),
          _DetailRow(label: 'Mevsim', value: item.season.label),
          _DetailRow(label: 'Renk', value: item.colorName),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => _edit(context, item),
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Düzenle'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => _confirmDelete(context, item),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Sil'),
          ),
        ],
      ),
    );
  }
}

// Detay satırında etiket ve değeri yan yana gösterir.
class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
