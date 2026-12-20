// Ana ekrandaki hava kartı için kullanılan geçici hava durumu modeli.
class WeatherInfo {
  const WeatherInfo({
    required this.city,
    required this.temperatureC,
    required this.condition,
    required this.windKmh,
    required this.humidityPercent,
    required this.seasonAdvice,
  });

  final String city;
  final int temperatureC;
  final String condition;
  final int windKmh;
  final int humidityPercent;
  final String seasonAdvice;

  // 18 derecenin altını serin kabul edip dış giyim önerisine temel alır.
  bool get isCold => temperatureC < 18;
}
