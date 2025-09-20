import 'package:intl/intl.dart';
import 'package:weather_app/imports_bindings.dart';

part 'home_state.dart';
part 'home_cubit.freezed.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  Future<void> getWeatherForecast({
    required double lat,
    required double lon,
  }) async {
    emit(state.copyWith(isLoading: true, weatherForecast: none()));

    final result = await HomeRepo().fetchWeatherForcast(lat: lat, lon: lon);

    // `map` is a feature of Either that lets us transform the success value
    final processedResult = result.map(_processForecastData);
    emit(
      state.copyWith(
        isLoading: false,
        weatherForecast: some(processedResult),
      ),
    );
  }

  // --- ALL BUSINESS LOGIC IS NOW HERE ---
  ProcessedWeatherData _processForecastData(WeatherForecastEntity rawEntity) {
    final forecasts = rawEntity.list ?? [];
    
    // Group forecasts by date
    final groupedData = <String, List<ListElement>>{};
    for (final forecast in forecasts) {
      final date = forecast.dtTxt!.split(' ').first;
      if (groupedData[date] == null) {
        groupedData[date] = [];
      }
      groupedData[date]!.add(forecast);
    }
    
    // Don't include today's forecast in the 5-day list if it's incomplete
    if (groupedData.keys.isNotEmpty && groupedData.values.first.length < 8) {
        groupedData.remove(groupedData.keys.first);
    }

    // Map the grouped data to our clean daily summary objects
    final dailySummaries = groupedData.entries.map((entry) {
      final dayForecasts = entry.value;
      final date = DateTime.parse(entry.key);
      final dayOfWeek = DateFormat('EEEE').format(date);

      var minTemp = double.maxFinite;
      var maxTemp = double.negativeInfinity;
      for (final f in dayForecasts) {
        if (f.main!.tempMin! < minTemp) minTemp = f.main!.tempMin!;
        if (f.main!.tempMax! > maxTemp) maxTemp = f.main!.tempMax!;
      }

      final middayForecast = dayForecasts.firstWhere(
        (f) => f.dtTxt!.contains('12:00:00'),
        orElse: () => dayForecasts.first,
      );
      
      return DailyWeatherSummary(
        day: dayOfWeek,
        minTemp: minTemp.round(),
        maxTemp: maxTemp.round(),
        iconCode: middayForecast.weather!.first.icon,
        hourlyDetails: dayForecasts, // Pass all hourly data
      );
    }).toList();

    return ProcessedWeatherData(
      cityName: rawEntity.city?.name ?? 'Unknown',
      currentForecast: forecasts.first,
      dailySummaries: dailySummaries,
    );
  }
}
