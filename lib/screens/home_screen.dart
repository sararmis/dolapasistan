// Bugünün kombini: hava kartı, önerilen parçalar ve kayıt aksiyonları.
import 'dart:math';

import 'package:flutter/material.dart';

import '../data/app_store.dart';
import '../models/clothing_item.dart';
import '../models/outfit.dart';
import '../models/user_profile.dart';
import '../models/weather_info.dart';
import '../services/color_matcher.dart';
import '../widgets/empty_state.dart';
import '../widgets/outfit_piece_card.dart';
import '../widgets/weather_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Outfit? _suggested;
  int _suggestionSeed = 0;
  final Random _random = Random();

  // Renk uyumunu ve profil tercihlerini puanlayan servis.
  ColorMatcher _matcher = const ColorMatcher();

  // Önerinin hangi profile göre üretildiği; profil değişince öneri yenilenir.
  UserProfile? _profileForSuggestion;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _suggested ??= _buildSuggestion(AppScope.of(context));
  }

  // Dolaptan kategori, mevsim ve renk uyumuna göre kombin üretir.
  Outfit? _buildSuggestion(AppStore store) {
    _matcher = ColorMatcher(profile: store.profile);
    _profileForSuggestion = store.profile;
    final weather = store.weather;
    final tops = _candidates(store, ClothingCategory.ust, weather);
    final bottoms = _candidates(store, ClothingCategory.alt, weather);
    final shoes = _candidates(store, ClothingCategory.ayakkabi, weather);
    final outerwear = _candidates(store, ClothingCategory.disGiyim, weather);

    if (tops.isEmpty || bottoms.isEmpty || shoes.isEmpty) {
      return null;
    }

    // Farklı kombinler için adayları karıştırır.
    tops.shuffle(_random);
    bottoms.shuffle(_random);
    shoes.shuffle(_random);
    outerwear.shuffle(_random);

    final ranked = <({ClothingItem top, ClothingItem bottom, ClothingItem shoes, int score})>[];
    for (final top in tops) {
      for (final bottom in bottoms) {
        for (final shoe in shoes) {
          ranked.add((
            top: top,
            bottom: bottom,
            shoes: shoe,
            score: _matcher.outfitScore(top: top, bottom: bottom, shoes: shoe),
          ));
        }
      }
    }
    ranked.sort((a, b) => b.score.compareTo(a.score));

    // En uyumlu adaylar arasından tohuma göre farklı bir kombin seçer.
    final poolSize = ranked.length < 5 ? ranked.length : 5;
    final picked = ranked[_suggestionSeed % poolSize];
    final bestTop = picked.top;
    final bestBottom = picked.bottom;
    final bestShoes = picked.shoes;

    ClothingItem? selectedOuter;
    if (weather.isCold && outerwear.isNotEmpty) {
      selectedOuter = outerwear.firstWhere(
        (item) => _matcher.pairScore(bestTop, item) >= 1,
        orElse: () => outerwear.first,
      );
    }

    return Outfit(
      id: 'suggest_$_suggestionSeed',
      title: 'Bugünün Kombini',
      top: bestTop,
      bottom: bestBottom,
      shoes: bestShoes,
      outerwear: selectedOuter,
      weatherNote: weather.seasonAdvice,
    );
  }

  // Mevsime uyan parçaları öne alır; yoksa tüm kategoriyi kullanır.
  List<ClothingItem> _candidates(
    AppStore store,
    ClothingCategory category,
    WeatherInfo weather,
  ) {
    final all = store.itemsByCategory(category);
    final preferredSeason = weather.temperatureC >= 20
        ? Season.yazlik
        : weather.temperatureC <= 13
            ? Season.kislik
            : Season.mevsimlik;

    final matched = all
        .where(
          (item) =>
              item.season == preferredSeason || item.season == Season.mevsimlik,
        )
        .toList();
    // Profilde kaçınılan renkler, başka seçenek varsa adaylardan çıkarılır.
    return _matcher.withoutAvoided(
      matched.isNotEmpty ? matched : List<ClothingItem>.from(all),
    );
  }

  // Yeni bir kombin üretip ekranı yeniler.
  void _suggestNew() {
    setState(() {
      _suggestionSeed += 1;
      _suggested = _buildSuggestion(AppScope.of(context));
    });
  }

  // Mevcut öneriyi kayıtlı kombinlere ekler.
  void _saveOutfit() {
    final outfit = _suggested;
    if (outfit == null) {
      return;
    }

    final store = AppScope.of(context);
    store.saveOutfit(
      outfit.copyWith(
        id: store.nextId('o'),
        title: 'Kayıtlı Kombin ${store.savedOutfits.length + 1}',
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Kombin kaydedildi.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = AppScope.of(context);
    final weather = store.weather;

    // Şehir değişince veya silinen parça kalınca öneriyi yeniler.
    final suggestionStale = _suggested != null &&
        (_suggested!.weatherNote != weather.seasonAdvice ||
            !identical(_profileForSuggestion, store.profile) ||
            store.findItem(_suggested!.top.id) == null ||
            store.findItem(_suggested!.bottom.id) == null ||
            store.findItem(_suggested!.shoes.id) == null);
    if (suggestionStale || (_suggested == null && store.items.isNotEmpty)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        setState(() {
          _suggested = _buildSuggestion(store);
        });
      });
    }

    final outfit = _suggested;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bugünün Kombini'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          WeatherCard(weather: weather),
          const SizedBox(height: 20),
          Text(
            'Önerilen kombin',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          if (outfit == null)
            const EmptyState(
              icon: Icons.checkroom_outlined,
              title: 'Kombin için parça eksik',
              message:
                  'Dolabınıza en az bir üst, bir alt ve bir ayakkabı ekleyin.',
            )
          else ...[
            OutfitPieceCard(roleLabel: 'Üst', item: outfit.top),
            OutfitPieceCard(roleLabel: 'Alt', item: outfit.bottom),
            OutfitPieceCard(roleLabel: 'Ayakkabı', item: outfit.shoes),
            if (outfit.outerwear != null)
              OutfitPieceCard(
                roleLabel: 'Dış Giyim',
                item: outfit.outerwear!,
              ),
            const SizedBox(height: 8),
            Text(
              outfit.weatherNote,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _suggestNew,
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Yeni Kombin Öner'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _saveOutfit,
              icon: const Icon(Icons.bookmark_add_outlined),
              label: const Text('Kombini Kaydet'),
            ),
          ],
        ],
      ),
    );
  }
}
