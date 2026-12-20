// Dolaptaki tek bir kıyafeti temsil eden model.
import 'package:flutter/material.dart';

// Kıyafet kategorileri: dolaptaki ürünleri gruplamak için kullanılır.
enum ClothingCategory { ust, alt, ayakkabi, disGiyim }

// Mevsim bilgisi: kombin önerisinde hava durumu ile eşleştirilir.
enum Season { yazlik, kislik, mevsimlik }

// Kategori etiketini kullanıcıya gösterilecek Türkçe metne çevirir.
extension ClothingCategoryLabel on ClothingCategory {
  String get label {
    switch (this) {
      case ClothingCategory.ust:
        return 'Üst';
      case ClothingCategory.alt:
        return 'Alt';
      case ClothingCategory.ayakkabi:
        return 'Ayakkabı';
      case ClothingCategory.disGiyim:
        return 'Dış Giyim';
    }
  }
}

// Mevsim etiketini kullanıcıya gösterilecek Türkçe metne çevirir.
extension SeasonLabel on Season {
  String get label {
    switch (this) {
      case Season.yazlik:
        return 'Yazlık';
      case Season.kislik:
        return 'Kışlık';
      case Season.mevsimlik:
        return 'Mevsimlik';
    }
  }
}

class ClothingItem {
  const ClothingItem({
    required this.id,
    required this.name,
    required this.category,
    required this.season,
    required this.colorName,
    required this.colorValue,
    required this.imagePlaceholder,
  });

  final String id;
  final String name;
  final ClothingCategory category;
  final Season season;
  final String colorName;
  final Color colorValue;

  // Gerçek fotoğraf yerine kullanılan ikon adı / yer tutucu.
  final String imagePlaceholder;

  // Mevcut kaydı güncellerken yeni bir kopya üretir.
  ClothingItem copyWith({
    String? id,
    String? name,
    ClothingCategory? category,
    Season? season,
    String? colorName,
    Color? colorValue,
    String? imagePlaceholder,
  }) {
    return ClothingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      season: season ?? this.season,
      colorName: colorName ?? this.colorName,
      colorValue: colorValue ?? this.colorValue,
      imagePlaceholder: imagePlaceholder ?? this.imagePlaceholder,
    );
  }
}

// Kategoriye göre yer tutucu ikonu seçer.
IconData clothingIconFor(ClothingCategory category) {
  switch (category) {
    case ClothingCategory.ust:
      return Icons.checkroom;
    case ClothingCategory.alt:
      return Icons.straighten;
    case ClothingCategory.ayakkabi:
      return Icons.ice_skating;
    case ClothingCategory.disGiyim:
      return Icons.umbrella;
  }
}

// Açık renklerde koyu, koyu renklerde açık ikon kullanır.
Color contrastOn(Color background) {
  return background.computeLuminance() > 0.55 ? Colors.black87 : Colors.white;
}
