// Uygulama duman testleri: navigasyon, form, kayıt ve tema akışları.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dolapasistan/data/app_store.dart';
import 'package:dolapasistan/main.dart';

void main() {
  testWidgets('Ana navigasyon ve kombin ekranı açılır', (tester) async {
    await tester.pumpWidget(DolapAsistaniApp(store: AppStore()));

    expect(find.text('Bugünün Kombini'), findsWidgets);
    expect(find.text('Kombin'), findsOneWidget);
    expect(find.text('Dolabım'), findsOneWidget);
    expect(find.text('Ayarlar'), findsOneWidget);
    expect(find.text('Çorum'), findsOneWidget);
  });

  testWidgets('Kombin kaydedilir ve ayarlarda görünür', (tester) async {
    await tester.pumpWidget(DolapAsistaniApp(store: AppStore()));

    await tester.scrollUntilVisible(
      find.text('Kombini Kaydet'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Kombini Kaydet'));
    await tester.pumpAndSettle();

    expect(find.text('Kombin kaydedildi.'), findsOneWidget);

    await tester.tap(find.text('Ayarlar'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Kayıtlı Kombin'), findsOneWidget);
  });

  testWidgets('Yeni kıyafet formu doğrular ve kayıt ekler', (tester) async {
    await tester.pumpWidget(DolapAsistaniApp(store: AppStore()));

    await tester.tap(find.text('Dolabım'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Kıyafet ekle'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    expect(find.text('Kıyafet adı boş bırakılamaz.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Test Gömlek');
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();

    expect(find.text('Test Gömlek'), findsOneWidget);
  });

  testWidgets('Koyu tema ve şehir değişimi uygulanır', (tester) async {
    final store = AppStore();
    await tester.pumpWidget(DolapAsistaniApp(store: store));

    await tester.tap(find.text('Ayarlar'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Koyu'));
    await tester.pumpAndSettle();
    expect(store.themeMode, ThemeMode.dark);

    await tester.tap(find.text('Çorum'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('İzmir').last);
    await tester.pumpAndSettle();
    expect(store.defaultCity, 'İzmir');

    await tester.tap(find.text('Kombin'));
    await tester.pumpAndSettle();
    expect(find.text('İzmir'), findsOneWidget);
    expect(find.text('22°C'), findsOneWidget);
  });
}
