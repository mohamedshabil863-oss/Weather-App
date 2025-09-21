// To parse this JSON data, do
//
//     final weatherForecastEntity = weatherForecastEntityFromJson(jsonString);

// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'weather_forecast_entity.freezed.dart';
part 'weather_forecast_entity.g.dart';


String weatherForecastEntityToJson(WeatherForecastEntity data) => json.encode(data.toJson());

@freezed
class WeatherForecastEntity with _$WeatherForecastEntity {
    const factory WeatherForecastEntity({
        @JsonKey(name: 'lat')
        double? lat,
        @JsonKey(name: 'lon')
        double? lon,
        @JsonKey(name: 'timezone')
        String? timezone,
        @JsonKey(name: 'timezone_offset')
        int? timezoneOffset,
        @JsonKey(name: 'current')
        Current? current,
        @JsonKey(name: 'daily')
        List<Daily>? daily,
    }) = _WeatherForecastEntity;

    factory WeatherForecastEntity.fromJson(Map<String, dynamic> json) => _$WeatherForecastEntityFromJson(json);
}

@freezed
class Current with _$Current {
    const factory Current({
        @JsonKey(name: 'dt')
        int? dt,
        @JsonKey(name: 'sunrise')
        int? sunrise,
        @JsonKey(name: 'sunset')
        int? sunset,
        @JsonKey(name: 'temp')
        double? temp,
        @JsonKey(name: 'feels_like')
        double? feelsLike,
        @JsonKey(name: 'pressure')
        int? pressure,
        @JsonKey(name: 'humidity')
        int? humidity,
        @JsonKey(name: 'dew_point')
        double? dewPoint,
        @JsonKey(name: 'uvi')
        int? uvi,
        @JsonKey(name: 'clouds')
        int? clouds,
        @JsonKey(name: 'visibility')
        int? visibility,
        @JsonKey(name: 'wind_speed')
        double? windSpeed,
        @JsonKey(name: 'wind_deg')
        int? windDeg,
        @JsonKey(name: 'weather')
        List<Weather>? weather,
    }) = _Current;

    factory Current.fromJson(Map<String, dynamic> json) => _$CurrentFromJson(json);
}

@freezed
class Weather with _$Weather {
    const factory Weather({
        @JsonKey(name: 'id')
        int? id,
        @JsonKey(name: 'main')
        String? main,
        @JsonKey(name: 'description')
        String? description,
        @JsonKey(name: 'icon')
        String? icon,
    }) = _Weather;

    factory Weather.fromJson(Map<String, dynamic> json) => _$WeatherFromJson(json);
}

@freezed
class Daily with _$Daily {
    const factory Daily({
        @JsonKey(name: 'dt')
        int? dt,
        @JsonKey(name: 'sunrise')
        int? sunrise,
        @JsonKey(name: 'sunset')
        int? sunset,
        @JsonKey(name: 'moonrise')
        int? moonrise,
        @JsonKey(name: 'moonset')
        int? moonset,
        @JsonKey(name: 'moon_phase')
        double? moonPhase,
        @JsonKey(name: 'summary')
        String? summary,
        @JsonKey(name: 'temp')
        Temp? temp,
        @JsonKey(name: 'feels_like')
        FeelsLike? feelsLike,
        @JsonKey(name: 'pressure')
        int? pressure,
        @JsonKey(name: 'humidity')
        int? humidity,
        @JsonKey(name: 'dew_point')
        double? dewPoint,
        @JsonKey(name: 'wind_speed')
        double? windSpeed,
        @JsonKey(name: 'wind_deg')
        int? windDeg,
        @JsonKey(name: 'wind_gust')
        double? windGust,
        @JsonKey(name: 'weather')
        List<Weather>? weather,
        @JsonKey(name: 'clouds')
        int? clouds,
        @JsonKey(name: 'pop')
        double? pop,
        @JsonKey(name: 'rain')
        double? rain,
        @JsonKey(name: 'uvi')
        double? uvi,
    }) = _Daily;

    factory Daily.fromJson(Map<String, dynamic> json) => _$DailyFromJson(json);
}

@freezed
class FeelsLike with _$FeelsLike {
    const factory FeelsLike({
        @JsonKey(name: 'day')
        double? day,
        @JsonKey(name: 'night')
        double? night,
        @JsonKey(name: 'eve')
        double? eve,
        @JsonKey(name: 'morn')
        double? morn,
    }) = _FeelsLike;

    factory FeelsLike.fromJson(Map<String, dynamic> json) => _$FeelsLikeFromJson(json);
}

@freezed
class Temp with _$Temp {
    const factory Temp({
        @JsonKey(name: 'day')
        double? day,
        @JsonKey(name: 'min')
        double? min,
        @JsonKey(name: 'max')
        double? max,
        @JsonKey(name: 'night')
        double? night,
        @JsonKey(name: 'eve')
        double? eve,
        @JsonKey(name: 'morn')
        double? morn,
    }) = _Temp;

    factory Temp.fromJson(Map<String, dynamic> json) => _$TempFromJson(json);
}
