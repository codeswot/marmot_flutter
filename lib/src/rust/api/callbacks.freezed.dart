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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CallbackResult_Ok value)?  ok,TResult Function( CallbackResult_Missing value)?  missing,TResult Function( CallbackResult_Failed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CallbackResult_Ok() when ok != null:
return ok(_that);case CallbackResult_Missing() when missing != null:
return missing(_that);case CallbackResult_Failed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CallbackResult_Ok value)  ok,required TResult Function( CallbackResult_Missing value)  missing,required TResult Function( CallbackResult_Failed value)  failed,}){
final _that = this;
switch (_that) {
case CallbackResult_Ok():
return ok(_that);case CallbackResult_Missing():
return missing(_that);case CallbackResult_Failed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CallbackResult_Ok value)?  ok,TResult? Function( CallbackResult_Missing value)?  missing,TResult? Function( CallbackResult_Failed value)?  failed,}){
final _that = this;
switch (_that) {
case CallbackResult_Ok() when ok != null:
return ok(_that);case CallbackResult_Missing() when missing != null:
return missing(_that);case CallbackResult_Failed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String value)?  ok,TResult Function()?  missing,TResult Function( String message)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CallbackResult_Ok() when ok != null:
return ok(_that.value);case CallbackResult_Missing() when missing != null:
return missing();case CallbackResult_Failed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String value)  ok,required TResult Function()  missing,required TResult Function( String message)  failed,}) {final _that = this;
switch (_that) {
case CallbackResult_Ok():
return ok(_that.value);case CallbackResult_Missing():
return missing();case CallbackResult_Failed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String value)?  ok,TResult? Function()?  missing,TResult? Function( String message)?  failed,}) {final _that = this;
switch (_that) {
case CallbackResult_Ok() when ok != null:
return ok(_that.value);case CallbackResult_Missing() when missing != null:
return missing();case CallbackResult_Failed() when failed != null:
return failed(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class CallbackResult_Ok extends CallbackResult {
  const CallbackResult_Ok({required this.value}): super._();
  

 final  String value;

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallbackResult_OkCopyWith<CallbackResult_Ok> get copyWith => _$CallbackResult_OkCopyWithImpl<CallbackResult_Ok>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallbackResult_Ok&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'CallbackResult.ok(value: $value)';
}


}

/// @nodoc
abstract mixin class $CallbackResult_OkCopyWith<$Res> implements $CallbackResultCopyWith<$Res> {
  factory $CallbackResult_OkCopyWith(CallbackResult_Ok value, $Res Function(CallbackResult_Ok) _then) = _$CallbackResult_OkCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class _$CallbackResult_OkCopyWithImpl<$Res>
    implements $CallbackResult_OkCopyWith<$Res> {
  _$CallbackResult_OkCopyWithImpl(this._self, this._then);

  final CallbackResult_Ok _self;
  final $Res Function(CallbackResult_Ok) _then;

/// Create a copy of CallbackResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(CallbackResult_Ok(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CallbackResult_Missing extends CallbackResult {
  const CallbackResult_Missing(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallbackResult_Missing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallbackResult.missing()';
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
