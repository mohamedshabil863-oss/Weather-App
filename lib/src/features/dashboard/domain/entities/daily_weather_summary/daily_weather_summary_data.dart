import 'package:weather_app/imports_bindings.dart';

class DailyWeatherSummary {
  DailyWeatherSummary({
    this.temp,
    this.humidity,
    this.windSpeed,
    this.weatherType,
    this.pressure,
  });
  final num? temp;
  final num? humidity;
  final num? windSpeed;
  final num? pressure;
  final WeatherType? weatherType;
}
