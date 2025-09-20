import 'package:weather_app/imports_bindings.dart';

class DailyWeatherSummary { // Keep hourly data for detail screen
  DailyWeatherSummary({
    this.day,
    this.minTemp,
    this.maxTemp,
    this.iconCode,
    this.hourlyDetails,
  });
  final String? day;
  final int? minTemp;
  final int? maxTemp;
  final String? iconCode;
  final List<ListElement>? hourlyDetails;
}
