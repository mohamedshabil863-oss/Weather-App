import 'package:weather_app/imports_bindings.dart';

class ProcessedWeatherData {

  ProcessedWeatherData({
    this.cityName,
    this.todaySummary,
  });
  final String? cityName;
  final DailyWeatherSummary? todaySummary;
}
