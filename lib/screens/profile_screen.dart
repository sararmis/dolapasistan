// Profilim: kullanıcının adı, stili ve renk tercihlerinin özeti.
import 'package:flutter/material.dart';

import '../data/app_store.dart';
import '../data/mock_data.dart';
import '../models/user_profile.dart';
import '../widgets/color_multi_picker.dart';
import '../widgets/empty_state.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Düzenleme formunu açar, dönen profili kaydeder.
  Future<void> _openEditor(BuildContext context) async {
    final store = AppScope.of(context);
    final messenger = ScaffoldMessenger.of(context);

    // Mevcut profil forma gönderilir; form kaydedilen profili geri döndürür.
    final updated = await Navigator.of(context).push<UserProfile>(
      MaterialPageRoute(
        builder: (_) => EditProfileScreen(initial: store.profile),
      ),
    );

    // Kullanıcı kaydetmeden geri döndüyse null gelir.
    if (updated == null) {
      return;
    }
    store.updateProfile(updated);
    messenger.showSnackBar(const SnackBar(content: Text('Profil kaydedildi.')));
  }

  @override
  Widget build(BuildContext context) {
    final profile = AppScope.of(context).profile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profilim'),
        actions: [
          if (!profile.isEmpty)
            IconButton(
              tooltip: 'Profili düzenle',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _openEditor(context),
            ),
        ],
      ),
      body: profile.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const EmptyState(
                    icon: Icons.person_outline,
                    title: 'Profil henüz oluşturulmadı',
                    message:
                        'Adınızı ve renk tercihlerinizi ekleyin; kombin önerileri buna göre şekillensin.',
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => _openEditor(context),
                    child: const Text('Profil Oluştur'),
                  ),
                ],
              ),
            )
          : _ProfileSummary(
              profile: profile,
              onEdit: () => _openEditor(context),
            ),
    );
  }
}

// Dolu profilin ad, stil ve renk özetini gösterir.
class _ProfileSummary extends StatelessWidget {
  const _ProfileSummary({required this.profile, required this.onEdit});

  final UserProfile profile;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final sectionStyle = textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w800,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: scheme.primaryContainer,
                  foregroundColor: scheme.onPrimaryContainer,
                  child: Text(
                    profile.initials,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Stil: ${profile.style.label}',
                        style: textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text('Sevdiğiniz Renkler', style: sectionStyle),
        const SizedBox(height: 8),
        _ColorList(colors: profile.favoriteColors),
        const SizedBox(height: 20),
        Text('Kaçındığınız Renkler', style: sectionStyle),
        const SizedBox(height: 8),
        _ColorList(colors: profile.avoidedColors),
        const SizedBox(height: 20),
        Text(
          'Kombin önerisi sevdiğiniz renkleri öne çıkarır, '
          'kaçındığınız renkleri dolapta başka seçenek varken kullanmaz.',
          style: textTheme.bodySmall,
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: onEdit,
          icon: const Icon(Icons.edit_outlined),
          label: const Text('Profili Düzenle'),
        ),
      ],
    );
  }
}

// Renk adlarını küçük renk daireli çipler olarak listeler.
class _ColorList extends StatelessWidget {
  const _ColorList({required this.colors});

  final Set<String> colors;

  @override
  Widget build(BuildContext context) {
    if (colors.isEmpty) {
      return Text('Seçilmedi', style: Theme.of(context).textTheme.bodyMedium);
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final name in colors)
          Chip(
            avatar: ColorDot(color: AppColors.of(name)),
            label: Text(name),
          ),
      ],
    );
  }
}
