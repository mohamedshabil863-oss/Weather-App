import 'package:weather_app/imports_bindings.dart';

class ProcessedWeatherData {

  ProcessedWeatherData({
    this.cityName,
    this.currentForecast,
    this.dailySummaries,
  });
  final String? cityName;
  final ListElement? currentForecast;
  final List<DailyWeatherSummary>? dailySummaries;
}
