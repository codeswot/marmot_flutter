// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'callbacks.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CallbackResult {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallbackResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallbackResult()';
}


}

/// @nodoc
class $CallbackResultCopyWith<$Res>  {
$CallbackResultCopyWith(CallbackResult _, $Res Function(CallbackResult) __);
}


/// Adds pattern-matching-related methods to [CallbackResult].
extension CallbackResultPatterns on CallbackResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CallbackResult_Bool value)?  bool,TResult Function( CallbackResult_Text value)?  text,TResult Function( CallbackResult_Unit value)?  unit,TResult Function( CallbackResult_Err value)?  err,TResult Function( CallbackResult_Failed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CallbackResult_Bool() when bool != null:
return bool(_that);case CallbackResult_Text() when text != null:
return text(_that);case CallbackResult_Unit() when unit != null:
return unit(_that);case CallbackResult_Err() when err != null:
return err(_that);case CallbackResult_Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CallbackResult_Bool value)  bool,required TResult Function( CallbackResult_Text value)  text,required TResult Function( CallbackResult_Unit value)  unit,required TResult Function( CallbackResult_Err value)  err,required TResult Function( CallbackResult_Failed value)  failed,}){
final _that = this;
switch (_that) {
case CallbackResult_Bool():
return bool(_that);case CallbackResult_Text():
return text(_that);case CallbackResult_Unit():
return unit(_that);case CallbackResult_Err():
return err(_that);case CallbackResult_Failed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CallbackResult_Bool value)?  bool,TResult? Function( CallbackResult_Text value)?  text,TResult? Function( CallbackResult_Unit value)?  unit,TResult? Function( CallbackResult_Err value)?  err,TResult? Function( CallbackResult_Failed value)?  failed,}){
final _that = this;
switch (_that) {
case CallbackResult_Bool() when bool != null:
return bool(_that);case CallbackResult_Text() when text != null:
return text(_that);case CallbackResult_Unit() when unit != null:
return unit(_that);case CallbackResult_Err() when err != null:
return err(_that);case CallbackResult_Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool field0)?  bool,TResult Function( String field0)?  text,TResult Function()?  unit,TResult Function( MarmotKitError error)?  err,TResult Function( String message)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CallbackResult_Bool() when bool != null:
return bool(_that.field0);case CallbackResult_Text() when text != null:
return text(_that.field0);case CallbackResult_Unit() when unit != null:
return unit();case CallbackResult_Err() when err != null:
return err(_that.error);case CallbackResult_Failed() when failed != null:
return failed(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool field0)  bool,required TResult Function( String field0)  text,required TResult Function()  unit,required TResult Function( MarmotKitError error)  err,required TResult Function( String message)  failed,}) {final _that = this;
switch (_that) {
case CallbackResult_Bool():
return bool(_that.field0);case CallbackResult_Text():
return text(_that.field0);case CallbackResult_Unit():
return unit();case CallbackResult_Err():
return err(_that.error);case CallbackResult_Failed():
return failed(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool field0)?  bool,TResult? Function( String field0)?  text,TResult? Function()?  unit,TResult? Function( MarmotKitError error)?  err,TResult? Function( String message)?  failed,}) {final _that = this;
switch (_that) {
case CallbackResult_Bool() when bool != null:
return bool(_that.field0);case CallbackResult_Text() when text != null:
return text(_that.field0);case CallbackResult_Unit() when unit != null:
return unit();case CallbackResult_Err() when err != null:
return err(_that.error);case CallbackResult_Failed() when failed != null:
return failed(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class CallbackResult_Bool extends CallbackResult {
  const CallbackResult_Bool(this.field0): super._();
  

 final  bool field0;

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallbackResult_BoolCopyWith<CallbackResult_Bool> get copyWith => _$CallbackResult_BoolCopyWithImpl<CallbackResult_Bool>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallbackResult_Bool&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'CallbackResult.bool(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $CallbackResult_BoolCopyWith<$Res> implements $CallbackResultCopyWith<$Res> {
  factory $CallbackResult_BoolCopyWith(CallbackResult_Bool value, $Res Function(CallbackResult_Bool) _then) = _$CallbackResult_BoolCopyWithImpl;
@useResult
$Res call({
 bool field0
});




}
/// @nodoc
class _$CallbackResult_BoolCopyWithImpl<$Res>
    implements $CallbackResult_BoolCopyWith<$Res> {
  _$CallbackResult_BoolCopyWithImpl(this._self, this._then);

  final CallbackResult_Bool _self;
  final $Res Function(CallbackResult_Bool) _then;

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(CallbackResult_Bool(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CallbackResult_Text extends CallbackResult {
  const CallbackResult_Text(this.field0): super._();
  

 final  String field0;

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallbackResult_TextCopyWith<CallbackResult_Text> get copyWith => _$CallbackResult_TextCopyWithImpl<CallbackResult_Text>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallbackResult_Text&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'CallbackResult.text(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $CallbackResult_TextCopyWith<$Res> implements $CallbackResultCopyWith<$Res> {
  factory $CallbackResult_TextCopyWith(CallbackResult_Text value, $Res Function(CallbackResult_Text) _then) = _$CallbackResult_TextCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$CallbackResult_TextCopyWithImpl<$Res>
    implements $CallbackResult_TextCopyWith<$Res> {
  _$CallbackResult_TextCopyWithImpl(this._self, this._then);

  final CallbackResult_Text _self;
  final $Res Function(CallbackResult_Text) _then;

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(CallbackResult_Text(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CallbackResult_Unit extends CallbackResult {
  const CallbackResult_Unit(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallbackResult_Unit);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallbackResult.unit()';
}


}




/// @nodoc


class CallbackResult_Err extends CallbackResult {
  const CallbackResult_Err({required this.error}): super._();
  

 final  MarmotKitError error;

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallbackResult_ErrCopyWith<CallbackResult_Err> get copyWith => _$CallbackResult_ErrCopyWithImpl<CallbackResult_Err>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallbackResult_Err&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'CallbackResult.err(error: $error)';
}


}

/// @nodoc
abstract mixin class $CallbackResult_ErrCopyWith<$Res> implements $CallbackResultCopyWith<$Res> {
  factory $CallbackResult_ErrCopyWith(CallbackResult_Err value, $Res Function(CallbackResult_Err) _then) = _$CallbackResult_ErrCopyWithImpl;
@useResult
$Res call({
 MarmotKitError error
});


$MarmotKitErrorCopyWith<$Res> get error;

}
/// @nodoc
class _$CallbackResult_ErrCopyWithImpl<$Res>
    implements $CallbackResult_ErrCopyWith<$Res> {
  _$CallbackResult_ErrCopyWithImpl(this._self, this._then);

  final CallbackResult_Err _self;
  final $Res Function(CallbackResult_Err) _then;

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(CallbackResult_Err(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as MarmotKitError,
  ));
}

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MarmotKitErrorCopyWith<$Res> get error {
  
  return $MarmotKitErrorCopyWith<$Res>(_self.error, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}

/// @nodoc


class CallbackResult_Failed extends CallbackResult {
  const CallbackResult_Failed({required this.message}): super._();
  

 final  String message;

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallbackResult_FailedCopyWith<CallbackResult_Failed> get copyWith => _$CallbackResult_FailedCopyWithImpl<CallbackResult_Failed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallbackResult_Failed&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CallbackResult.failed(message: $message)';
}


}

/// @nodoc
abstract mixin class $CallbackResult_FailedCopyWith<$Res> implements $CallbackResultCopyWith<$Res> {
  factory $CallbackResult_FailedCopyWith(CallbackResult_Failed value, $Res Function(CallbackResult_Failed) _then) = _$CallbackResult_FailedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$CallbackResult_FailedCopyWithImpl<$Res>
    implements $CallbackResult_FailedCopyWith<$Res> {
  _$CallbackResult_FailedCopyWithImpl(this._self, this._then);

  final CallbackResult_Failed _self;
  final $Res Function(CallbackResult_Failed) _then;

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(CallbackResult_Failed(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
