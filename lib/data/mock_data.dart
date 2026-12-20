// Aşama 1 için bellekte tutulan örnek kıyafet, kombin ve hava verileri.
import 'package:flutter/material.dart';

import '../models/clothing_item.dart';
import '../models/outfit.dart';
import '../models/weather_info.dart';

// Formda seçilebilecek sabit renk paleti.
class AppColors {
  static const Map<String, Color> palette = {
    'Siyah': Color(0xFF1C1C1C),
    'Beyaz': Color(0xFFF4F1EA),
    'Lacivert': Color(0xFF1B365D),
    'Gri': Color(0xFF6E7681),
    'Bej': Color(0xFFD8C3A5),
    'Kahverengi': Color(0xFF6F4E37),
    'Haki': Color(0xFF6B7C4A),
    'Bordo': Color(0xFF7A2433),
  };

  // Renk adına karşılık gelen Color değerini döndürür.
  static Color of(String colorName) {
    return palette[colorName] ?? const Color(0xFF1C1C1C);
  }
}

class MockData {
  // Uygulama açılışında kullanılan örnek dolap listesi.
  static List<ClothingItem> clothingItems() {
    return [
      const ClothingItem(
        id: 'c1',
        name: 'Beyaz Basic Tişört',
        category: ClothingCategory.ust,
        season: Season.yazlik,
        colorName: 'Beyaz',
        colorValue: Color(0xFFF4F1EA),
        imagePlaceholder: 'checkroom',
      ),
      const ClothingItem(
        id: 'c2',
        name: 'Lacivert Oxford Gömlek',
        category: ClothingCategory.ust,
        season: Season.mevsimlik,
        colorName: 'Lacivert',
        colorValue: Color(0xFF1B365D),
        imagePlaceholder: 'checkroom',
      ),
      const ClothingItem(
        id: 'c3',
        name: 'Gri Yün Kazak',
        category: ClothingCategory.ust,
        season: Season.kislik,
        colorName: 'Gri',
        colorValue: Color(0xFF6E7681),
        imagePlaceholder: 'checkroom',
      ),
      const ClothingItem(
        id: 'c4',
        name: 'Bordo Triko',
        category: ClothingCategory.ust,
        season: Season.kislik,
        colorName: 'Bordo',
        colorValue: Color(0xFF7A2433),
        imagePlaceholder: 'checkroom',
      ),
      const ClothingItem(
        id: 'c5',
        name: 'Siyah Slim Jean',
        category: ClothingCategory.alt,
        season: Season.mevsimlik,
        colorName: 'Siyah',
        colorValue: Color(0xFF1C1C1C),
        imagePlaceholder: 'straighten',
      ),
      const ClothingItem(
        id: 'c6',
        name: 'Bej Chino Pantolon',
        category: ClothingCategory.alt,
        season: Season.yazlik,
        colorName: 'Bej',
        colorValue: Color(0xFFD8C3A5),
        imagePlaceholder: 'straighten',
      ),
      const ClothingItem(
        id: 'c7',
        name: 'Haki Kargo Pantolon',
        category: ClothingCategory.alt,
        season: Season.mevsimlik,
        colorName: 'Haki',
        colorValue: Color(0xFF6B7C4A),
        imagePlaceholder: 'straighten',
      ),
      const ClothingItem(
        id: 'c8',
        name: 'Beyaz Spor Ayakkabı',
        category: ClothingCategory.ayakkabi,
        season: Season.yazlik,
        colorName: 'Beyaz',
        colorValue: Color(0xFFF4F1EA),
        imagePlaceholder: 'ice_skating',
      ),
      const ClothingItem(
        id: 'c9',
        name: 'Kahverengi Deri Bot',
        category: ClothingCategory.ayakkabi,
        season: Season.kislik,
        colorName: 'Kahverengi',
        colorValue: Color(0xFF6F4E37),
        imagePlaceholder: 'ice_skating',
      ),
      const ClothingItem(
        id: 'c10',
        name: 'Lacivert Mevsimlik Ceket',
        category: ClothingCategory.disGiyim,
        season: Season.mevsimlik,
        colorName: 'Lacivert',
        colorValue: Color(0xFF1B365D),
        imagePlaceholder: 'umbrella',
      ),
      const ClothingItem(
        id: 'c11',
        name: 'Siyah Yün Kaban',
        category: ClothingCategory.disGiyim,
        season: Season.kislik,
        colorName: 'Siyah',
        colorValue: Color(0xFF1C1C1C),
        imagePlaceholder: 'umbrella',
      ),
    ];
  }

  // Daha önce kaydedilmiş örnek kombinler.
  static List<Outfit> savedOutfits(List<ClothingItem> items) {
    ClothingItem byId(String id) => items.firstWhere((item) => item.id == id);

    return [
      Outfit(
        id: 'o1',
        title: 'Ofis Günü',
        top: byId('c2'),
        bottom: byId('c5'),
        shoes: byId('c9'),
        outerwear: byId('c10'),
        weatherNote: 'Serin ve parçalı bulutlu; katmanlı giyinin.',
      ),
      Outfit(
        id: 'o2',
        title: 'Hafta Sonu Rahat',
        top: byId('c1'),
        bottom: byId('c6'),
        shoes: byId('c8'),
        weatherNote: 'Ilık hava; hafif kumaşlar yeterli.',
      ),
      Outfit(
        id: 'o3',
        title: 'Kış Akşamı',
        top: byId('c4'),
        bottom: byId('c5'),
        shoes: byId('c9'),
        outerwear: byId('c11'),
        weatherNote: 'Soğuk hava; kaban ve bot tercih edin.',
      ),
    ];
  }

  // Ayarlardan seçilen şehre göre örnek hava durumu üretir.
  static WeatherInfo weatherForCity(String city) {
    switch (city) {
      case 'Ankara':
        return const WeatherInfo(
          city: 'Ankara',
          temperatureC: 12,
          condition: 'Açık',
          windKmh: 18,
          humidityPercent: 42,
          seasonAdvice: 'Kışlık parçalar ve dış giyim önerilir.',
        );
      case 'İstanbul':
        return const WeatherInfo(
          city: 'İstanbul',
          temperatureC: 18,
          condition: 'Hafif Yağmurlu',
          windKmh: 22,
          humidityPercent: 74,
          seasonAdvice: 'Mevsimlik katman ve suya dayanıklı ayakkabı seçin.',
        );
      case 'İzmir':
        return const WeatherInfo(
          city: 'İzmir',
          temperatureC: 22,
          condition: 'Güneşli',
          windKmh: 14,
          humidityPercent: 51,
          seasonAdvice: 'Yazlık ve açık renkli parçalar uygun.',
        );
      case 'Bursa':
        return const WeatherInfo(
          city: 'Bursa',
          temperatureC: 14,
          condition: 'Kapalı',
          windKmh: 11,
          humidityPercent: 66,
          seasonAdvice: 'Serin hava için ceket ve uzun kollu tercih edin.',
        );
      case 'Çorum':
      default:
        return const WeatherInfo(
          city: 'Çorum',
          temperatureC: 16,
          condition: 'Parçalı Bulutlu',
          windKmh: 12,
          humidityPercent: 58,
          seasonAdvice: 'Mevsim geçişi: üst üste giyin, dış giyimi yanınıza alın.',
        );
    }
  }

  // Ayarlar ekranında listelenen şehir seçenekleri.
  static const List<String> cities = [
    'Çorum',
    'Ankara',
    'İstanbul',
    'İzmir',
    'Bursa',
  ];
}
