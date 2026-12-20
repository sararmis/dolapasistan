// Kullanıcının adı, stil tercihi ve renk tercihlerini tutan model.

// Kullanıcının giyim tarzı tercihi.
enum StylePreference { gunluk, spor, klasik, sokak }

// Stil tercihini kullanıcıya gösterilecek Türkçe metne çevirir.
extension StylePreferenceLabel on StylePreference {
  String get label {
    switch (this) {
      case StylePreference.gunluk:
        return 'Günlük';
      case StylePreference.spor:
        return 'Spor';
      case StylePreference.klasik:
        return 'Klasik';
      case StylePreference.sokak:
        return 'Sokak Stili';
    }
  }
}

class UserProfile {
  const UserProfile({
    this.name = '',
    this.style = StylePreference.gunluk,
    this.favoriteColors = const {},
    this.avoidedColors = const {},
  });

  final String name;
  final StylePreference style;

  // Renk adları AppColors.palette içindeki anahtarlarla aynıdır (örn. 'Lacivert').
  final Set<String> favoriteColors;
  final Set<String> avoidedColors;

  // Ad girilmemişse profil henüz oluşturulmamış sayılır.
  bool get isEmpty => name.trim().isEmpty;

  // Profil ekranındaki yuvarlak avatar için baş harfleri üretir.
  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) {
      return '?';
    }
    final first = parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  // Düzenleme sonrası yeni bir profil kopyası üretir.
  UserProfile copyWith({
    String? name,
    StylePreference? style,
    Set<String>? favoriteColors,
    Set<String>? avoidedColors,
  }) {
    return UserProfile(
      name: name ?? this.name,
      style: style ?? this.style,
      favoriteColors: favoriteColors ?? this.favoriteColors,
      avoidedColors: avoidedColors ?? this.avoidedColors,
    );
  }
}
