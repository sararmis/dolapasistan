// Dolabım: kategori filtreleri, ızgara liste ve yeni kıyafet ekleme.
import 'package:flutter/material.dart';

import '../data/app_store.dart';
import '../models/clothing_item.dart';
import '../widgets/clothing_card.dart';
import '../widgets/empty_state.dart';
import 'add_edit_clothing_screen.dart';
import 'clothing_detail_screen.dart';

class WardrobeScreen extends StatefulWidget {
  const WardrobeScreen({super.key});

  @override
  State<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends State<WardrobeScreen> {
  ClothingCategory? _selectedCategory;

  // Seçilen kıyafetin detay sayfasını açar.
  Future<void> _openDetail(ClothingItem item) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ClothingDetailScreen(itemId: item.id),
      ),
    );
  }

  // Yeni kıyafet formunu açar.
  Future<void> _openAdd() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const AddEditClothingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = AppScope.of(context);
    final items = store.itemsByCategory(_selectedCategory);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dolabım'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        tooltip: 'Kıyafet ekle',
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: [
                _CategoryChip(
                  label: 'Tümü',
                  selected: _selectedCategory == null,
                  onTap: () => setState(() => _selectedCategory = null),
                ),
                for (final category in ClothingCategory.values)
                  _CategoryChip(
                    label: category.label,
                    selected: _selectedCategory == category,
                    onTap: () => setState(() => _selectedCategory = category),
                  ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const EmptyState(
                    icon: Icons.inventory_2_outlined,
                    title: 'Bu kategoride kıyafet yok',
                    message: 'Sağ alttaki + ile yeni parça ekleyebilirsiniz.',
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.78,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return ClothingCard(
                        item: item,
                        onTap: () => _openDetail(item),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// Yatay kaydırılan kategori filtre çipi.
class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
