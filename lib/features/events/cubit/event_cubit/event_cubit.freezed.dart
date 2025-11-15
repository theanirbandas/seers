// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EventState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EventState()';
}


}

/// @nodoc
class $EventStateCopyWith<$Res>  {
$EventStateCopyWith(EventState _, $Res Function(EventState) __);
}


/// Adds pattern-matching-related methods to [EventState].
extension EventStatePatterns on EventState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EventInitial value)?  initial,TResult Function( EventLoading value)?  loading,TResult Function( EventLoaded value)?  loaded,TResult Function( EventError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EventInitial() when initial != null:
return initial(_that);case EventLoading() when loading != null:
return loading(_that);case EventLoaded() when loaded != null:
return loaded(_that);case EventError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EventInitial value)  initial,required TResult Function( EventLoading value)  loading,required TResult Function( EventLoaded value)  loaded,required TResult Function( EventError value)  error,}){
final _that = this;
switch (_that) {
case EventInitial():
return initial(_that);case EventLoading():
return loading(_that);case EventLoaded():
return loaded(_that);case EventError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EventInitial value)?  initial,TResult? Function( EventLoading value)?  loading,TResult? Function( EventLoaded value)?  loaded,TResult? Function( EventError value)?  error,}){
final _that = this;
switch (_that) {
case EventInitial() when initial != null:
return initial(_that);case EventLoading() when loading != null:
return loading(_that);case EventLoaded() when loaded != null:
return loaded(_that);case EventError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Event> events)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EventInitial() when initial != null:
return initial();case EventLoading() when loading != null:
return loading();case EventLoaded() when loaded != null:
return loaded(_that.events);case EventError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Event> events)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case EventInitial():
return initial();case EventLoading():
return loading();case EventLoaded():
return loaded(_that.events);case EventError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Event> events)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case EventInitial() when initial != null:
return initial();case EventLoading() when loading != null:
return loading();case EventLoaded() when loaded != null:
return loaded(_that.events);case EventError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class EventInitial implements EventState {
  const EventInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EventState.initial()';
}


}




/// @nodoc


class EventLoading implements EventState {
  const EventLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EventState.loading()';
}


}




/// @nodoc


class EventLoaded implements EventState {
  const EventLoaded(final  List<Event> events): _events = events;
  

 final  List<Event> _events;
 List<Event> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}


/// Create a copy of EventState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventLoadedCopyWith<EventLoaded> get copyWith => _$EventLoadedCopyWithImpl<EventLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventLoaded&&const DeepCollectionEquality().equals(other._events, _events));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_events));

@override
String toString() {
  return 'EventState.loaded(events: $events)';
}


}

/// @nodoc
abstract mixin class $EventLoadedCopyWith<$Res> implements $EventStateCopyWith<$Res> {
  factory $EventLoadedCopyWith(EventLoaded value, $Res Function(EventLoaded) _then) = _$EventLoadedCopyWithImpl;
@useResult
$Res call({
 List<Event> events
});




}
/// @nodoc
class _$EventLoadedCopyWithImpl<$Res>
    implements $EventLoadedCopyWith<$Res> {
  _$EventLoadedCopyWithImpl(this._self, this._then);

  final EventLoaded _self;
  final $Res Function(EventLoaded) _then;

/// Create a copy of EventState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? events = null,}) {
  return _then(EventLoaded(
null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<Event>,
  ));
}


}

/// @nodoc


class EventError implements EventState {
  const EventError(this.message);
  

 final  String message;

/// Create a copy of EventState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventErrorCopyWith<EventError> get copyWith => _$EventErrorCopyWithImpl<EventError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'EventState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $EventErrorCopyWith<$Res> implements $EventStateCopyWith<$Res> {
  factory $EventErrorCopyWith(EventError value, $Res Function(EventError) _then) = _$EventErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$EventErrorCopyWithImpl<$Res>
    implements $EventErrorCopyWith<$Res> {
  _$EventErrorCopyWithImpl(this._self, this._then);

  final EventError _self;
  final $Res Function(EventError) _then;

/// Create a copy of EventState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(EventError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
