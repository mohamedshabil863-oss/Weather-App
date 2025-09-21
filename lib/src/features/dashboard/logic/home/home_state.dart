part of 'home_cubit.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    Position? currentPosition,
    @Default(None()) Option<Either<ApiException, WeatherForecastEntity>> weatherForecast,
    ProcessedWeatherData? processedWeatherData,
    List<DailyWeatherSummary>? dailyWeatherSummary,
    @Default(false) bool isLoading,
  }) = _HomeState;
}
