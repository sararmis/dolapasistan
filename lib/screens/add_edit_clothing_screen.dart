// Kıyafet ekleme ve düzenleme formu.
import 'package:flutter/material.dart';

import '../data/app_store.dart';
import '../data/mock_data.dart';
import '../models/clothing_item.dart';
import '../widgets/color_swatch_picker.dart';

class AddEditClothingScreen extends StatefulWidget {
  const AddEditClothingScreen({super.key, this.item});

  // Doluysa düzenleme, boşsa yeni kayıt modudur.
  final ClothingItem? item;

  @override
  State<AddEditClothingScreen> createState() => _AddEditClothingScreenState();
}

class _AddEditClothingScreenState extends State<AddEditClothingScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late ClothingCategory _category;
  late Season _season;
  late String _colorName;

  bool get _isEditing => widget.item != null;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    _nameController = TextEditingController(text: item?.name ?? '');
    _category = item?.category ?? ClothingCategory.ust;
    _season = item?.season ?? Season.mevsimlik;
    _colorName = item?.colorName ?? 'Siyah';
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  // Kategoriye göre yer tutucu ikon adını seçer.
  String _placeholderFor(ClothingCategory category) {
    switch (category) {
      case ClothingCategory.ust:
        return 'checkroom';
      case ClothingCategory.alt:
        return 'straighten';
      case ClothingCategory.ayakkabi:
        return 'ice_skating';
      case ClothingCategory.disGiyim:
        return 'umbrella';
    }
  }

  // Formu doğrular, kaydı yazar ve önceki ekrana döner.
  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final store = AppScope.of(context);
    final name = _nameController.text.trim();
    final colorValue = AppColors.of(_colorName);

    if (_isEditing) {
      store.updateItem(
        widget.item!.copyWith(
          name: name,
          category: _category,
          season: _season,
          colorName: _colorName,
          colorValue: colorValue,
          imagePlaceholder: _placeholderFor(_category),
        ),
      );
    } else {
      store.addItem(
        ClothingItem(
          id: store.nextId('c'),
          name: name,
          category: _category,
          season: _season,
          colorName: _colorName,
          colorValue: colorValue,
          imagePlaceholder: _placeholderFor(_category),
        ),
      );
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Kıyafeti Düzenle' : 'Kıyafet Ekle'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Kıyafet Adı',
                hintText: 'Örn. Lacivert gömlek',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Kıyafet adı boş bırakılamaz.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<ClothingCategory>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Kategori'),
              items: [
                for (final category in ClothingCategory.values)
                  DropdownMenuItem(
                    value: category,
                    child: Text(category.label),
                  ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _category = value);
                }
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<Season>(
              initialValue: _season,
              decoration: const InputDecoration(labelText: 'Mevsim'),
              items: [
                for (final season in Season.values)
                  DropdownMenuItem(
                    value: season,
                    child: Text(season.label),
                  ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _season = value);
                }
              },
            ),
            const SizedBox(height: 20),
            Text(
              'Renk',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 10),
            ColorSwatchPicker(
              selectedColorName: _colorName,
              onSelected: (name) => setState(() => _colorName = name),
            ),
            const SizedBox(height: 28),
            FilledButton(
              onPressed: _save,
              child: const Text('Kaydet'),
            ),
          ],
        ),
      ),
    );
  }
}
