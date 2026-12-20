// Kombin önerisi için renk uyumu ve profil tercihi puanlaması.
// Ana ekrandaki öneri bu sınıfı kullanır; profil değişince puanlar da değişir.
import '../models/clothing_item.dart';
import '../models/user_profile.dart';

class ColorMatcher {
  const ColorMatcher({this.profile = const UserProfile()});

  // Puanlamada dikkate alınan kullanıcı tercihleri.
  final UserProfile profile;

  // Nötr renkler diğer birçok renkle uyumlu kabul edilir.
  static const Set<String> neutrals = {
    'Siyah',
    'Beyaz',
    'Gri',
    'Lacivert',
    'Bej',
  };

  // İki parçanın kaba renk uyum puanı: aynı renk 3, nötr renk 2, diğerleri 1.
  int pairScore(ClothingItem a, ClothingItem b) {
    if (a.colorName == b.colorName) {
      return 3;
    }
    if (neutrals.contains(a.colorName) || neutrals.contains(b.colorName)) {
      return 2;
    }
    return 1;
  }

  // Tek bir parçanın profile göre puanı: sevilen renk +2, kaçınılan renk -4.
  int preferenceScore(ClothingItem item) {
    if (profile.favoriteColors.contains(item.colorName)) {
      return 2;
    }
    if (profile.avoidedColors.contains(item.colorName)) {
      return -4;
    }
    return 0;
  }

  // Üst-alt ve alt-ayakkabı uyumu ile üç parçanın tercih puanlarının toplamı.
  int outfitScore({
    required ClothingItem top,
    required ClothingItem bottom,
    required ClothingItem shoes,
  }) {
    return pairScore(top, bottom) +
        pairScore(bottom, shoes) +
        preferenceScore(top) +
        preferenceScore(bottom) +
        preferenceScore(shoes);
  }

  // Kaçınılan renkleri listeden çıkarır; hepsi kaçınılan renkse listeyi aynen bırakır.
  List<ClothingItem> withoutAvoided(List<ClothingItem> items) {
    final allowed = items
        .where((item) => !profile.avoidedColors.contains(item.colorName))
        .toList();
    return allowed.isNotEmpty ? allowed : List<ClothingItem>.of(items);
  }
}
