// Aşama 1 bellek deposu: kıyafet, kombin, tema ve şehir bilgisini tutar.
// Kalıcı kayıt (SQLite / SharedPreferences) sonraki aşamada eklenecek.
import 'package:flutter/material.dart';

import '../models/clothing_item.dart';
import '../models/outfit.dart';
import '../models/user_profile.dart';
import '../models/weather_info.dart';
import 'mock_data.dart';

class AppStore extends ChangeNotifier {
  AppStore() {
    _items = MockData.clothingItems();
    _savedOutfits = MockData.savedOutfits(_items);
    _idSeq = 100;
  }

  late List<ClothingItem> _items;
  late List<Outfit> _savedOutfits;
  late int _idSeq;

  ThemeMode themeMode = ThemeMode.light;
  String defaultCity = 'Çorum';

  // Kullanıcı profili: ad, stil ve renk tercihleri (Aşama 1'de bellekte).
  UserProfile profile = const UserProfile();

  List<ClothingItem> get items => List.unmodifiable(_items);
  List<Outfit> get savedOutfits => List.unmodifiable(_savedOutfits);

  // Seçili şehre ait örnek hava durumunu döndürür.
  WeatherInfo get weather => MockData.weatherForCity(defaultCity);

  // Yeni kayıtlar için benzersiz kimlik üretir.
  String nextId(String prefix) {
    _idSeq += 1;
    return '$prefix$_idSeq';
  }

  // Açık / koyu tema tercihini günceller.
  void setThemeMode(ThemeMode mode) {
    themeMode = mode;
    notifyListeners();
  }

  // Varsayılan şehri değiştirir; hava kartı buna göre yenilenir.
  void setDefaultCity(String city) {
    defaultCity = city;
    notifyListeners();
  }

  // Profili günceller; kombin önerisi yeni tercihlere göre yenilenir.
  void updateProfile(UserProfile updated) {
    profile = updated;
    notifyListeners();
  }

  // Kategori filtresine göre dolap listesini döndürür.
  List<ClothingItem> itemsByCategory(ClothingCategory? category) {
    if (category == null) {
      return items;
    }
    return _items.where((item) => item.category == category).toList();
  }

  ClothingItem? findItem(String id) {
    for (final item in _items) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }

  // Yeni kıyafeti listenin başına ekler.
  void addItem(ClothingItem item) {
    _items = [item, ..._items];
    notifyListeners();
  }

  // Mevcut kıyafeti günceller ve kayıtlı kombinlerdeki kopyaları eşitler.
  void updateItem(ClothingItem updated) {
    _items = [
      for (final item in _items)
        if (item.id == updated.id) updated else item,
    ];
    _savedOutfits = [
      for (final outfit in _savedOutfits) _syncOutfit(outfit, updated),
    ];
    notifyListeners();
  }

  // Kıyafeti dolaptan siler; o parçayı içeren kayıtlı kombinleri de kaldırır.
  void deleteItem(String id) {
    _items = _items.where((item) => item.id != id).toList();
    _savedOutfits = _savedOutfits.where((outfit) {
      return outfit.top.id != id &&
          outfit.bottom.id != id &&
          outfit.shoes.id != id &&
          outfit.outerwear?.id != id;
    }).toList();
    notifyListeners();
  }

  // Önerilen kombini kayıtlı kombinler listesine ekler.
  void saveOutfit(Outfit outfit) {
    _savedOutfits = [outfit, ..._savedOutfits];
    notifyListeners();
  }

  // Kayıtlı kombini listeden çıkarır.
  void deleteOutfit(String id) {
    _savedOutfits = _savedOutfits.where((outfit) => outfit.id != id).toList();
    notifyListeners();
  }

  // Güncellenen kıyafet kaydını kombin içindeki referanslara yansıtır.
  Outfit _syncOutfit(Outfit outfit, ClothingItem updated) {
    ClothingItem replace(ClothingItem current) {
      return current.id == updated.id ? updated : current;
    }

    return outfit.copyWith(
      top: replace(outfit.top),
      bottom: replace(outfit.bottom),
      shoes: replace(outfit.shoes),
      outerwear: outfit.outerwear == null ? null : replace(outfit.outerwear!),
    );
  }
}

// Alt ekranların AppStore'a erişmesi için InheritedNotifier sarmalayıcısı.
class AppScope extends InheritedNotifier<AppStore> {
  const AppScope({
    super.key,
    required AppStore store,
    required super.child,
  }) : super(notifier: store);

  // Bağlamdan mağazayı okur; yoksa anlaşılır bir hata fırlatır.
  static AppStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope bulunamadı');
    return scope!.notifier!;
  }
}
