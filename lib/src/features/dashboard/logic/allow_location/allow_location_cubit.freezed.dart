// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'allow_location_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AllowLocationState {
  bool get handleLocationAccess => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;

  /// Create a copy of AllowLocationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AllowLocationStateCopyWith<AllowLocationState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AllowLocationStateCopyWith<$Res> {
  factory $AllowLocationStateCopyWith(
          AllowLocationState value, $Res Function(AllowLocationState) then) =
      _$AllowLocationStateCopyWithImpl<$Res, AllowLocationState>;
  @useResult
  $Res call({bool handleLocationAccess, bool isLoading});
}

/// @nodoc
class _$AllowLocationStateCopyWithImpl<$Res, $Val extends AllowLocationState>
    implements $AllowLocationStateCopyWith<$Res> {
  _$AllowLocationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AllowLocationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? handleLocationAccess = null,
    Object? isLoading = null,
  }) {
    return _then(_value.copyWith(
      handleLocationAccess: null == handleLocationAccess
          ? _value.handleLocationAccess
          : handleLocationAccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AllowLocationStateImplCopyWith<$Res>
    implements $AllowLocationStateCopyWith<$Res> {
  factory _$$AllowLocationStateImplCopyWith(_$AllowLocationStateImpl value,
          $Res Function(_$AllowLocationStateImpl) then) =
      __$$AllowLocationStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool handleLocationAccess, bool isLoading});
}

/// @nodoc
class __$$AllowLocationStateImplCopyWithImpl<$Res>
    extends _$AllowLocationStateCopyWithImpl<$Res, _$AllowLocationStateImpl>
    implements _$$AllowLocationStateImplCopyWith<$Res> {
  __$$AllowLocationStateImplCopyWithImpl(_$AllowLocationStateImpl _value,
      $Res Function(_$AllowLocationStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AllowLocationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? handleLocationAccess = null,
    Object? isLoading = null,
  }) {
    return _then(_$AllowLocationStateImpl(
      handleLocationAccess: null == handleLocationAccess
          ? _value.handleLocationAccess
          : handleLocationAccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$AllowLocationStateImpl implements _AllowLocationState {
  const _$AllowLocationStateImpl(
      {this.handleLocationAccess = false, this.isLoading = false});

  @override
  @JsonKey()
  final bool handleLocationAccess;
  @override
  @JsonKey()
  final bool isLoading;

  @override
  String toString() {
    return 'AllowLocationState(handleLocationAccess: $handleLocationAccess, isLoading: $isLoading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AllowLocationStateImpl &&
            (identical(other.handleLocationAccess, handleLocationAccess) ||
                other.handleLocationAccess == handleLocationAccess) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading));
  }

  @override
  int get hashCode => Object.hash(runtimeType, handleLocationAccess, isLoading);

  /// Create a copy of AllowLocationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AllowLocationStateImplCopyWith<_$AllowLocationStateImpl> get copyWith =>
      __$$AllowLocationStateImplCopyWithImpl<_$AllowLocationStateImpl>(
          this, _$identity);
}

abstract class _AllowLocationState implements AllowLocationState {
  const factory _AllowLocationState(
      {final bool handleLocationAccess,
      final bool isLoading}) = _$AllowLocationStateImpl;

  @override
  bool get handleLocationAccess;
  @override
  bool get isLoading;

  /// Create a copy of AllowLocationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AllowLocationStateImplCopyWith<_$AllowLocationStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
