part of 'home_cubit.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    @Default(false) bool handleLocationAccess,
    @Default(None()) Option<Either<ApiException, ProcessedWeatherData>> weatherForecast,
    @Default(false) bool isLoading,
  }) = _HomeState;
}
