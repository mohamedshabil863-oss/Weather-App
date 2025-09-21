
import 'package:weather_app/imports_bindings.dart';

///* This class contains Api uris
@immutable
final class ApiUris {
  ///* BASE URL
  static const _baseUrl = String.fromEnvironment('baseUrl');

  ///* Weather Forecast
  static const forcast = '$_baseUrl/data/2.5/forecast';
}
