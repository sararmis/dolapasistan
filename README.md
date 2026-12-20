# DolapAsistanı

Günlük kombin önerisi ve dolap yönetimi için Flutter mobil uygulaması.

## Aşama 1

Bu sürüm temel arayüz ve navigasyonu içerir. Tüm kıyafet, kombin ve hava verileri bellekte tutulan örnek (mock) verilerdir. REST API, SQLite ve SharedPreferences henüz bağlı değildir.

## Çalıştırma

```bash
flutter pub get
flutter run
```

## Klasör yapısı

- `lib/models/` — kıyafet ve kombin modelleri
- `lib/data/` — mock veri ve bellek deposu
- `lib/screens/` — ana ekranlar
- `lib/widgets/` — tekrar kullanılan arayüz bileşenleri
- `lib/services/` — sonraki aşama için yer tutucular
- `lib/providers/` — sonraki aşama için yer tutucular
