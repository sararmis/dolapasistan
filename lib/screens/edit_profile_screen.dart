// Profil oluşturma ve düzenleme formu.
// Mevcut profili parametre olarak alır, kaydedilen profili Navigator.pop ile geri döndürür.
import 'package:flutter/material.dart';

import '../models/user_profile.dart';
import '../widgets/color_multi_picker.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.initial});

  // Önceki ekrandan gelen profil; boşsa yeni profil oluşturulur.
  final UserProfile initial;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late StylePreference _style;
  late Set<String> _favorites;
  late Set<String> _avoided;

  // Türkçe harfler dahil yalnızca harf ve boşluk kabul eder.
  static final RegExp _nameChars = RegExp(r'^[a-zA-ZçğıöşüÇĞİÖŞÜ\s]+$');

  @override
  void initState() {
    super.initState();
    final profile = widget.initial;
    _nameController = TextEditingController(text: profile.name);
    _style = profile.style;
    _favorites = Set<String>.of(profile.favoriteColors);
    _avoided = Set<String>.of(profile.avoidedColors);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  // Ad alanının kurallarını denetler; hata yoksa null döner.
  String? _validateName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) {
      return 'Ad boş bırakılamaz.';
    }
    if (name.length < 2) {
      return 'Adınızı en az 2 harfle yazın.';
    }
    if (name.length > 30) {
      return 'Adınızı en fazla 30 karakterle yazın.';
    }
    if (!_nameChars.hasMatch(name)) {
      return 'Adınızda yalnızca harf ve boşluk kullanın.';
    }
    return null;
  }

  // Formu doğrular ve yeni profili önceki ekrana geri gönderir.
  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final updated = widget.initial.copyWith(
      name: _nameController.text.trim(),
      style: _style,
      favoriteColors: _favorites,
      avoidedColors: _avoided,
    );
    Navigator.of(context).pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final sectionStyle = textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.initial.isEmpty ? 'Profil Oluştur' : 'Profili Düzenle',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.done,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Ad',
                hintText: 'Örn. Ahmet',
                helperText: '2-30 harf',
              ),
              validator: _validateName,
            ),
            const SizedBox(height: 24),
            Text('Stil', style: sectionStyle),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final style in StylePreference.values)
                  ChoiceChip(
                    label: Text(style.label),
                    selected: _style == style,
                    onSelected: (_) => setState(() => _style = style),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Sevdiğiniz Renkler', style: sectionStyle),
            const SizedBox(height: 4),
            Text(
              'Kombin önerisi bu renkleri öne çıkarır.',
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            // Seçim kuralını Form'a bağlamak için FormField kullanılır.
            FormField<Set<String>>(
              initialValue: _favorites,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'En az bir renk seçin.';
                }
                return null;
              },
              builder: (field) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ColorMultiPicker(
                      selected: _favorites,
                      disabled: _avoided,
                      onChanged: (next) {
                        setState(() => _favorites = next);
                        field.didChange(next);
                      },
                    ),
                    if (field.hasError)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          field.errorText!,
                          style: textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Text('Kaçındığınız Renkler', style: sectionStyle),
            const SizedBox(height: 4),
            Text(
              'Bu renkler, dolapta başka seçenek varken öneriye girmez. '
              'Sevdiğiniz renkler bu listede seçilemez.',
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            ColorMultiPicker(
              selected: _avoided,
              disabled: _favorites,
              onChanged: (next) => setState(() => _avoided = next),
            ),
            const SizedBox(height: 28),
            FilledButton(onPressed: _save, child: const Text('Kaydet')),
          ],
        ),
      ),
    );
  }
}
