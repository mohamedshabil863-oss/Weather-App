part of 'allow_location_cubit.dart';

@freezed
class AllowLocationState with _$AllowLocationState {
  const factory AllowLocationState({
    @Default(false) bool handleLocationAccess,
    @Default(false) bool isLoading,
  }) = _AllowLocationState;
}
