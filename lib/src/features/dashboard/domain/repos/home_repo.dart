import 'package:weather_app/imports_bindings.dart';

@immutable
final class HomeRepo {
  ///* This constructor body for creating singleton widget
  factory HomeRepo() => _authRepo ??= const HomeRepo._internel();

  //* This named constructor for create object for this class
  const HomeRepo._internel();

  //* This variable for store this class object globally
  static HomeRepo? _authRepo;


  ///* A simple methord for fetch weather details
  Future<Either<ApiException, WeatherForecastEntity>> fetchWeatherForcast({
    required double lat,
    required double lon,
  }) async {
    try {
      return await Feggy.async(
        call: Dio().get<dynamic>(
          ApiUris.forcast,
          queryParameters: {
            'lat': lat,
            'lon': lon,
            'appid': ApiKeys.weather,
            'units': 'metric',
          },
        ),
        onSuccess: (res) {
          if (res.data is Map) {
            final model = WeatherForecastEntity.fromJson(
              (res.data as Map).cast(),
            );
            return right(model);
          }
          return left(const ApiException.notFound());
        },
        customHandler: (p0) {
          return null;
        },
      );
    } on ApiException catch (e) {
      return left(e);
    } catch (e) {
      return left(const ApiException.notFound());
    }
  }
}
