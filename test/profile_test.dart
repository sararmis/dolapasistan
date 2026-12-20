// Profil özelliği testleri: form doğrulama, kayıt akışı ve renk puanlaması.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dolapasistan/data/app_store.dart';
import 'package:dolapasistan/data/mock_data.dart';
import 'package:dolapasistan/main.dart';
import 'package:dolapasistan/models/clothing_item.dart';
import 'package:dolapasistan/models/user_profile.dart';
import 'package:dolapasistan/screens/profile_screen.dart';
import 'package:dolapasistan/services/color_matcher.dart';
import 'package:dolapasistan/theme/app_theme.dart';

// Testlerde kullanılan tek parçalık örnek kıyafet.
ClothingItem _item(String id, String color, ClothingCategory category) {
  return ClothingItem(
    id: id,
    name: '$color parça',
    category: category,
    season: Season.mevsimlik,
    colorName: color,
    colorValue: AppColors.of(color),
    imagePlaceholder: 'checkroom',
  );
}

// Ayarlar sekmesinden Profilim ekranını açar.
Future<void> _openProfile(WidgetTester tester) async {
  await tester.tap(find.text('Ayarlar'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Profil oluşturun'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Profil formu boş ad ve renk seçimini doğrular', (tester) async {
    await tester.pumpWidget(DolapAsistaniApp(store: AppStore()));
    await _openProfile(tester);

    expect(find.text('Profil henüz oluşturulmadı'), findsOneWidget);
    await tester.tap(find.text('Profil Oluştur'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Kaydet'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();

    expect(find.text('En az bir renk seçin.'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Ad boş bırakılamaz.'),
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Ad boş bırakılamaz.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'A1');
    await tester.pump();
    await tester.scrollUntilVisible(
      find.text('Kaydet'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byType(TextFormField),
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Adınızı en az 2 harfle yazın.'), findsNothing);
    expect(
      find.text('Adınızda yalnızca harf ve boşluk kullanın.'),
      findsOneWidget,
    );
  });

  testWidgets('Kaydedilen profil özet ekranında ve ayarlarda görünür', (
    tester,
  ) async {
    final store = AppStore();
    await tester.pumpWidget(DolapAsistaniApp(store: store));
    await _openProfile(tester);

    await tester.tap(find.text('Profil Oluştur'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), 'Ayşe Yılmaz');
    await tester.tap(find.text('Klasik'));
    // İlk 'Lacivert' çipi "Sevdiğiniz Renkler" listesindedir.
    await tester.tap(find.text('Lacivert').first);
    await tester.pump();

    await tester.scrollUntilVisible(
      find.text('Kaydet'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();

    expect(store.profile.name, 'Ayşe Yılmaz');
    expect(store.profile.style, StylePreference.klasik);
    expect(store.profile.favoriteColors, {'Lacivert'});
    expect(find.text('Profil kaydedildi.'), findsOneWidget);
    expect(find.text('AY'), findsOneWidget);
    expect(find.text('Stil: Klasik'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Ayşe Yılmaz'), findsOneWidget);
  });

  testWidgets('Profil ekranları dar telefon ekranında taşmaz', (tester) async {
    // 375x812: küçük bir telefon ekranı. Taşma olursa test hata verir.
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = AppStore()
      ..updateProfile(
        const UserProfile(
          name: 'Ayşe Yılmaz',
          style: StylePreference.sokak,
          favoriteColors: {'Lacivert', 'Kahverengi', 'Bordo'},
          avoidedColors: {'Haki'},
        ),
      );
    // Yalnızca profil ekranları açılır; diğer ekranlar bu testin konusu değil.
    await tester.pumpWidget(
      AppScope(
        store: store,
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const ProfileScreen(),
        ),
      ),
    );
    expect(find.text('Stil: Sokak Stili'), findsOneWidget);

    await tester.tap(find.byTooltip('Profili düzenle'));
    await tester.pumpAndSettle();
    expect(find.text('Profili Düzenle'), findsOneWidget);
  });

  test('ColorMatcher sevilen rengi öne çıkarır, kaçınılanı eler', () {
    const matcher = ColorMatcher(
      profile: UserProfile(
        name: 'Test',
        favoriteColors: {'Bordo'},
        avoidedColors: {'Haki'},
      ),
    );

    final bordo = _item('1', 'Bordo', ClothingCategory.ust);
    final haki = _item('2', 'Haki', ClothingCategory.ust);
    final gri = _item('3', 'Gri', ClothingCategory.ust);

    expect(matcher.preferenceScore(bordo), greaterThan(0));
    expect(matcher.preferenceScore(haki), lessThan(0));
    expect(matcher.preferenceScore(gri), 0);

    expect(matcher.withoutAvoided([bordo, haki, gri]), [bordo, gri]);
    // Hepsi kaçınılan renkse öneri boş kalmasın diye liste korunur.
    expect(matcher.withoutAvoided([haki]), [haki]);
  });
}
