// Ayarlar: kayıtlı kombinler, şehir ve tema tercihleri.
import 'package:flutter/material.dart';

import '../data/app_store.dart';
import '../data/mock_data.dart';
import '../models/outfit.dart';
import '../models/user_profile.dart';
import '../widgets/empty_state.dart';
import 'profile_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  // Kayıtlı kombinin parçalarını özetleyen alt metin.
  String _outfitSubtitle(Outfit outfit) {
    final parts = [
      outfit.top.name,
      outfit.bottom.name,
      outfit.shoes.name,
      if (outfit.outerwear != null) outfit.outerwear!.name,
    ];
    return parts.join(' · ');
  }

  // Kombin detayını diyalogda gösterir.
  void _showOutfit(BuildContext context, Outfit outfit) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(outfit.title),
          content: Text(
            '${_outfitSubtitle(outfit)}\n\n${outfit.weatherNote}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Kapat'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = AppScope.of(context);
    final outfits = store.savedOutfits;
    final profile = store.profile;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            'Profil',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text(profile.isEmpty ? 'Profil oluşturun' : profile.name),
              subtitle: Text(
                profile.isEmpty
                    ? 'Adınızı ve renk tercihlerinizi ekleyin.'
                    : 'Stil: ${profile.style.label}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Görünüm',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text('Açık'),
                    icon: Icon(Icons.light_mode_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text('Koyu'),
                    icon: Icon(Icons.dark_mode_outlined),
                  ),
                ],
                selected: {
                  store.themeMode == ThemeMode.dark
                      ? ThemeMode.dark
                      : ThemeMode.light,
                },
                onSelectionChanged: (selection) {
                  store.setThemeMode(selection.first);
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Varsayılan şehir',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            key: ValueKey(store.defaultCity),
            initialValue: store.defaultCity,
            decoration: const InputDecoration(
              labelText: 'Şehir',
            ),
            items: [
              for (final city in MockData.cities)
                DropdownMenuItem(value: city, child: Text(city)),
            ],
            onChanged: (value) {
              if (value != null) {
                store.setDefaultCity(value);
              }
            },
          ),
          const SizedBox(height: 8),
          Text(
            'Hava kartı seçilen şehrin örnek verisini kullanır.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
          Text(
            'Kayıtlı kombinler',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          if (outfits.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: EmptyState(
                icon: Icons.bookmark_border,
                title: 'Henüz kayıtlı kombin yok',
                message: 'Kombin sekmesinden beğendiğiniz öneriyi kaydedin.',
              ),
            )
          else
            ...outfits.map(
              (outfit) => Card(
                child: ListTile(
                  leading: const Icon(Icons.style_outlined),
                  title: Text(outfit.title),
                  subtitle: Text(
                    _outfitSubtitle(outfit),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: IconButton(
                    tooltip: 'Kombini sil',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () {
                      store.deleteOutfit(outfit.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Kombin silindi.')),
                      );
                    },
                  ),
                  onTap: () => _showOutfit(context, outfit),
                ),
              ),
            ),
          const SizedBox(height: 24),
          Text(
            'Uygulama',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('DolapAsistanı'),
              subtitle: Text('Aşama 1 · Temel arayüz ve navigasyon'),
            ),
          ),
        ],
      ),
    );
  }
}
