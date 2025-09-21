// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomeState {
  Position? get currentPosition => throw _privateConstructorUsedError;
  Option<Either<ApiException, WeatherForecastEntity>> get weatherForecast =>
      throw _privateConstructorUsedError;
  ProcessedWeatherData? get processedWeatherData =>
      throw _privateConstructorUsedError;
  List<DailyWeatherSummary>? get dailyWeatherSummary =>
      throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeStateCopyWith<HomeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeStateCopyWith<$Res> {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) then) =
      _$HomeStateCopyWithImpl<$Res, HomeState>;
  @useResult
  $Res call(
      {Position? currentPosition,
      Option<Either<ApiException, WeatherForecastEntity>> weatherForecast,
      ProcessedWeatherData? processedWeatherData,
      List<DailyWeatherSummary>? dailyWeatherSummary,
      bool isLoading});
}

/// @nodoc
class _$HomeStateCopyWithImpl<$Res, $Val extends HomeState>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPosition = freezed,
    Object? weatherForecast = null,
    Object? processedWeatherData = freezed,
    Object? dailyWeatherSummary = freezed,
    Object? isLoading = null,
  }) {
    return _then(_value.copyWith(
      currentPosition: freezed == currentPosition
          ? _value.currentPosition
          : currentPosition // ignore: cast_nullable_to_non_nullable
              as Position?,
      weatherForecast: null == weatherForecast
          ? _value.weatherForecast
          : weatherForecast // ignore: cast_nullable_to_non_nullable
              as Option<Either<ApiException, WeatherForecastEntity>>,
      processedWeatherData: freezed == processedWeatherData
          ? _value.processedWeatherData
          : processedWeatherData // ignore: cast_nullable_to_non_nullable
              as ProcessedWeatherData?,
      dailyWeatherSummary: freezed == dailyWeatherSummary
          ? _value.dailyWeatherSummary
          : dailyWeatherSummary // ignore: cast_nullable_to_non_nullable
              as List<DailyWeatherSummary>?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HomeStateImplCopyWith<$Res>
    implements $HomeStateCopyWith<$Res> {
  factory _$$HomeStateImplCopyWith(
          _$HomeStateImpl value, $Res Function(_$HomeStateImpl) then) =
      __$$HomeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Position? currentPosition,
      Option<Either<ApiException, WeatherForecastEntity>> weatherForecast,
      ProcessedWeatherData? processedWeatherData,
      List<DailyWeatherSummary>? dailyWeatherSummary,
      bool isLoading});
}

/// @nodoc
class __$$HomeStateImplCopyWithImpl<$Res>
    extends _$HomeStateCopyWithImpl<$Res, _$HomeStateImpl>
    implements _$$HomeStateImplCopyWith<$Res> {
  __$$HomeStateImplCopyWithImpl(
      _$HomeStateImpl _value, $Res Function(_$HomeStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPosition = freezed,
    Object? weatherForecast = null,
    Object? processedWeatherData = freezed,
    Object? dailyWeatherSummary = freezed,
    Object? isLoading = null,
  }) {
    return _then(_$HomeStateImpl(
      currentPosition: freezed == currentPosition
          ? _value.currentPosition
          : currentPosition // ignore: cast_nullable_to_non_nullable
              as Position?,
      weatherForecast: null == weatherForecast
          ? _value.weatherForecast
          : weatherForecast // ignore: cast_nullable_to_non_nullable
              as Option<Either<ApiException, WeatherForecastEntity>>,
      processedWeatherData: freezed == processedWeatherData
          ? _value.processedWeatherData
          : processedWeatherData // ignore: cast_nullable_to_non_nullable
              as ProcessedWeatherData?,
      dailyWeatherSummary: freezed == dailyWeatherSummary
          ? _value._dailyWeatherSummary
          : dailyWeatherSummary // ignore: cast_nullable_to_non_nullable
              as List<DailyWeatherSummary>?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$HomeStateImpl implements _HomeState {
  const _$HomeStateImpl(
      {this.currentPosition,
      this.weatherForecast = const None(),
      this.processedWeatherData,
      final List<DailyWeatherSummary>? dailyWeatherSummary,
      this.isLoading = false})
      : _dailyWeatherSummary = dailyWeatherSummary;

  @override
  final Position? currentPosition;
  @override
  @JsonKey()
  final Option<Either<ApiException, WeatherForecastEntity>> weatherForecast;
  @override
  final ProcessedWeatherData? processedWeatherData;
  final List<DailyWeatherSummary>? _dailyWeatherSummary;
  @override
  List<DailyWeatherSummary>? get dailyWeatherSummary {
    final value = _dailyWeatherSummary;
    if (value == null) return null;
    if (_dailyWeatherSummary is EqualUnmodifiableListView)
      return _dailyWeatherSummary;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey()
  final bool isLoading;

  @override
  String toString() {
    return 'HomeState(currentPosition: $currentPosition, weatherForecast: $weatherForecast, processedWeatherData: $processedWeatherData, dailyWeatherSummary: $dailyWeatherSummary, isLoading: $isLoading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeStateImpl &&
            (identical(other.currentPosition, currentPosition) ||
                other.currentPosition == currentPosition) &&
            (identical(other.weatherForecast, weatherForecast) ||
                other.weatherForecast == weatherForecast) &&
            (identical(other.processedWeatherData, processedWeatherData) ||
                other.processedWeatherData == processedWeatherData) &&
            const DeepCollectionEquality()
                .equals(other._dailyWeatherSummary, _dailyWeatherSummary) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentPosition,
      weatherForecast,
      processedWeatherData,
      const DeepCollectionEquality().hash(_dailyWeatherSummary),
      isLoading);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      __$$HomeStateImplCopyWithImpl<_$HomeStateImpl>(this, _$identity);
}

abstract class _HomeState implements HomeState {
  const factory _HomeState(
      {final Position? currentPosition,
      final Option<Either<ApiException, WeatherForecastEntity>> weatherForecast,
      final ProcessedWeatherData? processedWeatherData,
      final List<DailyWeatherSummary>? dailyWeatherSummary,
      final bool isLoading}) = _$HomeStateImpl;

  @override
  Position? get currentPosition;
  @override
  Option<Either<ApiException, WeatherForecastEntity>> get weatherForecast;
  @override
  ProcessedWeatherData? get processedWeatherData;
  @override
  List<DailyWeatherSummary>? get dailyWeatherSummary;
  @override
  bool get isLoading;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
