// Kayıtlı veya önerilen bir kombini temsil eden model.
import 'clothing_item.dart';

class Outfit {
  const Outfit({
    required this.id,
    required this.title,
    required this.top,
    required this.bottom,
    required this.shoes,
    this.outerwear,
    required this.weatherNote,
  });

  final String id;
  final String title;
  final ClothingItem top;
  final ClothingItem bottom;
  final ClothingItem shoes;

  // Hava soğuk değilse dış giyim boş bırakılabilir.
  final ClothingItem? outerwear;
  final String weatherNote;

  // Kombindeki tüm parçaları liste olarak döndürür.
  List<ClothingItem> get pieces {
    return [
      top,
      bottom,
      shoes,
      ?outerwear,
    ];
  }

  // Kayıt veya kopyalama sırasında yeni bir kombin üretir.
  Outfit copyWith({
    String? id,
    String? title,
    ClothingItem? top,
    ClothingItem? bottom,
    ClothingItem? shoes,
    ClothingItem? outerwear,
    bool clearOuterwear = false,
    String? weatherNote,
  }) {
    return Outfit(
      id: id ?? this.id,
      title: title ?? this.title,
      top: top ?? this.top,
      bottom: bottom ?? this.bottom,
      shoes: shoes ?? this.shoes,
      outerwear: clearOuterwear ? null : (outerwear ?? this.outerwear),
      weatherNote: weatherNote ?? this.weatherNote,
    );
  }
}
