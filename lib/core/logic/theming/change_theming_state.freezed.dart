// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_theming_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChangeThemingState {

 ThemeData get theme; bool get isDarkMode;
/// Create a copy of ChangeThemingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeThemingStateCopyWith<ChangeThemingState> get copyWith => _$ChangeThemingStateCopyWithImpl<ChangeThemingState>(this as ChangeThemingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeThemingState&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode));
}


@override
int get hashCode => Object.hash(runtimeType,theme,isDarkMode);

@override
String toString() {
  return 'ChangeThemingState(theme: $theme, isDarkMode: $isDarkMode)';
}


}

/// @nodoc
abstract mixin class $ChangeThemingStateCopyWith<$Res>  {
  factory $ChangeThemingStateCopyWith(ChangeThemingState value, $Res Function(ChangeThemingState) _then) = _$ChangeThemingStateCopyWithImpl;
@useResult
$Res call({
 ThemeData theme, bool isDarkMode
});




}
/// @nodoc
class _$ChangeThemingStateCopyWithImpl<$Res>
    implements $ChangeThemingStateCopyWith<$Res> {
  _$ChangeThemingStateCopyWithImpl(this._self, this._then);

  final ChangeThemingState _self;
  final $Res Function(ChangeThemingState) _then;

/// Create a copy of ChangeThemingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? theme = null,Object? isDarkMode = null,}) {
  return _then(_self.copyWith(
theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemeData,isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangeThemingState].
extension ChangeThemingStatePatterns on ChangeThemingState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ThemeData theme,  bool isDarkMode)?  initial,TResult Function( ThemeData theme,  bool isDarkMode)?  loading,TResult Function( ThemeData theme,  bool isDarkMode)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.theme,_that.isDarkMode);case _Loading() when loading != null:
return loading(_that.theme,_that.isDarkMode);case _Loaded() when loaded != null:
return loaded(_that.theme,_that.isDarkMode);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ThemeData theme,  bool isDarkMode)  initial,required TResult Function( ThemeData theme,  bool isDarkMode)  loading,required TResult Function( ThemeData theme,  bool isDarkMode)  loaded,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.theme,_that.isDarkMode);case _Loading():
return loading(_that.theme,_that.isDarkMode);case _Loaded():
return loaded(_that.theme,_that.isDarkMode);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ThemeData theme,  bool isDarkMode)?  initial,TResult? Function( ThemeData theme,  bool isDarkMode)?  loading,TResult? Function( ThemeData theme,  bool isDarkMode)?  loaded,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.theme,_that.isDarkMode);case _Loading() when loading != null:
return loading(_that.theme,_that.isDarkMode);case _Loaded() when loaded != null:
return loaded(_that.theme,_that.isDarkMode);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ChangeThemingState {
  const _Initial({required this.theme, required this.isDarkMode});
  

@override final  ThemeData theme;
@override final  bool isDarkMode;

/// Create a copy of ChangeThemingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode));
}


@override
int get hashCode => Object.hash(runtimeType,theme,isDarkMode);

@override
String toString() {
  return 'ChangeThemingState.initial(theme: $theme, isDarkMode: $isDarkMode)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $ChangeThemingStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 ThemeData theme, bool isDarkMode
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of ChangeThemingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? theme = null,Object? isDarkMode = null,}) {
  return _then(_Initial(
theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemeData,isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Loading implements ChangeThemingState {
  const _Loading({required this.theme, required this.isDarkMode});
  

@override final  ThemeData theme;
@override final  bool isDarkMode;

/// Create a copy of ChangeThemingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingCopyWith<_Loading> get copyWith => __$LoadingCopyWithImpl<_Loading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode));
}


@override
int get hashCode => Object.hash(runtimeType,theme,isDarkMode);

@override
String toString() {
  return 'ChangeThemingState.loading(theme: $theme, isDarkMode: $isDarkMode)';
}


}

/// @nodoc
abstract mixin class _$LoadingCopyWith<$Res> implements $ChangeThemingStateCopyWith<$Res> {
  factory _$LoadingCopyWith(_Loading value, $Res Function(_Loading) _then) = __$LoadingCopyWithImpl;
@override @useResult
$Res call({
 ThemeData theme, bool isDarkMode
});




}
/// @nodoc
class __$LoadingCopyWithImpl<$Res>
    implements _$LoadingCopyWith<$Res> {
  __$LoadingCopyWithImpl(this._self, this._then);

  final _Loading _self;
  final $Res Function(_Loading) _then;

/// Create a copy of ChangeThemingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? theme = null,Object? isDarkMode = null,}) {
  return _then(_Loading(
theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemeData,isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Loaded implements ChangeThemingState {
  const _Loaded({required this.theme, required this.isDarkMode});
  

@override final  ThemeData theme;
@override final  bool isDarkMode;

/// Create a copy of ChangeThemingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.isDarkMode, isDarkMode) || other.isDarkMode == isDarkMode));
}


@override
int get hashCode => Object.hash(runtimeType,theme,isDarkMode);

@override
String toString() {
  return 'ChangeThemingState.loaded(theme: $theme, isDarkMode: $isDarkMode)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $ChangeThemingStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@override @useResult
$Res call({
 ThemeData theme, bool isDarkMode
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of ChangeThemingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? theme = null,Object? isDarkMode = null,}) {
  return _then(_Loaded(
theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemeData,isDarkMode: null == isDarkMode ? _self.isDarkMode : isDarkMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
