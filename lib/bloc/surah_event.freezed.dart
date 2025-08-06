// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'surah_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SurahEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchSurahs,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchSurahs,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchSurahs,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchSurahs value) fetchSurahs,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchSurahs value)? fetchSurahs,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchSurahs value)? fetchSurahs,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SurahEventCopyWith<$Res> {
  factory $SurahEventCopyWith(
          SurahEvent value, $Res Function(SurahEvent) then) =
      _$SurahEventCopyWithImpl<$Res, SurahEvent>;
}

/// @nodoc
class _$SurahEventCopyWithImpl<$Res, $Val extends SurahEvent>
    implements $SurahEventCopyWith<$Res> {
  _$SurahEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SurahEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$FetchSurahsImplCopyWith<$Res> {
  factory _$$FetchSurahsImplCopyWith(
          _$FetchSurahsImpl value, $Res Function(_$FetchSurahsImpl) then) =
      __$$FetchSurahsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchSurahsImplCopyWithImpl<$Res>
    extends _$SurahEventCopyWithImpl<$Res, _$FetchSurahsImpl>
    implements _$$FetchSurahsImplCopyWith<$Res> {
  __$$FetchSurahsImplCopyWithImpl(
      _$FetchSurahsImpl _value, $Res Function(_$FetchSurahsImpl) _then)
      : super(_value, _then);

  /// Create a copy of SurahEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FetchSurahsImpl implements _FetchSurahs {
  const _$FetchSurahsImpl();

  @override
  String toString() {
    return 'SurahEvent.fetchSurahs()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$FetchSurahsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchSurahs,
  }) {
    return fetchSurahs();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchSurahs,
  }) {
    return fetchSurahs?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchSurahs,
    required TResult orElse(),
  }) {
    if (fetchSurahs != null) {
      return fetchSurahs();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchSurahs value) fetchSurahs,
  }) {
    return fetchSurahs(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchSurahs value)? fetchSurahs,
  }) {
    return fetchSurahs?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchSurahs value)? fetchSurahs,
    required TResult orElse(),
  }) {
    if (fetchSurahs != null) {
      return fetchSurahs(this);
    }
    return orElse();
  }
}

abstract class _FetchSurahs implements SurahEvent {
  const factory _FetchSurahs() = _$FetchSurahsImpl;
}
