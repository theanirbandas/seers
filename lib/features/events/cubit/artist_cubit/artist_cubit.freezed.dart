// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'artist_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ArtistState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArtistState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArtistState()';
}


}

/// @nodoc
class $ArtistStateCopyWith<$Res>  {
$ArtistStateCopyWith(ArtistState _, $Res Function(ArtistState) __);
}


/// Adds pattern-matching-related methods to [ArtistState].
extension ArtistStatePatterns on ArtistState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ArtistInitial value)?  initial,TResult Function( ArtistLoading value)?  loading,TResult Function( ArtistLoaded value)?  loaded,TResult Function( ArtistError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ArtistInitial() when initial != null:
return initial(_that);case ArtistLoading() when loading != null:
return loading(_that);case ArtistLoaded() when loaded != null:
return loaded(_that);case ArtistError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ArtistInitial value)  initial,required TResult Function( ArtistLoading value)  loading,required TResult Function( ArtistLoaded value)  loaded,required TResult Function( ArtistError value)  error,}){
final _that = this;
switch (_that) {
case ArtistInitial():
return initial(_that);case ArtistLoading():
return loading(_that);case ArtistLoaded():
return loaded(_that);case ArtistError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ArtistInitial value)?  initial,TResult? Function( ArtistLoading value)?  loading,TResult? Function( ArtistLoaded value)?  loaded,TResult? Function( ArtistError value)?  error,}){
final _that = this;
switch (_that) {
case ArtistInitial() when initial != null:
return initial(_that);case ArtistLoading() when loading != null:
return loading(_that);case ArtistLoaded() when loaded != null:
return loaded(_that);case ArtistError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Artist> artists)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ArtistInitial() when initial != null:
return initial();case ArtistLoading() when loading != null:
return loading();case ArtistLoaded() when loaded != null:
return loaded(_that.artists);case ArtistError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Artist> artists)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case ArtistInitial():
return initial();case ArtistLoading():
return loading();case ArtistLoaded():
return loaded(_that.artists);case ArtistError():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Artist> artists)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case ArtistInitial() when initial != null:
return initial();case ArtistLoading() when loading != null:
return loading();case ArtistLoaded() when loaded != null:
return loaded(_that.artists);case ArtistError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ArtistInitial implements ArtistState {
  const ArtistInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArtistInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArtistState.initial()';
}


}




/// @nodoc


class ArtistLoading implements ArtistState {
  const ArtistLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArtistLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArtistState.loading()';
}


}




/// @nodoc


class ArtistLoaded implements ArtistState {
  const ArtistLoaded(final  List<Artist> artists): _artists = artists;
  

 final  List<Artist> _artists;
 List<Artist> get artists {
  if (_artists is EqualUnmodifiableListView) return _artists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_artists);
}


/// Create a copy of ArtistState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArtistLoadedCopyWith<ArtistLoaded> get copyWith => _$ArtistLoadedCopyWithImpl<ArtistLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArtistLoaded&&const DeepCollectionEquality().equals(other._artists, _artists));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_artists));

@override
String toString() {
  return 'ArtistState.loaded(artists: $artists)';
}


}

/// @nodoc
abstract mixin class $ArtistLoadedCopyWith<$Res> implements $ArtistStateCopyWith<$Res> {
  factory $ArtistLoadedCopyWith(ArtistLoaded value, $Res Function(ArtistLoaded) _then) = _$ArtistLoadedCopyWithImpl;
@useResult
$Res call({
 List<Artist> artists
});




}
/// @nodoc
class _$ArtistLoadedCopyWithImpl<$Res>
    implements $ArtistLoadedCopyWith<$Res> {
  _$ArtistLoadedCopyWithImpl(this._self, this._then);

  final ArtistLoaded _self;
  final $Res Function(ArtistLoaded) _then;

/// Create a copy of ArtistState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? artists = null,}) {
  return _then(ArtistLoaded(
null == artists ? _self._artists : artists // ignore: cast_nullable_to_non_nullable
as List<Artist>,
  ));
}


}

/// @nodoc


class ArtistError implements ArtistState {
  const ArtistError(this.message);
  

 final  String message;

/// Create a copy of ArtistState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArtistErrorCopyWith<ArtistError> get copyWith => _$ArtistErrorCopyWithImpl<ArtistError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArtistError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ArtistState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ArtistErrorCopyWith<$Res> implements $ArtistStateCopyWith<$Res> {
  factory $ArtistErrorCopyWith(ArtistError value, $Res Function(ArtistError) _then) = _$ArtistErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ArtistErrorCopyWithImpl<$Res>
    implements $ArtistErrorCopyWith<$Res> {
  _$ArtistErrorCopyWithImpl(this._self, this._then);

  final ArtistError _self;
  final $Res Function(ArtistError) _then;

/// Create a copy of ArtistState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ArtistError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
