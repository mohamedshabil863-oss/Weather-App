import 'package:weather_app/imports_bindings.dart';

part 'home_state.dart';
part 'home_cubit.freezed.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  Future<void> getWeatherForecast() async {
    final connectionChecker = InternetConnectionChecker();
    // 3. Check for internet access using the new package
    final isConnected = await connectionChecker.hasConnection;

    if (!isConnected) {
      // If no internet, emit a network failure state and stop.
      emit(
        state.copyWith(
          weatherForecast: some(left(const ApiException.network())),
        ),
      );
      return;
    }
    emit(state.copyWith(isLoading: true, weatherForecast: none()));
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    final res = await HomeRepo()
        .fetchWeatherForcast(lat: position.latitude, lon: position.longitude);

    final result = res.fold((l) => null, (r) => r);
    final cityName = await LocationService()
        .getLocationName(result?.lat ?? 0, result?.lon ?? 10);
    write('print city name : $cityName');
    final processedData = ProcessedWeatherData(
      cityName: cityName,
      todaySummary: DailyWeatherSummary(
        pressure: result?.current?.pressure,
        humidity: result?.current?.humidity,
        temp: result?.current?.temp?.round(),
        windSpeed: (result?.current?.windSpeed ?? 0) * 3.6,
        weatherType:
            getWeatherTypeFromId(result?.current?.weather?.first.id ?? 0),
      ),
    );

    write(
      'Processed Temp: ${processedData.todaySummary?.temp}°C, Humidity: ${processedData.todaySummary?.humidity}%, Wind: ${processedData.todaySummary?.windSpeed} km/h, Weather: ${processedData.todaySummary?.weatherType}',
    );

    final forecasts = result?.daily ?? [];

    // Map the raw forecast list to your DailyWeatherSummary model
    final summaryList = forecasts.map((forecast) {
      return DailyWeatherSummary(
        pressure: forecast.pressure,
        humidity: forecast.humidity,
        temp: forecast.temp?.day?.round(),
        windSpeed: (forecast.windSpeed ?? 0) * 3.6,
        weatherType: getWeatherTypeFromId(forecast.weather?.first.id ?? 0),
      );
    }).toList();

    for (final sum in summaryList.sublist(1)) {
      write(
        ' Temp: ${sum.temp}°C, Humidity: ${sum.humidity}%, Wind: ${sum.windSpeed} km/h, Weather: ${sum.weatherType}',
      );
    }

    emit(
      state.copyWith(
        isLoading: false,
        weatherForecast: some(res),
        processedWeatherData: processedData,
        dailyWeatherSummary: summaryList,
      ),
    );
  }
}
