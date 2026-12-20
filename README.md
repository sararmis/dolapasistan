# DolapAsistanı

Dolabınızdaki kıyafetleri kaydeden ve hava durumuna, renk uyumuna ve kişisel tercihlerinize göre günlük kombin öneren bir Flutter mobil uygulaması.

## Proje Hakkında

### Amaç

Her sabah "bugün ne giysem?" sorusuna hızlı ve mantıklı bir cevap vermek. Uygulama, dolaptaki parçaları kategori, mevsim ve renk bilgisiyle tutar; günün havasına ve kullanıcının renk tercihlerine uygun bir kombin önerir.

### Çözdüğü problem

- Dolapta ne olduğunu unutup hep aynı parçaları giymek
- Havaya uygun olmayan giyinmek (soğukta ince, sıcakta kalın)
- Renkleri birbiriyle uyumlu eşleştirmekte zorlanmak

### Hedef kullanıcılar

Kıyafet seçimine her gün zaman harcayan öğrenciler ve çalışanlar; dolabını düzenli tutmak ve elindeki parçaları daha iyi değerlendirmek isteyen herkes.

## Grup

**Grup adı:** CİNİK

| Üye | GitHub | Sorumluluk alanı |
| --- | --- | --- |
| Eren Sararmış | [@sararmis](https://github.com/sararmis) | Arayüz, modeller ve gezinme: proje kurulumu, ClothingItem/Outfit modelleri, örnek veriler, Bugünün Kombini, Dolabım, Kıyafet Detayı ve Kıyafet Ekle/Düzenle ekranları, NavigationBar ve Navigator geçişleri |
| Ahmet Burak Özbay | [@burakozby](https://github.com/burakozby) | Dokümantasyon, ayarlar ve arayüz iyileştirme: README, Ayarlar ekranında Profil bölümü (Profilim ve profil formu), ColorMultiPicker ortak widget'ı, tercihe göre kombin puanlama (ColorMatcher), testler |

Testler, hata düzeltme ve bileşenlerin birleştirilmesi grubun ortak sorumluluğundadır.

## Özellikler

Aşama 1'de tüm veriler bellekte tutulan örnek verilerdir; uygulama kapatılınca değişiklikler sıfırlanır.

- **Bugünün kombini:** Hava kartı ve hava durumuna göre seçilmiş üst, alt, ayakkabı ve gerekirse dış giyim önerisi
- **Yeni kombin önerisi ve kaydetme:** Beğenilen öneriyi kayıtlı kombinlere ekleme
- **Dolabım:** Kıyafetleri ızgara görünümünde listeleme ve kategoriye göre filtreleme
- **Kıyafet detayı:** Seçilen parçanın bilgilerini görüntüleme, düzenleme ve silme
- **Kıyafet ekleme / düzenleme:** Ad, kategori, mevsim ve renk seçimi; form doğrulama
- **Profilim:** Ad, stil tercihi (Günlük, Spor, Klasik, Sokak Stili), sevilen ve kaçınılan renkler
- **Tercihe göre öneri:** Sevilen renkler öneride öne çıkar, kaçınılan renkler başka seçenek varken kullanılmaz
- **Ayarlar:** Açık / koyu tema, varsayılan şehir, kayıtlı kombinlerin listesi ve silinmesi

## Ekranlar

| Ekran | Amaç | Nasıl açılır |
| --- | --- | --- |
| Bugünün Kombini | Hava kartı ve günün kombin önerisi | Uygulama açılışı, alt menüde **Kombin** |
| Dolabım | Kıyafet listesi ve kategori filtresi | Alt menüde **Dolabım** |
| Kıyafet Detayı | Tek bir kıyafetin bilgileri | Dolabım'da bir kıyafete dokunma |
| Kıyafet Ekle / Düzenle | Yeni kıyafet ekleme veya mevcut kıyafeti düzenleme | Dolabım'daki **+** butonu veya detay ekranı |
| Ayarlar | Tema, şehir ve kayıtlı kombinler | Alt menüde **Ayarlar** |
| Profilim | Profil özeti | Ayarlar'da **Profil** satırı |
| Profil Oluştur / Düzenle | Ad, stil ve renk tercihleri formu | Profilim ekranı |

## Kullanılan Teknolojiler

**Aşama 1'de kullanılanlar**

- Flutter ve Dart
- Material 3 (açık ve koyu tema)
- `Navigator` ve `MaterialPageRoute` ile ekranlar arası gezinme, alt menüde `NavigationBar`
- `ChangeNotifier` ve `InheritedNotifier` ile basit durum yönetimi (`AppStore`)
- `flutter_test` ile widget ve birim testleri

**Sonraki aşamalar için planlananlar**

- `http` ile [Open-Meteo](https://open-meteo.com/) REST API'den anlık hava durumu verisi ve JSON dönüşümleri (API anahtarı gerektirmez)
- `provider` ile durum yönetimi
- `shared_preferences` ile tema, varsayılan şehir ve profil tercihlerinin kalıcı saklanması
- `sqflite` ile kıyafet kayıtlarının ve kayıtlı kombinlerin yerel SQLite veritabanında saklanması

## Proje Yapısı

```
lib/
├── main.dart                 # Uygulama girişi, tema ve alt menü
├── data/                     # Örnek veriler ve bellek deposu (AppStore)
├── models/                   # ClothingItem, Outfit, WeatherInfo, UserProfile
├── screens/                  # Uygulama ekranları
├── widgets/                  # Tekrar kullanılan arayüz bileşenleri
├── services/                 # ColorMatcher (kombin puanlama), ApiService (yer tutucu)
├── providers/                # Sonraki aşama için yer tutucular
└── theme/                    # Açık ve koyu tema tanımları
test/                         # Widget ve birim testleri
```

## Kurulum ve Çalıştırma

### Gereksinimler

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart 3.11.5 veya üstü)
- Git
- Uygulamayı çalıştırmak için Chrome, bir Android emülatörü veya bağlı bir telefon

### Adımlar

1. Depoyu bilgisayarınıza indirin:

   ```bash
   git clone https://github.com/sararmis/dolapasistan.git
   cd dolapasistan
   ```

2. Paketleri yükleyin:

   ```bash
   flutter pub get
   ```

3. Uygulamayı çalıştırın:

   ```bash
   flutter run -d chrome
   ```

   Android emülatörü veya telefon için `flutter devices` ile cihaz adını öğrenip `flutter run -d <cihaz>` kullanın.

4. Testleri çalıştırın:

   ```bash
   flutter test
   ```

Derleme sırasında beklenmedik, yüzlerce satırlık bir hata alırsanız önbelleği temizleyip yeniden deneyin:

```bash
flutter clean
flutter pub get
```

## Geliştirme Süreci

- Her üye kendi geliştirdiği bölümü kendi GitHub hesabından commit'ler.
- Yeni özellikler ayrı bir dalda (örn. `feature/profil-tercihleri`) geliştirilir ve Pull Request ile `main` dalına birleştirilir.
- Commit mesajları yapılan değişikliği Türkçe ve açık şekilde anlatır.

## Kaynaklar

- [Flutter dokümantasyonu](https://docs.flutter.dev/)
- [Material 3 tasarım rehberi](https://m3.material.io/)
- **Yapay zekâ kullanımı:** Proje kurulumu, temel arayüz, model/mock veri yapısı, gezinme, rapor güncellemeleri ve hata ayıklamada Cursor içindeki Grok/Composer asistanından yardım alınmıştır. Profil ve stil tercihleri özelliğinin geliştirilmesinde, derleme hatalarının çözümünde ve README'nin hazırlanmasında Claude (Anthropic) yapay zekâ asistanından yardım alınmıştır. Yapay zekâ ile yazılan commit'lerde `Co-Authored-By` satırı bulunur.
