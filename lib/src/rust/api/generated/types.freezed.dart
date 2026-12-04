// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountAttachmentPageReadFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountAttachmentPageReadFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountAttachmentPageReadFfi()';
}


}

/// @nodoc
class $AccountAttachmentPageReadFfiCopyWith<$Res>  {
$AccountAttachmentPageReadFfiCopyWith(AccountAttachmentPageReadFfi _, $Res Function(AccountAttachmentPageReadFfi) __);
}


/// Adds pattern-matching-related methods to [AccountAttachmentPageReadFfi].
extension AccountAttachmentPageReadFfiPatterns on AccountAttachmentPageReadFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccountAttachmentPageReadFfi_Page value)?  page,TResult Function( AccountAttachmentPageReadFfi_RestartRequired value)?  restartRequired,TResult Function( AccountAttachmentPageReadFfi_CursorMismatch value)?  cursorMismatch,TResult Function( AccountAttachmentPageReadFfi_InvalidQuery value)?  invalidQuery,TResult Function( AccountAttachmentPageReadFfi_InvalidLimit value)?  invalidLimit,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccountAttachmentPageReadFfi_Page() when page != null:
return page(_that);case AccountAttachmentPageReadFfi_RestartRequired() when restartRequired != null:
return restartRequired(_that);case AccountAttachmentPageReadFfi_CursorMismatch() when cursorMismatch != null:
return cursorMismatch(_that);case AccountAttachmentPageReadFfi_InvalidQuery() when invalidQuery != null:
return invalidQuery(_that);case AccountAttachmentPageReadFfi_InvalidLimit() when invalidLimit != null:
return invalidLimit(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccountAttachmentPageReadFfi_Page value)  page,required TResult Function( AccountAttachmentPageReadFfi_RestartRequired value)  restartRequired,required TResult Function( AccountAttachmentPageReadFfi_CursorMismatch value)  cursorMismatch,required TResult Function( AccountAttachmentPageReadFfi_InvalidQuery value)  invalidQuery,required TResult Function( AccountAttachmentPageReadFfi_InvalidLimit value)  invalidLimit,}){
final _that = this;
switch (_that) {
case AccountAttachmentPageReadFfi_Page():
return page(_that);case AccountAttachmentPageReadFfi_RestartRequired():
return restartRequired(_that);case AccountAttachmentPageReadFfi_CursorMismatch():
return cursorMismatch(_that);case AccountAttachmentPageReadFfi_InvalidQuery():
return invalidQuery(_that);case AccountAttachmentPageReadFfi_InvalidLimit():
return invalidLimit(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccountAttachmentPageReadFfi_Page value)?  page,TResult? Function( AccountAttachmentPageReadFfi_RestartRequired value)?  restartRequired,TResult? Function( AccountAttachmentPageReadFfi_CursorMismatch value)?  cursorMismatch,TResult? Function( AccountAttachmentPageReadFfi_InvalidQuery value)?  invalidQuery,TResult? Function( AccountAttachmentPageReadFfi_InvalidLimit value)?  invalidLimit,}){
final _that = this;
switch (_that) {
case AccountAttachmentPageReadFfi_Page() when page != null:
return page(_that);case AccountAttachmentPageReadFfi_RestartRequired() when restartRequired != null:
return restartRequired(_that);case AccountAttachmentPageReadFfi_CursorMismatch() when cursorMismatch != null:
return cursorMismatch(_that);case AccountAttachmentPageReadFfi_InvalidQuery() when invalidQuery != null:
return invalidQuery(_that);case AccountAttachmentPageReadFfi_InvalidLimit() when invalidLimit != null:
return invalidLimit(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AccountAttachmentPageFfi page)?  page,TResult Function()?  restartRequired,TResult Function()?  cursorMismatch,TResult Function()?  invalidQuery,TResult Function()?  invalidLimit,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccountAttachmentPageReadFfi_Page() when page != null:
return page(_that.page);case AccountAttachmentPageReadFfi_RestartRequired() when restartRequired != null:
return restartRequired();case AccountAttachmentPageReadFfi_CursorMismatch() when cursorMismatch != null:
return cursorMismatch();case AccountAttachmentPageReadFfi_InvalidQuery() when invalidQuery != null:
return invalidQuery();case AccountAttachmentPageReadFfi_InvalidLimit() when invalidLimit != null:
return invalidLimit();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AccountAttachmentPageFfi page)  page,required TResult Function()  restartRequired,required TResult Function()  cursorMismatch,required TResult Function()  invalidQuery,required TResult Function()  invalidLimit,}) {final _that = this;
switch (_that) {
case AccountAttachmentPageReadFfi_Page():
return page(_that.page);case AccountAttachmentPageReadFfi_RestartRequired():
return restartRequired();case AccountAttachmentPageReadFfi_CursorMismatch():
return cursorMismatch();case AccountAttachmentPageReadFfi_InvalidQuery():
return invalidQuery();case AccountAttachmentPageReadFfi_InvalidLimit():
return invalidLimit();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AccountAttachmentPageFfi page)?  page,TResult? Function()?  restartRequired,TResult? Function()?  cursorMismatch,TResult? Function()?  invalidQuery,TResult? Function()?  invalidLimit,}) {final _that = this;
switch (_that) {
case AccountAttachmentPageReadFfi_Page() when page != null:
return page(_that.page);case AccountAttachmentPageReadFfi_RestartRequired() when restartRequired != null:
return restartRequired();case AccountAttachmentPageReadFfi_CursorMismatch() when cursorMismatch != null:
return cursorMismatch();case AccountAttachmentPageReadFfi_InvalidQuery() when invalidQuery != null:
return invalidQuery();case AccountAttachmentPageReadFfi_InvalidLimit() when invalidLimit != null:
return invalidLimit();case _:
  return null;

}
}

}

/// @nodoc


class AccountAttachmentPageReadFfi_Page extends AccountAttachmentPageReadFfi {
  const AccountAttachmentPageReadFfi_Page({required this.page}): super._();
  

 final  AccountAttachmentPageFfi page;

/// Create a copy of AccountAttachmentPageReadFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountAttachmentPageReadFfi_PageCopyWith<AccountAttachmentPageReadFfi_Page> get copyWith => _$AccountAttachmentPageReadFfi_PageCopyWithImpl<AccountAttachmentPageReadFfi_Page>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountAttachmentPageReadFfi_Page&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'AccountAttachmentPageReadFfi.page(page: $page)';
}


}

/// @nodoc
abstract mixin class $AccountAttachmentPageReadFfi_PageCopyWith<$Res> implements $AccountAttachmentPageReadFfiCopyWith<$Res> {
  factory $AccountAttachmentPageReadFfi_PageCopyWith(AccountAttachmentPageReadFfi_Page value, $Res Function(AccountAttachmentPageReadFfi_Page) _then) = _$AccountAttachmentPageReadFfi_PageCopyWithImpl;
@useResult
$Res call({
 AccountAttachmentPageFfi page
});




}
/// @nodoc
class _$AccountAttachmentPageReadFfi_PageCopyWithImpl<$Res>
    implements $AccountAttachmentPageReadFfi_PageCopyWith<$Res> {
  _$AccountAttachmentPageReadFfi_PageCopyWithImpl(this._self, this._then);

  final AccountAttachmentPageReadFfi_Page _self;
  final $Res Function(AccountAttachmentPageReadFfi_Page) _then;

/// Create a copy of AccountAttachmentPageReadFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(AccountAttachmentPageReadFfi_Page(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as AccountAttachmentPageFfi,
  ));
}


}

/// @nodoc


class AccountAttachmentPageReadFfi_RestartRequired extends AccountAttachmentPageReadFfi {
  const AccountAttachmentPageReadFfi_RestartRequired(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountAttachmentPageReadFfi_RestartRequired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountAttachmentPageReadFfi.restartRequired()';
}


}




/// @nodoc


class AccountAttachmentPageReadFfi_CursorMismatch extends AccountAttachmentPageReadFfi {
  const AccountAttachmentPageReadFfi_CursorMismatch(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountAttachmentPageReadFfi_CursorMismatch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountAttachmentPageReadFfi.cursorMismatch()';
}


}




/// @nodoc


class AccountAttachmentPageReadFfi_InvalidQuery extends AccountAttachmentPageReadFfi {
  const AccountAttachmentPageReadFfi_InvalidQuery(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountAttachmentPageReadFfi_InvalidQuery);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountAttachmentPageReadFfi.invalidQuery()';
}


}




/// @nodoc


class AccountAttachmentPageReadFfi_InvalidLimit extends AccountAttachmentPageReadFfi {
  const AccountAttachmentPageReadFfi_InvalidLimit(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountAttachmentPageReadFfi_InvalidLimit);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountAttachmentPageReadFfi.invalidLimit()';
}


}




/// @nodoc
mixin _$AccountAttentionStateFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountAttentionStateFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountAttentionStateFfi()';
}


}

/// @nodoc
class $AccountAttentionStateFfiCopyWith<$Res>  {
$AccountAttentionStateFfiCopyWith(AccountAttentionStateFfi _, $Res Function(AccountAttentionStateFfi) __);
}


/// Adds pattern-matching-related methods to [AccountAttentionStateFfi].
extension AccountAttentionStateFfiPatterns on AccountAttentionStateFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccountAttentionStateFfi_Ready value)?  ready,TResult Function( AccountAttentionStateFfi_Unavailable value)?  unavailable,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccountAttentionStateFfi_Ready() when ready != null:
return ready(_that);case AccountAttentionStateFfi_Unavailable() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccountAttentionStateFfi_Ready value)  ready,required TResult Function( AccountAttentionStateFfi_Unavailable value)  unavailable,}){
final _that = this;
switch (_that) {
case AccountAttentionStateFfi_Ready():
return ready(_that);case AccountAttentionStateFfi_Unavailable():
return unavailable(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccountAttentionStateFfi_Ready value)?  ready,TResult? Function( AccountAttentionStateFfi_Unavailable value)?  unavailable,}){
final _that = this;
switch (_that) {
case AccountAttentionStateFfi_Ready() when ready != null:
return ready(_that);case AccountAttentionStateFfi_Unavailable() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AccountAttentionTotalFfi total)?  ready,TResult Function( AccountAttentionUnavailableFfi reason)?  unavailable,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccountAttentionStateFfi_Ready() when ready != null:
return ready(_that.total);case AccountAttentionStateFfi_Unavailable() when unavailable != null:
return unavailable(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AccountAttentionTotalFfi total)  ready,required TResult Function( AccountAttentionUnavailableFfi reason)  unavailable,}) {final _that = this;
switch (_that) {
case AccountAttentionStateFfi_Ready():
return ready(_that.total);case AccountAttentionStateFfi_Unavailable():
return unavailable(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AccountAttentionTotalFfi total)?  ready,TResult? Function( AccountAttentionUnavailableFfi reason)?  unavailable,}) {final _that = this;
switch (_that) {
case AccountAttentionStateFfi_Ready() when ready != null:
return ready(_that.total);case AccountAttentionStateFfi_Unavailable() when unavailable != null:
return unavailable(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class AccountAttentionStateFfi_Ready extends AccountAttentionStateFfi {
  const AccountAttentionStateFfi_Ready({required this.total}): super._();
  

 final  AccountAttentionTotalFfi total;

/// Create a copy of AccountAttentionStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountAttentionStateFfi_ReadyCopyWith<AccountAttentionStateFfi_Ready> get copyWith => _$AccountAttentionStateFfi_ReadyCopyWithImpl<AccountAttentionStateFfi_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountAttentionStateFfi_Ready&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,total);

@override
String toString() {
  return 'AccountAttentionStateFfi.ready(total: $total)';
}


}

/// @nodoc
abstract mixin class $AccountAttentionStateFfi_ReadyCopyWith<$Res> implements $AccountAttentionStateFfiCopyWith<$Res> {
  factory $AccountAttentionStateFfi_ReadyCopyWith(AccountAttentionStateFfi_Ready value, $Res Function(AccountAttentionStateFfi_Ready) _then) = _$AccountAttentionStateFfi_ReadyCopyWithImpl;
@useResult
$Res call({
 AccountAttentionTotalFfi total
});




}
/// @nodoc
class _$AccountAttentionStateFfi_ReadyCopyWithImpl<$Res>
    implements $AccountAttentionStateFfi_ReadyCopyWith<$Res> {
  _$AccountAttentionStateFfi_ReadyCopyWithImpl(this._self, this._then);

  final AccountAttentionStateFfi_Ready _self;
  final $Res Function(AccountAttentionStateFfi_Ready) _then;

/// Create a copy of AccountAttentionStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? total = null,}) {
  return _then(AccountAttentionStateFfi_Ready(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as AccountAttentionTotalFfi,
  ));
}


}

/// @nodoc


class AccountAttentionStateFfi_Unavailable extends AccountAttentionStateFfi {
  const AccountAttentionStateFfi_Unavailable({required this.reason}): super._();
  

 final  AccountAttentionUnavailableFfi reason;

/// Create a copy of AccountAttentionStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountAttentionStateFfi_UnavailableCopyWith<AccountAttentionStateFfi_Unavailable> get copyWith => _$AccountAttentionStateFfi_UnavailableCopyWithImpl<AccountAttentionStateFfi_Unavailable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountAttentionStateFfi_Unavailable&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'AccountAttentionStateFfi.unavailable(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $AccountAttentionStateFfi_UnavailableCopyWith<$Res> implements $AccountAttentionStateFfiCopyWith<$Res> {
  factory $AccountAttentionStateFfi_UnavailableCopyWith(AccountAttentionStateFfi_Unavailable value, $Res Function(AccountAttentionStateFfi_Unavailable) _then) = _$AccountAttentionStateFfi_UnavailableCopyWithImpl;
@useResult
$Res call({
 AccountAttentionUnavailableFfi reason
});




}
/// @nodoc
class _$AccountAttentionStateFfi_UnavailableCopyWithImpl<$Res>
    implements $AccountAttentionStateFfi_UnavailableCopyWith<$Res> {
  _$AccountAttentionStateFfi_UnavailableCopyWithImpl(this._self, this._then);

  final AccountAttentionStateFfi_Unavailable _self;
  final $Res Function(AccountAttentionStateFfi_Unavailable) _then;

/// Create a copy of AccountAttentionStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(AccountAttentionStateFfi_Unavailable(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as AccountAttentionUnavailableFfi,
  ));
}


}

/// @nodoc
mixin _$AttachmentPageReadFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttachmentPageReadFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AttachmentPageReadFfi()';
}


}

/// @nodoc
class $AttachmentPageReadFfiCopyWith<$Res>  {
$AttachmentPageReadFfiCopyWith(AttachmentPageReadFfi _, $Res Function(AttachmentPageReadFfi) __);
}


/// Adds pattern-matching-related methods to [AttachmentPageReadFfi].
extension AttachmentPageReadFfiPatterns on AttachmentPageReadFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AttachmentPageReadFfi_Page value)?  page,TResult Function( AttachmentPageReadFfi_RestartRequired value)?  restartRequired,TResult Function( AttachmentPageReadFfi_CursorMismatch value)?  cursorMismatch,TResult Function( AttachmentPageReadFfi_InvalidLimit value)?  invalidLimit,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AttachmentPageReadFfi_Page() when page != null:
return page(_that);case AttachmentPageReadFfi_RestartRequired() when restartRequired != null:
return restartRequired(_that);case AttachmentPageReadFfi_CursorMismatch() when cursorMismatch != null:
return cursorMismatch(_that);case AttachmentPageReadFfi_InvalidLimit() when invalidLimit != null:
return invalidLimit(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AttachmentPageReadFfi_Page value)  page,required TResult Function( AttachmentPageReadFfi_RestartRequired value)  restartRequired,required TResult Function( AttachmentPageReadFfi_CursorMismatch value)  cursorMismatch,required TResult Function( AttachmentPageReadFfi_InvalidLimit value)  invalidLimit,}){
final _that = this;
switch (_that) {
case AttachmentPageReadFfi_Page():
return page(_that);case AttachmentPageReadFfi_RestartRequired():
return restartRequired(_that);case AttachmentPageReadFfi_CursorMismatch():
return cursorMismatch(_that);case AttachmentPageReadFfi_InvalidLimit():
return invalidLimit(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AttachmentPageReadFfi_Page value)?  page,TResult? Function( AttachmentPageReadFfi_RestartRequired value)?  restartRequired,TResult? Function( AttachmentPageReadFfi_CursorMismatch value)?  cursorMismatch,TResult? Function( AttachmentPageReadFfi_InvalidLimit value)?  invalidLimit,}){
final _that = this;
switch (_that) {
case AttachmentPageReadFfi_Page() when page != null:
return page(_that);case AttachmentPageReadFfi_RestartRequired() when restartRequired != null:
return restartRequired(_that);case AttachmentPageReadFfi_CursorMismatch() when cursorMismatch != null:
return cursorMismatch(_that);case AttachmentPageReadFfi_InvalidLimit() when invalidLimit != null:
return invalidLimit(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AttachmentPageFfi page)?  page,TResult Function()?  restartRequired,TResult Function()?  cursorMismatch,TResult Function()?  invalidLimit,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AttachmentPageReadFfi_Page() when page != null:
return page(_that.page);case AttachmentPageReadFfi_RestartRequired() when restartRequired != null:
return restartRequired();case AttachmentPageReadFfi_CursorMismatch() when cursorMismatch != null:
return cursorMismatch();case AttachmentPageReadFfi_InvalidLimit() when invalidLimit != null:
return invalidLimit();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AttachmentPageFfi page)  page,required TResult Function()  restartRequired,required TResult Function()  cursorMismatch,required TResult Function()  invalidLimit,}) {final _that = this;
switch (_that) {
case AttachmentPageReadFfi_Page():
return page(_that.page);case AttachmentPageReadFfi_RestartRequired():
return restartRequired();case AttachmentPageReadFfi_CursorMismatch():
return cursorMismatch();case AttachmentPageReadFfi_InvalidLimit():
return invalidLimit();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AttachmentPageFfi page)?  page,TResult? Function()?  restartRequired,TResult? Function()?  cursorMismatch,TResult? Function()?  invalidLimit,}) {final _that = this;
switch (_that) {
case AttachmentPageReadFfi_Page() when page != null:
return page(_that.page);case AttachmentPageReadFfi_RestartRequired() when restartRequired != null:
return restartRequired();case AttachmentPageReadFfi_CursorMismatch() when cursorMismatch != null:
return cursorMismatch();case AttachmentPageReadFfi_InvalidLimit() when invalidLimit != null:
return invalidLimit();case _:
  return null;

}
}

}

/// @nodoc


class AttachmentPageReadFfi_Page extends AttachmentPageReadFfi {
  const AttachmentPageReadFfi_Page({required this.page}): super._();
  

 final  AttachmentPageFfi page;

/// Create a copy of AttachmentPageReadFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttachmentPageReadFfi_PageCopyWith<AttachmentPageReadFfi_Page> get copyWith => _$AttachmentPageReadFfi_PageCopyWithImpl<AttachmentPageReadFfi_Page>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttachmentPageReadFfi_Page&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'AttachmentPageReadFfi.page(page: $page)';
}


}

/// @nodoc
abstract mixin class $AttachmentPageReadFfi_PageCopyWith<$Res> implements $AttachmentPageReadFfiCopyWith<$Res> {
  factory $AttachmentPageReadFfi_PageCopyWith(AttachmentPageReadFfi_Page value, $Res Function(AttachmentPageReadFfi_Page) _then) = _$AttachmentPageReadFfi_PageCopyWithImpl;
@useResult
$Res call({
 AttachmentPageFfi page
});




}
/// @nodoc
class _$AttachmentPageReadFfi_PageCopyWithImpl<$Res>
    implements $AttachmentPageReadFfi_PageCopyWith<$Res> {
  _$AttachmentPageReadFfi_PageCopyWithImpl(this._self, this._then);

  final AttachmentPageReadFfi_Page _self;
  final $Res Function(AttachmentPageReadFfi_Page) _then;

/// Create a copy of AttachmentPageReadFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(AttachmentPageReadFfi_Page(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as AttachmentPageFfi,
  ));
}


}

/// @nodoc


class AttachmentPageReadFfi_RestartRequired extends AttachmentPageReadFfi {
  const AttachmentPageReadFfi_RestartRequired(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttachmentPageReadFfi_RestartRequired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AttachmentPageReadFfi.restartRequired()';
}


}




/// @nodoc


class AttachmentPageReadFfi_CursorMismatch extends AttachmentPageReadFfi {
  const AttachmentPageReadFfi_CursorMismatch(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttachmentPageReadFfi_CursorMismatch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AttachmentPageReadFfi.cursorMismatch()';
}


}




/// @nodoc


class AttachmentPageReadFfi_InvalidLimit extends AttachmentPageReadFfi {
  const AttachmentPageReadFfi_InvalidLimit(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttachmentPageReadFfi_InvalidLimit);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AttachmentPageReadFfi.invalidLimit()';
}


}




/// @nodoc
mixin _$ChatHistoryImportStateFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatHistoryImportStateFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatHistoryImportStateFfi()';
}


}

/// @nodoc
class $ChatHistoryImportStateFfiCopyWith<$Res>  {
$ChatHistoryImportStateFfiCopyWith(ChatHistoryImportStateFfi _, $Res Function(ChatHistoryImportStateFfi) __);
}


/// Adds pattern-matching-related methods to [ChatHistoryImportStateFfi].
extension ChatHistoryImportStateFfiPatterns on ChatHistoryImportStateFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChatHistoryImportStateFfi_Receiving value)?  receiving,TResult Function( ChatHistoryImportStateFfi_Imported value)?  imported,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChatHistoryImportStateFfi_Receiving() when receiving != null:
return receiving(_that);case ChatHistoryImportStateFfi_Imported() when imported != null:
return imported(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChatHistoryImportStateFfi_Receiving value)  receiving,required TResult Function( ChatHistoryImportStateFfi_Imported value)  imported,}){
final _that = this;
switch (_that) {
case ChatHistoryImportStateFfi_Receiving():
return receiving(_that);case ChatHistoryImportStateFfi_Imported():
return imported(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChatHistoryImportStateFfi_Receiving value)?  receiving,TResult? Function( ChatHistoryImportStateFfi_Imported value)?  imported,}){
final _that = this;
switch (_that) {
case ChatHistoryImportStateFfi_Receiving() when receiving != null:
return receiving(_that);case ChatHistoryImportStateFfi_Imported() when imported != null:
return imported(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool retrying)?  receiving,TResult Function( HistoryImportSourceFfi from,  BigInt at)?  imported,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChatHistoryImportStateFfi_Receiving() when receiving != null:
return receiving(_that.retrying);case ChatHistoryImportStateFfi_Imported() when imported != null:
return imported(_that.from,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool retrying)  receiving,required TResult Function( HistoryImportSourceFfi from,  BigInt at)  imported,}) {final _that = this;
switch (_that) {
case ChatHistoryImportStateFfi_Receiving():
return receiving(_that.retrying);case ChatHistoryImportStateFfi_Imported():
return imported(_that.from,_that.at);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool retrying)?  receiving,TResult? Function( HistoryImportSourceFfi from,  BigInt at)?  imported,}) {final _that = this;
switch (_that) {
case ChatHistoryImportStateFfi_Receiving() when receiving != null:
return receiving(_that.retrying);case ChatHistoryImportStateFfi_Imported() when imported != null:
return imported(_that.from,_that.at);case _:
  return null;

}
}

}

/// @nodoc


class ChatHistoryImportStateFfi_Receiving extends ChatHistoryImportStateFfi {
  const ChatHistoryImportStateFfi_Receiving({required this.retrying}): super._();
  

 final  bool retrying;

/// Create a copy of ChatHistoryImportStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatHistoryImportStateFfi_ReceivingCopyWith<ChatHistoryImportStateFfi_Receiving> get copyWith => _$ChatHistoryImportStateFfi_ReceivingCopyWithImpl<ChatHistoryImportStateFfi_Receiving>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatHistoryImportStateFfi_Receiving&&(identical(other.retrying, retrying) || other.retrying == retrying));
}


@override
int get hashCode => Object.hash(runtimeType,retrying);

@override
String toString() {
  return 'ChatHistoryImportStateFfi.receiving(retrying: $retrying)';
}


}

/// @nodoc
abstract mixin class $ChatHistoryImportStateFfi_ReceivingCopyWith<$Res> implements $ChatHistoryImportStateFfiCopyWith<$Res> {
  factory $ChatHistoryImportStateFfi_ReceivingCopyWith(ChatHistoryImportStateFfi_Receiving value, $Res Function(ChatHistoryImportStateFfi_Receiving) _then) = _$ChatHistoryImportStateFfi_ReceivingCopyWithImpl;
@useResult
$Res call({
 bool retrying
});




}
/// @nodoc
class _$ChatHistoryImportStateFfi_ReceivingCopyWithImpl<$Res>
    implements $ChatHistoryImportStateFfi_ReceivingCopyWith<$Res> {
  _$ChatHistoryImportStateFfi_ReceivingCopyWithImpl(this._self, this._then);

  final ChatHistoryImportStateFfi_Receiving _self;
  final $Res Function(ChatHistoryImportStateFfi_Receiving) _then;

/// Create a copy of ChatHistoryImportStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? retrying = null,}) {
  return _then(ChatHistoryImportStateFfi_Receiving(
retrying: null == retrying ? _self.retrying : retrying // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ChatHistoryImportStateFfi_Imported extends ChatHistoryImportStateFfi {
  const ChatHistoryImportStateFfi_Imported({required this.from, required this.at}): super._();
  

 final  HistoryImportSourceFfi from;
 final  BigInt at;

/// Create a copy of ChatHistoryImportStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatHistoryImportStateFfi_ImportedCopyWith<ChatHistoryImportStateFfi_Imported> get copyWith => _$ChatHistoryImportStateFfi_ImportedCopyWithImpl<ChatHistoryImportStateFfi_Imported>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatHistoryImportStateFfi_Imported&&(identical(other.from, from) || other.from == from)&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode => Object.hash(runtimeType,from,at);

@override
String toString() {
  return 'ChatHistoryImportStateFfi.imported(from: $from, at: $at)';
}


}

/// @nodoc
abstract mixin class $ChatHistoryImportStateFfi_ImportedCopyWith<$Res> implements $ChatHistoryImportStateFfiCopyWith<$Res> {
  factory $ChatHistoryImportStateFfi_ImportedCopyWith(ChatHistoryImportStateFfi_Imported value, $Res Function(ChatHistoryImportStateFfi_Imported) _then) = _$ChatHistoryImportStateFfi_ImportedCopyWithImpl;
@useResult
$Res call({
 HistoryImportSourceFfi from, BigInt at
});




}
/// @nodoc
class _$ChatHistoryImportStateFfi_ImportedCopyWithImpl<$Res>
    implements $ChatHistoryImportStateFfi_ImportedCopyWith<$Res> {
  _$ChatHistoryImportStateFfi_ImportedCopyWithImpl(this._self, this._then);

  final ChatHistoryImportStateFfi_Imported _self;
  final $Res Function(ChatHistoryImportStateFfi_Imported) _then;

/// Create a copy of ChatHistoryImportStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? at = null,}) {
  return _then(ChatHistoryImportStateFfi_Imported(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as HistoryImportSourceFfi,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc
mixin _$ChatListAnchorOutcomeFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListAnchorOutcomeFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListAnchorOutcomeFfi()';
}


}

/// @nodoc
class $ChatListAnchorOutcomeFfiCopyWith<$Res>  {
$ChatListAnchorOutcomeFfiCopyWith(ChatListAnchorOutcomeFfi _, $Res Function(ChatListAnchorOutcomeFfi) __);
}


/// Adds pattern-matching-related methods to [ChatListAnchorOutcomeFfi].
extension ChatListAnchorOutcomeFfiPatterns on ChatListAnchorOutcomeFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChatListAnchorOutcomeFfi_Top value)?  top,TResult Function( ChatListAnchorOutcomeFfi_Retained value)?  retained,TResult Function( ChatListAnchorOutcomeFfi_Recovered value)?  recovered,TResult Function( ChatListAnchorOutcomeFfi_Reset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChatListAnchorOutcomeFfi_Top() when top != null:
return top(_that);case ChatListAnchorOutcomeFfi_Retained() when retained != null:
return retained(_that);case ChatListAnchorOutcomeFfi_Recovered() when recovered != null:
return recovered(_that);case ChatListAnchorOutcomeFfi_Reset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChatListAnchorOutcomeFfi_Top value)  top,required TResult Function( ChatListAnchorOutcomeFfi_Retained value)  retained,required TResult Function( ChatListAnchorOutcomeFfi_Recovered value)  recovered,required TResult Function( ChatListAnchorOutcomeFfi_Reset value)  reset,}){
final _that = this;
switch (_that) {
case ChatListAnchorOutcomeFfi_Top():
return top(_that);case ChatListAnchorOutcomeFfi_Retained():
return retained(_that);case ChatListAnchorOutcomeFfi_Recovered():
return recovered(_that);case ChatListAnchorOutcomeFfi_Reset():
return reset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChatListAnchorOutcomeFfi_Top value)?  top,TResult? Function( ChatListAnchorOutcomeFfi_Retained value)?  retained,TResult? Function( ChatListAnchorOutcomeFfi_Recovered value)?  recovered,TResult? Function( ChatListAnchorOutcomeFfi_Reset value)?  reset,}){
final _that = this;
switch (_that) {
case ChatListAnchorOutcomeFfi_Top() when top != null:
return top(_that);case ChatListAnchorOutcomeFfi_Retained() when retained != null:
return retained(_that);case ChatListAnchorOutcomeFfi_Recovered() when recovered != null:
return recovered(_that);case ChatListAnchorOutcomeFfi_Reset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  top,TResult Function( String groupIdHex,  int index)?  retained,TResult Function( String groupIdHex,  int index)?  recovered,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChatListAnchorOutcomeFfi_Top() when top != null:
return top();case ChatListAnchorOutcomeFfi_Retained() when retained != null:
return retained(_that.groupIdHex,_that.index);case ChatListAnchorOutcomeFfi_Recovered() when recovered != null:
return recovered(_that.groupIdHex,_that.index);case ChatListAnchorOutcomeFfi_Reset() when reset != null:
return reset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  top,required TResult Function( String groupIdHex,  int index)  retained,required TResult Function( String groupIdHex,  int index)  recovered,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case ChatListAnchorOutcomeFfi_Top():
return top();case ChatListAnchorOutcomeFfi_Retained():
return retained(_that.groupIdHex,_that.index);case ChatListAnchorOutcomeFfi_Recovered():
return recovered(_that.groupIdHex,_that.index);case ChatListAnchorOutcomeFfi_Reset():
return reset();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  top,TResult? Function( String groupIdHex,  int index)?  retained,TResult? Function( String groupIdHex,  int index)?  recovered,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case ChatListAnchorOutcomeFfi_Top() when top != null:
return top();case ChatListAnchorOutcomeFfi_Retained() when retained != null:
return retained(_that.groupIdHex,_that.index);case ChatListAnchorOutcomeFfi_Recovered() when recovered != null:
return recovered(_that.groupIdHex,_that.index);case ChatListAnchorOutcomeFfi_Reset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class ChatListAnchorOutcomeFfi_Top extends ChatListAnchorOutcomeFfi {
  const ChatListAnchorOutcomeFfi_Top(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListAnchorOutcomeFfi_Top);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListAnchorOutcomeFfi.top()';
}


}




/// @nodoc


class ChatListAnchorOutcomeFfi_Retained extends ChatListAnchorOutcomeFfi {
  const ChatListAnchorOutcomeFfi_Retained({required this.groupIdHex, required this.index}): super._();
  

 final  String groupIdHex;
 final  int index;

/// Create a copy of ChatListAnchorOutcomeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListAnchorOutcomeFfi_RetainedCopyWith<ChatListAnchorOutcomeFfi_Retained> get copyWith => _$ChatListAnchorOutcomeFfi_RetainedCopyWithImpl<ChatListAnchorOutcomeFfi_Retained>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListAnchorOutcomeFfi_Retained&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex,index);

@override
String toString() {
  return 'ChatListAnchorOutcomeFfi.retained(groupIdHex: $groupIdHex, index: $index)';
}


}

/// @nodoc
abstract mixin class $ChatListAnchorOutcomeFfi_RetainedCopyWith<$Res> implements $ChatListAnchorOutcomeFfiCopyWith<$Res> {
  factory $ChatListAnchorOutcomeFfi_RetainedCopyWith(ChatListAnchorOutcomeFfi_Retained value, $Res Function(ChatListAnchorOutcomeFfi_Retained) _then) = _$ChatListAnchorOutcomeFfi_RetainedCopyWithImpl;
@useResult
$Res call({
 String groupIdHex, int index
});




}
/// @nodoc
class _$ChatListAnchorOutcomeFfi_RetainedCopyWithImpl<$Res>
    implements $ChatListAnchorOutcomeFfi_RetainedCopyWith<$Res> {
  _$ChatListAnchorOutcomeFfi_RetainedCopyWithImpl(this._self, this._then);

  final ChatListAnchorOutcomeFfi_Retained _self;
  final $Res Function(ChatListAnchorOutcomeFfi_Retained) _then;

/// Create a copy of ChatListAnchorOutcomeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,Object? index = null,}) {
  return _then(ChatListAnchorOutcomeFfi_Retained(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ChatListAnchorOutcomeFfi_Recovered extends ChatListAnchorOutcomeFfi {
  const ChatListAnchorOutcomeFfi_Recovered({required this.groupIdHex, required this.index}): super._();
  

 final  String groupIdHex;
 final  int index;

/// Create a copy of ChatListAnchorOutcomeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListAnchorOutcomeFfi_RecoveredCopyWith<ChatListAnchorOutcomeFfi_Recovered> get copyWith => _$ChatListAnchorOutcomeFfi_RecoveredCopyWithImpl<ChatListAnchorOutcomeFfi_Recovered>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListAnchorOutcomeFfi_Recovered&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex,index);

@override
String toString() {
  return 'ChatListAnchorOutcomeFfi.recovered(groupIdHex: $groupIdHex, index: $index)';
}


}

/// @nodoc
abstract mixin class $ChatListAnchorOutcomeFfi_RecoveredCopyWith<$Res> implements $ChatListAnchorOutcomeFfiCopyWith<$Res> {
  factory $ChatListAnchorOutcomeFfi_RecoveredCopyWith(ChatListAnchorOutcomeFfi_Recovered value, $Res Function(ChatListAnchorOutcomeFfi_Recovered) _then) = _$ChatListAnchorOutcomeFfi_RecoveredCopyWithImpl;
@useResult
$Res call({
 String groupIdHex, int index
});




}
/// @nodoc
class _$ChatListAnchorOutcomeFfi_RecoveredCopyWithImpl<$Res>
    implements $ChatListAnchorOutcomeFfi_RecoveredCopyWith<$Res> {
  _$ChatListAnchorOutcomeFfi_RecoveredCopyWithImpl(this._self, this._then);

  final ChatListAnchorOutcomeFfi_Recovered _self;
  final $Res Function(ChatListAnchorOutcomeFfi_Recovered) _then;

/// Create a copy of ChatListAnchorOutcomeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,Object? index = null,}) {
  return _then(ChatListAnchorOutcomeFfi_Recovered(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ChatListAnchorOutcomeFfi_Reset extends ChatListAnchorOutcomeFfi {
  const ChatListAnchorOutcomeFfi_Reset(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListAnchorOutcomeFfi_Reset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListAnchorOutcomeFfi.reset()';
}


}




/// @nodoc
mixin _$ChatListFilterNodeFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListFilterNodeFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatListFilterNodeFfi()';
}


}

/// @nodoc
class $ChatListFilterNodeFfiCopyWith<$Res>  {
$ChatListFilterNodeFfiCopyWith(ChatListFilterNodeFfi _, $Res Function(ChatListFilterNodeFfi) __);
}


/// Adds pattern-matching-related methods to [ChatListFilterNodeFfi].
extension ChatListFilterNodeFfiPatterns on ChatListFilterNodeFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChatListFilterNodeFfi_All value)?  all,TResult Function( ChatListFilterNodeFfi_Any value)?  any,TResult Function( ChatListFilterNodeFfi_Not value)?  not,TResult Function( ChatListFilterNodeFfi_Condition value)?  condition,TResult Function( ChatListFilterNodeFfi_GroupIds value)?  groupIds,TResult Function( ChatListFilterNodeFfi_Text value)?  text,TResult Function( ChatListFilterNodeFfi_MessageText value)?  messageText,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChatListFilterNodeFfi_All() when all != null:
return all(_that);case ChatListFilterNodeFfi_Any() when any != null:
return any(_that);case ChatListFilterNodeFfi_Not() when not != null:
return not(_that);case ChatListFilterNodeFfi_Condition() when condition != null:
return condition(_that);case ChatListFilterNodeFfi_GroupIds() when groupIds != null:
return groupIds(_that);case ChatListFilterNodeFfi_Text() when text != null:
return text(_that);case ChatListFilterNodeFfi_MessageText() when messageText != null:
return messageText(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChatListFilterNodeFfi_All value)  all,required TResult Function( ChatListFilterNodeFfi_Any value)  any,required TResult Function( ChatListFilterNodeFfi_Not value)  not,required TResult Function( ChatListFilterNodeFfi_Condition value)  condition,required TResult Function( ChatListFilterNodeFfi_GroupIds value)  groupIds,required TResult Function( ChatListFilterNodeFfi_Text value)  text,required TResult Function( ChatListFilterNodeFfi_MessageText value)  messageText,}){
final _that = this;
switch (_that) {
case ChatListFilterNodeFfi_All():
return all(_that);case ChatListFilterNodeFfi_Any():
return any(_that);case ChatListFilterNodeFfi_Not():
return not(_that);case ChatListFilterNodeFfi_Condition():
return condition(_that);case ChatListFilterNodeFfi_GroupIds():
return groupIds(_that);case ChatListFilterNodeFfi_Text():
return text(_that);case ChatListFilterNodeFfi_MessageText():
return messageText(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChatListFilterNodeFfi_All value)?  all,TResult? Function( ChatListFilterNodeFfi_Any value)?  any,TResult? Function( ChatListFilterNodeFfi_Not value)?  not,TResult? Function( ChatListFilterNodeFfi_Condition value)?  condition,TResult? Function( ChatListFilterNodeFfi_GroupIds value)?  groupIds,TResult? Function( ChatListFilterNodeFfi_Text value)?  text,TResult? Function( ChatListFilterNodeFfi_MessageText value)?  messageText,}){
final _that = this;
switch (_that) {
case ChatListFilterNodeFfi_All() when all != null:
return all(_that);case ChatListFilterNodeFfi_Any() when any != null:
return any(_that);case ChatListFilterNodeFfi_Not() when not != null:
return not(_that);case ChatListFilterNodeFfi_Condition() when condition != null:
return condition(_that);case ChatListFilterNodeFfi_GroupIds() when groupIds != null:
return groupIds(_that);case ChatListFilterNodeFfi_Text() when text != null:
return text(_that);case ChatListFilterNodeFfi_MessageText() when messageText != null:
return messageText(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Uint32List children)?  all,TResult Function( Uint32List children)?  any,TResult Function( int child)?  not,TResult Function( ChatListConditionFfi condition)?  condition,TResult Function( List<String> groupIds)?  groupIds,TResult Function( String text)?  text,TResult Function( String text)?  messageText,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChatListFilterNodeFfi_All() when all != null:
return all(_that.children);case ChatListFilterNodeFfi_Any() when any != null:
return any(_that.children);case ChatListFilterNodeFfi_Not() when not != null:
return not(_that.child);case ChatListFilterNodeFfi_Condition() when condition != null:
return condition(_that.condition);case ChatListFilterNodeFfi_GroupIds() when groupIds != null:
return groupIds(_that.groupIds);case ChatListFilterNodeFfi_Text() when text != null:
return text(_that.text);case ChatListFilterNodeFfi_MessageText() when messageText != null:
return messageText(_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Uint32List children)  all,required TResult Function( Uint32List children)  any,required TResult Function( int child)  not,required TResult Function( ChatListConditionFfi condition)  condition,required TResult Function( List<String> groupIds)  groupIds,required TResult Function( String text)  text,required TResult Function( String text)  messageText,}) {final _that = this;
switch (_that) {
case ChatListFilterNodeFfi_All():
return all(_that.children);case ChatListFilterNodeFfi_Any():
return any(_that.children);case ChatListFilterNodeFfi_Not():
return not(_that.child);case ChatListFilterNodeFfi_Condition():
return condition(_that.condition);case ChatListFilterNodeFfi_GroupIds():
return groupIds(_that.groupIds);case ChatListFilterNodeFfi_Text():
return text(_that.text);case ChatListFilterNodeFfi_MessageText():
return messageText(_that.text);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Uint32List children)?  all,TResult? Function( Uint32List children)?  any,TResult? Function( int child)?  not,TResult? Function( ChatListConditionFfi condition)?  condition,TResult? Function( List<String> groupIds)?  groupIds,TResult? Function( String text)?  text,TResult? Function( String text)?  messageText,}) {final _that = this;
switch (_that) {
case ChatListFilterNodeFfi_All() when all != null:
return all(_that.children);case ChatListFilterNodeFfi_Any() when any != null:
return any(_that.children);case ChatListFilterNodeFfi_Not() when not != null:
return not(_that.child);case ChatListFilterNodeFfi_Condition() when condition != null:
return condition(_that.condition);case ChatListFilterNodeFfi_GroupIds() when groupIds != null:
return groupIds(_that.groupIds);case ChatListFilterNodeFfi_Text() when text != null:
return text(_that.text);case ChatListFilterNodeFfi_MessageText() when messageText != null:
return messageText(_that.text);case _:
  return null;

}
}

}

/// @nodoc


class ChatListFilterNodeFfi_All extends ChatListFilterNodeFfi {
  const ChatListFilterNodeFfi_All({required this.children}): super._();
  

 final  Uint32List children;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListFilterNodeFfi_AllCopyWith<ChatListFilterNodeFfi_All> get copyWith => _$ChatListFilterNodeFfi_AllCopyWithImpl<ChatListFilterNodeFfi_All>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListFilterNodeFfi_All&&const DeepCollectionEquality().equals(other.children, children));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(children));

@override
String toString() {
  return 'ChatListFilterNodeFfi.all(children: $children)';
}


}

/// @nodoc
abstract mixin class $ChatListFilterNodeFfi_AllCopyWith<$Res> implements $ChatListFilterNodeFfiCopyWith<$Res> {
  factory $ChatListFilterNodeFfi_AllCopyWith(ChatListFilterNodeFfi_All value, $Res Function(ChatListFilterNodeFfi_All) _then) = _$ChatListFilterNodeFfi_AllCopyWithImpl;
@useResult
$Res call({
 Uint32List children
});




}
/// @nodoc
class _$ChatListFilterNodeFfi_AllCopyWithImpl<$Res>
    implements $ChatListFilterNodeFfi_AllCopyWith<$Res> {
  _$ChatListFilterNodeFfi_AllCopyWithImpl(this._self, this._then);

  final ChatListFilterNodeFfi_All _self;
  final $Res Function(ChatListFilterNodeFfi_All) _then;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? children = null,}) {
  return _then(ChatListFilterNodeFfi_All(
children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as Uint32List,
  ));
}


}

/// @nodoc


class ChatListFilterNodeFfi_Any extends ChatListFilterNodeFfi {
  const ChatListFilterNodeFfi_Any({required this.children}): super._();
  

 final  Uint32List children;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListFilterNodeFfi_AnyCopyWith<ChatListFilterNodeFfi_Any> get copyWith => _$ChatListFilterNodeFfi_AnyCopyWithImpl<ChatListFilterNodeFfi_Any>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListFilterNodeFfi_Any&&const DeepCollectionEquality().equals(other.children, children));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(children));

@override
String toString() {
  return 'ChatListFilterNodeFfi.any(children: $children)';
}


}

/// @nodoc
abstract mixin class $ChatListFilterNodeFfi_AnyCopyWith<$Res> implements $ChatListFilterNodeFfiCopyWith<$Res> {
  factory $ChatListFilterNodeFfi_AnyCopyWith(ChatListFilterNodeFfi_Any value, $Res Function(ChatListFilterNodeFfi_Any) _then) = _$ChatListFilterNodeFfi_AnyCopyWithImpl;
@useResult
$Res call({
 Uint32List children
});




}
/// @nodoc
class _$ChatListFilterNodeFfi_AnyCopyWithImpl<$Res>
    implements $ChatListFilterNodeFfi_AnyCopyWith<$Res> {
  _$ChatListFilterNodeFfi_AnyCopyWithImpl(this._self, this._then);

  final ChatListFilterNodeFfi_Any _self;
  final $Res Function(ChatListFilterNodeFfi_Any) _then;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? children = null,}) {
  return _then(ChatListFilterNodeFfi_Any(
children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as Uint32List,
  ));
}


}

/// @nodoc


class ChatListFilterNodeFfi_Not extends ChatListFilterNodeFfi {
  const ChatListFilterNodeFfi_Not({required this.child}): super._();
  

 final  int child;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListFilterNodeFfi_NotCopyWith<ChatListFilterNodeFfi_Not> get copyWith => _$ChatListFilterNodeFfi_NotCopyWithImpl<ChatListFilterNodeFfi_Not>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListFilterNodeFfi_Not&&(identical(other.child, child) || other.child == child));
}


@override
int get hashCode => Object.hash(runtimeType,child);

@override
String toString() {
  return 'ChatListFilterNodeFfi.not(child: $child)';
}


}

/// @nodoc
abstract mixin class $ChatListFilterNodeFfi_NotCopyWith<$Res> implements $ChatListFilterNodeFfiCopyWith<$Res> {
  factory $ChatListFilterNodeFfi_NotCopyWith(ChatListFilterNodeFfi_Not value, $Res Function(ChatListFilterNodeFfi_Not) _then) = _$ChatListFilterNodeFfi_NotCopyWithImpl;
@useResult
$Res call({
 int child
});




}
/// @nodoc
class _$ChatListFilterNodeFfi_NotCopyWithImpl<$Res>
    implements $ChatListFilterNodeFfi_NotCopyWith<$Res> {
  _$ChatListFilterNodeFfi_NotCopyWithImpl(this._self, this._then);

  final ChatListFilterNodeFfi_Not _self;
  final $Res Function(ChatListFilterNodeFfi_Not) _then;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? child = null,}) {
  return _then(ChatListFilterNodeFfi_Not(
child: null == child ? _self.child : child // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ChatListFilterNodeFfi_Condition extends ChatListFilterNodeFfi {
  const ChatListFilterNodeFfi_Condition({required this.condition}): super._();
  

 final  ChatListConditionFfi condition;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListFilterNodeFfi_ConditionCopyWith<ChatListFilterNodeFfi_Condition> get copyWith => _$ChatListFilterNodeFfi_ConditionCopyWithImpl<ChatListFilterNodeFfi_Condition>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListFilterNodeFfi_Condition&&(identical(other.condition, condition) || other.condition == condition));
}


@override
int get hashCode => Object.hash(runtimeType,condition);

@override
String toString() {
  return 'ChatListFilterNodeFfi.condition(condition: $condition)';
}


}

/// @nodoc
abstract mixin class $ChatListFilterNodeFfi_ConditionCopyWith<$Res> implements $ChatListFilterNodeFfiCopyWith<$Res> {
  factory $ChatListFilterNodeFfi_ConditionCopyWith(ChatListFilterNodeFfi_Condition value, $Res Function(ChatListFilterNodeFfi_Condition) _then) = _$ChatListFilterNodeFfi_ConditionCopyWithImpl;
@useResult
$Res call({
 ChatListConditionFfi condition
});




}
/// @nodoc
class _$ChatListFilterNodeFfi_ConditionCopyWithImpl<$Res>
    implements $ChatListFilterNodeFfi_ConditionCopyWith<$Res> {
  _$ChatListFilterNodeFfi_ConditionCopyWithImpl(this._self, this._then);

  final ChatListFilterNodeFfi_Condition _self;
  final $Res Function(ChatListFilterNodeFfi_Condition) _then;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? condition = null,}) {
  return _then(ChatListFilterNodeFfi_Condition(
condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as ChatListConditionFfi,
  ));
}


}

/// @nodoc


class ChatListFilterNodeFfi_GroupIds extends ChatListFilterNodeFfi {
  const ChatListFilterNodeFfi_GroupIds({required final  List<String> groupIds}): _groupIds = groupIds,super._();
  

 final  List<String> _groupIds;
 List<String> get groupIds {
  if (_groupIds is EqualUnmodifiableListView) return _groupIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groupIds);
}


/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListFilterNodeFfi_GroupIdsCopyWith<ChatListFilterNodeFfi_GroupIds> get copyWith => _$ChatListFilterNodeFfi_GroupIdsCopyWithImpl<ChatListFilterNodeFfi_GroupIds>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListFilterNodeFfi_GroupIds&&const DeepCollectionEquality().equals(other._groupIds, _groupIds));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_groupIds));

@override
String toString() {
  return 'ChatListFilterNodeFfi.groupIds(groupIds: $groupIds)';
}


}

/// @nodoc
abstract mixin class $ChatListFilterNodeFfi_GroupIdsCopyWith<$Res> implements $ChatListFilterNodeFfiCopyWith<$Res> {
  factory $ChatListFilterNodeFfi_GroupIdsCopyWith(ChatListFilterNodeFfi_GroupIds value, $Res Function(ChatListFilterNodeFfi_GroupIds) _then) = _$ChatListFilterNodeFfi_GroupIdsCopyWithImpl;
@useResult
$Res call({
 List<String> groupIds
});




}
/// @nodoc
class _$ChatListFilterNodeFfi_GroupIdsCopyWithImpl<$Res>
    implements $ChatListFilterNodeFfi_GroupIdsCopyWith<$Res> {
  _$ChatListFilterNodeFfi_GroupIdsCopyWithImpl(this._self, this._then);

  final ChatListFilterNodeFfi_GroupIds _self;
  final $Res Function(ChatListFilterNodeFfi_GroupIds) _then;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIds = null,}) {
  return _then(ChatListFilterNodeFfi_GroupIds(
groupIds: null == groupIds ? _self._groupIds : groupIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class ChatListFilterNodeFfi_Text extends ChatListFilterNodeFfi {
  const ChatListFilterNodeFfi_Text({required this.text}): super._();
  

 final  String text;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListFilterNodeFfi_TextCopyWith<ChatListFilterNodeFfi_Text> get copyWith => _$ChatListFilterNodeFfi_TextCopyWithImpl<ChatListFilterNodeFfi_Text>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListFilterNodeFfi_Text&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'ChatListFilterNodeFfi.text(text: $text)';
}


}

/// @nodoc
abstract mixin class $ChatListFilterNodeFfi_TextCopyWith<$Res> implements $ChatListFilterNodeFfiCopyWith<$Res> {
  factory $ChatListFilterNodeFfi_TextCopyWith(ChatListFilterNodeFfi_Text value, $Res Function(ChatListFilterNodeFfi_Text) _then) = _$ChatListFilterNodeFfi_TextCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$ChatListFilterNodeFfi_TextCopyWithImpl<$Res>
    implements $ChatListFilterNodeFfi_TextCopyWith<$Res> {
  _$ChatListFilterNodeFfi_TextCopyWithImpl(this._self, this._then);

  final ChatListFilterNodeFfi_Text _self;
  final $Res Function(ChatListFilterNodeFfi_Text) _then;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(ChatListFilterNodeFfi_Text(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ChatListFilterNodeFfi_MessageText extends ChatListFilterNodeFfi {
  const ChatListFilterNodeFfi_MessageText({required this.text}): super._();
  

 final  String text;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListFilterNodeFfi_MessageTextCopyWith<ChatListFilterNodeFfi_MessageText> get copyWith => _$ChatListFilterNodeFfi_MessageTextCopyWithImpl<ChatListFilterNodeFfi_MessageText>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListFilterNodeFfi_MessageText&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'ChatListFilterNodeFfi.messageText(text: $text)';
}


}

/// @nodoc
abstract mixin class $ChatListFilterNodeFfi_MessageTextCopyWith<$Res> implements $ChatListFilterNodeFfiCopyWith<$Res> {
  factory $ChatListFilterNodeFfi_MessageTextCopyWith(ChatListFilterNodeFfi_MessageText value, $Res Function(ChatListFilterNodeFfi_MessageText) _then) = _$ChatListFilterNodeFfi_MessageTextCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$ChatListFilterNodeFfi_MessageTextCopyWithImpl<$Res>
    implements $ChatListFilterNodeFfi_MessageTextCopyWith<$Res> {
  _$ChatListFilterNodeFfi_MessageTextCopyWithImpl(this._self, this._then);

  final ChatListFilterNodeFfi_MessageText _self;
  final $Res Function(ChatListFilterNodeFfi_MessageText) _then;

/// Create a copy of ChatListFilterNodeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(ChatListFilterNodeFfi_MessageText(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ChatListSubscriptionUpdateFfi {

 ChatListUpdateTriggerFfi get trigger;
/// Create a copy of ChatListSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListSubscriptionUpdateFfiCopyWith<ChatListSubscriptionUpdateFfi> get copyWith => _$ChatListSubscriptionUpdateFfiCopyWithImpl<ChatListSubscriptionUpdateFfi>(this as ChatListSubscriptionUpdateFfi, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListSubscriptionUpdateFfi&&(identical(other.trigger, trigger) || other.trigger == trigger));
}


@override
int get hashCode => Object.hash(runtimeType,trigger);

@override
String toString() {
  return 'ChatListSubscriptionUpdateFfi(trigger: $trigger)';
}


}

/// @nodoc
abstract mixin class $ChatListSubscriptionUpdateFfiCopyWith<$Res>  {
  factory $ChatListSubscriptionUpdateFfiCopyWith(ChatListSubscriptionUpdateFfi value, $Res Function(ChatListSubscriptionUpdateFfi) _then) = _$ChatListSubscriptionUpdateFfiCopyWithImpl;
@useResult
$Res call({
 ChatListUpdateTriggerFfi trigger
});




}
/// @nodoc
class _$ChatListSubscriptionUpdateFfiCopyWithImpl<$Res>
    implements $ChatListSubscriptionUpdateFfiCopyWith<$Res> {
  _$ChatListSubscriptionUpdateFfiCopyWithImpl(this._self, this._then);

  final ChatListSubscriptionUpdateFfi _self;
  final $Res Function(ChatListSubscriptionUpdateFfi) _then;

/// Create a copy of ChatListSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trigger = null,}) {
  return _then(_self.copyWith(
trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as ChatListUpdateTriggerFfi,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatListSubscriptionUpdateFfi].
extension ChatListSubscriptionUpdateFfiPatterns on ChatListSubscriptionUpdateFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChatListSubscriptionUpdateFfi_Row value)?  row,TResult Function( ChatListSubscriptionUpdateFfi_RemoveRow value)?  removeRow,TResult Function( ChatListSubscriptionUpdateFfi_Snapshot value)?  snapshot,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChatListSubscriptionUpdateFfi_Row() when row != null:
return row(_that);case ChatListSubscriptionUpdateFfi_RemoveRow() when removeRow != null:
return removeRow(_that);case ChatListSubscriptionUpdateFfi_Snapshot() when snapshot != null:
return snapshot(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChatListSubscriptionUpdateFfi_Row value)  row,required TResult Function( ChatListSubscriptionUpdateFfi_RemoveRow value)  removeRow,required TResult Function( ChatListSubscriptionUpdateFfi_Snapshot value)  snapshot,}){
final _that = this;
switch (_that) {
case ChatListSubscriptionUpdateFfi_Row():
return row(_that);case ChatListSubscriptionUpdateFfi_RemoveRow():
return removeRow(_that);case ChatListSubscriptionUpdateFfi_Snapshot():
return snapshot(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChatListSubscriptionUpdateFfi_Row value)?  row,TResult? Function( ChatListSubscriptionUpdateFfi_RemoveRow value)?  removeRow,TResult? Function( ChatListSubscriptionUpdateFfi_Snapshot value)?  snapshot,}){
final _that = this;
switch (_that) {
case ChatListSubscriptionUpdateFfi_Row() when row != null:
return row(_that);case ChatListSubscriptionUpdateFfi_RemoveRow() when removeRow != null:
return removeRow(_that);case ChatListSubscriptionUpdateFfi_Snapshot() when snapshot != null:
return snapshot(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ChatListUpdateTriggerFfi trigger,  ChatListRowFfi row)?  row,TResult Function( ChatListUpdateTriggerFfi trigger,  String groupIdHex)?  removeRow,TResult Function( ChatListUpdateTriggerFfi trigger,  List<ChatListRowFfi> rows)?  snapshot,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChatListSubscriptionUpdateFfi_Row() when row != null:
return row(_that.trigger,_that.row);case ChatListSubscriptionUpdateFfi_RemoveRow() when removeRow != null:
return removeRow(_that.trigger,_that.groupIdHex);case ChatListSubscriptionUpdateFfi_Snapshot() when snapshot != null:
return snapshot(_that.trigger,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ChatListUpdateTriggerFfi trigger,  ChatListRowFfi row)  row,required TResult Function( ChatListUpdateTriggerFfi trigger,  String groupIdHex)  removeRow,required TResult Function( ChatListUpdateTriggerFfi trigger,  List<ChatListRowFfi> rows)  snapshot,}) {final _that = this;
switch (_that) {
case ChatListSubscriptionUpdateFfi_Row():
return row(_that.trigger,_that.row);case ChatListSubscriptionUpdateFfi_RemoveRow():
return removeRow(_that.trigger,_that.groupIdHex);case ChatListSubscriptionUpdateFfi_Snapshot():
return snapshot(_that.trigger,_that.rows);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ChatListUpdateTriggerFfi trigger,  ChatListRowFfi row)?  row,TResult? Function( ChatListUpdateTriggerFfi trigger,  String groupIdHex)?  removeRow,TResult? Function( ChatListUpdateTriggerFfi trigger,  List<ChatListRowFfi> rows)?  snapshot,}) {final _that = this;
switch (_that) {
case ChatListSubscriptionUpdateFfi_Row() when row != null:
return row(_that.trigger,_that.row);case ChatListSubscriptionUpdateFfi_RemoveRow() when removeRow != null:
return removeRow(_that.trigger,_that.groupIdHex);case ChatListSubscriptionUpdateFfi_Snapshot() when snapshot != null:
return snapshot(_that.trigger,_that.rows);case _:
  return null;

}
}

}

/// @nodoc


class ChatListSubscriptionUpdateFfi_Row extends ChatListSubscriptionUpdateFfi {
  const ChatListSubscriptionUpdateFfi_Row({required this.trigger, required this.row}): super._();
  

@override final  ChatListUpdateTriggerFfi trigger;
 final  ChatListRowFfi row;

/// Create a copy of ChatListSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListSubscriptionUpdateFfi_RowCopyWith<ChatListSubscriptionUpdateFfi_Row> get copyWith => _$ChatListSubscriptionUpdateFfi_RowCopyWithImpl<ChatListSubscriptionUpdateFfi_Row>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListSubscriptionUpdateFfi_Row&&(identical(other.trigger, trigger) || other.trigger == trigger)&&(identical(other.row, row) || other.row == row));
}


@override
int get hashCode => Object.hash(runtimeType,trigger,row);

@override
String toString() {
  return 'ChatListSubscriptionUpdateFfi.row(trigger: $trigger, row: $row)';
}


}

/// @nodoc
abstract mixin class $ChatListSubscriptionUpdateFfi_RowCopyWith<$Res> implements $ChatListSubscriptionUpdateFfiCopyWith<$Res> {
  factory $ChatListSubscriptionUpdateFfi_RowCopyWith(ChatListSubscriptionUpdateFfi_Row value, $Res Function(ChatListSubscriptionUpdateFfi_Row) _then) = _$ChatListSubscriptionUpdateFfi_RowCopyWithImpl;
@override @useResult
$Res call({
 ChatListUpdateTriggerFfi trigger, ChatListRowFfi row
});




}
/// @nodoc
class _$ChatListSubscriptionUpdateFfi_RowCopyWithImpl<$Res>
    implements $ChatListSubscriptionUpdateFfi_RowCopyWith<$Res> {
  _$ChatListSubscriptionUpdateFfi_RowCopyWithImpl(this._self, this._then);

  final ChatListSubscriptionUpdateFfi_Row _self;
  final $Res Function(ChatListSubscriptionUpdateFfi_Row) _then;

/// Create a copy of ChatListSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trigger = null,Object? row = null,}) {
  return _then(ChatListSubscriptionUpdateFfi_Row(
trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as ChatListUpdateTriggerFfi,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as ChatListRowFfi,
  ));
}


}

/// @nodoc


class ChatListSubscriptionUpdateFfi_RemoveRow extends ChatListSubscriptionUpdateFfi {
  const ChatListSubscriptionUpdateFfi_RemoveRow({required this.trigger, required this.groupIdHex}): super._();
  

@override final  ChatListUpdateTriggerFfi trigger;
 final  String groupIdHex;

/// Create a copy of ChatListSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListSubscriptionUpdateFfi_RemoveRowCopyWith<ChatListSubscriptionUpdateFfi_RemoveRow> get copyWith => _$ChatListSubscriptionUpdateFfi_RemoveRowCopyWithImpl<ChatListSubscriptionUpdateFfi_RemoveRow>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListSubscriptionUpdateFfi_RemoveRow&&(identical(other.trigger, trigger) || other.trigger == trigger)&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,trigger,groupIdHex);

@override
String toString() {
  return 'ChatListSubscriptionUpdateFfi.removeRow(trigger: $trigger, groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $ChatListSubscriptionUpdateFfi_RemoveRowCopyWith<$Res> implements $ChatListSubscriptionUpdateFfiCopyWith<$Res> {
  factory $ChatListSubscriptionUpdateFfi_RemoveRowCopyWith(ChatListSubscriptionUpdateFfi_RemoveRow value, $Res Function(ChatListSubscriptionUpdateFfi_RemoveRow) _then) = _$ChatListSubscriptionUpdateFfi_RemoveRowCopyWithImpl;
@override @useResult
$Res call({
 ChatListUpdateTriggerFfi trigger, String groupIdHex
});




}
/// @nodoc
class _$ChatListSubscriptionUpdateFfi_RemoveRowCopyWithImpl<$Res>
    implements $ChatListSubscriptionUpdateFfi_RemoveRowCopyWith<$Res> {
  _$ChatListSubscriptionUpdateFfi_RemoveRowCopyWithImpl(this._self, this._then);

  final ChatListSubscriptionUpdateFfi_RemoveRow _self;
  final $Res Function(ChatListSubscriptionUpdateFfi_RemoveRow) _then;

/// Create a copy of ChatListSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trigger = null,Object? groupIdHex = null,}) {
  return _then(ChatListSubscriptionUpdateFfi_RemoveRow(
trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as ChatListUpdateTriggerFfi,groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ChatListSubscriptionUpdateFfi_Snapshot extends ChatListSubscriptionUpdateFfi {
  const ChatListSubscriptionUpdateFfi_Snapshot({required this.trigger, required final  List<ChatListRowFfi> rows}): _rows = rows,super._();
  

@override final  ChatListUpdateTriggerFfi trigger;
 final  List<ChatListRowFfi> _rows;
 List<ChatListRowFfi> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of ChatListSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListSubscriptionUpdateFfi_SnapshotCopyWith<ChatListSubscriptionUpdateFfi_Snapshot> get copyWith => _$ChatListSubscriptionUpdateFfi_SnapshotCopyWithImpl<ChatListSubscriptionUpdateFfi_Snapshot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListSubscriptionUpdateFfi_Snapshot&&(identical(other.trigger, trigger) || other.trigger == trigger)&&const DeepCollectionEquality().equals(other._rows, _rows));
}


@override
int get hashCode => Object.hash(runtimeType,trigger,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'ChatListSubscriptionUpdateFfi.snapshot(trigger: $trigger, rows: $rows)';
}


}

/// @nodoc
abstract mixin class $ChatListSubscriptionUpdateFfi_SnapshotCopyWith<$Res> implements $ChatListSubscriptionUpdateFfiCopyWith<$Res> {
  factory $ChatListSubscriptionUpdateFfi_SnapshotCopyWith(ChatListSubscriptionUpdateFfi_Snapshot value, $Res Function(ChatListSubscriptionUpdateFfi_Snapshot) _then) = _$ChatListSubscriptionUpdateFfi_SnapshotCopyWithImpl;
@override @useResult
$Res call({
 ChatListUpdateTriggerFfi trigger, List<ChatListRowFfi> rows
});




}
/// @nodoc
class _$ChatListSubscriptionUpdateFfi_SnapshotCopyWithImpl<$Res>
    implements $ChatListSubscriptionUpdateFfi_SnapshotCopyWith<$Res> {
  _$ChatListSubscriptionUpdateFfi_SnapshotCopyWithImpl(this._self, this._then);

  final ChatListSubscriptionUpdateFfi_Snapshot _self;
  final $Res Function(ChatListSubscriptionUpdateFfi_Snapshot) _then;

/// Create a copy of ChatListSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trigger = null,Object? rows = null,}) {
  return _then(ChatListSubscriptionUpdateFfi_Snapshot(
trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as ChatListUpdateTriggerFfi,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<ChatListRowFfi>,
  ));
}


}

/// @nodoc
mixin _$DeviceLinkPromptStateFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceLinkPromptStateFfi()';
}


}

/// @nodoc
class $DeviceLinkPromptStateFfiCopyWith<$Res>  {
$DeviceLinkPromptStateFfiCopyWith(DeviceLinkPromptStateFfi _, $Res Function(DeviceLinkPromptStateFfi) __);
}


/// Adds pattern-matching-related methods to [DeviceLinkPromptStateFfi].
extension DeviceLinkPromptStateFfiPatterns on DeviceLinkPromptStateFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeviceLinkPromptStateFfi_Preparing value)?  preparing,TResult Function( DeviceLinkPromptStateFfi_Comparing value)?  comparing,TResult Function( DeviceLinkPromptStateFfi_CompetingRequests value)?  competingRequests,TResult Function( DeviceLinkPromptStateFfi_RateLimited value)?  rateLimited,TResult Function( DeviceLinkPromptStateFfi_CannotLink value)?  cannotLink,TResult Function( DeviceLinkPromptStateFfi_TooManyDevices value)?  tooManyDevices,TResult Function( DeviceLinkPromptStateFfi_Linking value)?  linking,TResult Function( DeviceLinkPromptStateFfi_Linked value)?  linked,TResult Function( DeviceLinkPromptStateFfi_AddedElsewhere value)?  addedElsewhere,TResult Function( DeviceLinkPromptStateFfi_Ended value)?  ended,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeviceLinkPromptStateFfi_Preparing() when preparing != null:
return preparing(_that);case DeviceLinkPromptStateFfi_Comparing() when comparing != null:
return comparing(_that);case DeviceLinkPromptStateFfi_CompetingRequests() when competingRequests != null:
return competingRequests(_that);case DeviceLinkPromptStateFfi_RateLimited() when rateLimited != null:
return rateLimited(_that);case DeviceLinkPromptStateFfi_CannotLink() when cannotLink != null:
return cannotLink(_that);case DeviceLinkPromptStateFfi_TooManyDevices() when tooManyDevices != null:
return tooManyDevices(_that);case DeviceLinkPromptStateFfi_Linking() when linking != null:
return linking(_that);case DeviceLinkPromptStateFfi_Linked() when linked != null:
return linked(_that);case DeviceLinkPromptStateFfi_AddedElsewhere() when addedElsewhere != null:
return addedElsewhere(_that);case DeviceLinkPromptStateFfi_Ended() when ended != null:
return ended(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeviceLinkPromptStateFfi_Preparing value)  preparing,required TResult Function( DeviceLinkPromptStateFfi_Comparing value)  comparing,required TResult Function( DeviceLinkPromptStateFfi_CompetingRequests value)  competingRequests,required TResult Function( DeviceLinkPromptStateFfi_RateLimited value)  rateLimited,required TResult Function( DeviceLinkPromptStateFfi_CannotLink value)  cannotLink,required TResult Function( DeviceLinkPromptStateFfi_TooManyDevices value)  tooManyDevices,required TResult Function( DeviceLinkPromptStateFfi_Linking value)  linking,required TResult Function( DeviceLinkPromptStateFfi_Linked value)  linked,required TResult Function( DeviceLinkPromptStateFfi_AddedElsewhere value)  addedElsewhere,required TResult Function( DeviceLinkPromptStateFfi_Ended value)  ended,}){
final _that = this;
switch (_that) {
case DeviceLinkPromptStateFfi_Preparing():
return preparing(_that);case DeviceLinkPromptStateFfi_Comparing():
return comparing(_that);case DeviceLinkPromptStateFfi_CompetingRequests():
return competingRequests(_that);case DeviceLinkPromptStateFfi_RateLimited():
return rateLimited(_that);case DeviceLinkPromptStateFfi_CannotLink():
return cannotLink(_that);case DeviceLinkPromptStateFfi_TooManyDevices():
return tooManyDevices(_that);case DeviceLinkPromptStateFfi_Linking():
return linking(_that);case DeviceLinkPromptStateFfi_Linked():
return linked(_that);case DeviceLinkPromptStateFfi_AddedElsewhere():
return addedElsewhere(_that);case DeviceLinkPromptStateFfi_Ended():
return ended(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeviceLinkPromptStateFfi_Preparing value)?  preparing,TResult? Function( DeviceLinkPromptStateFfi_Comparing value)?  comparing,TResult? Function( DeviceLinkPromptStateFfi_CompetingRequests value)?  competingRequests,TResult? Function( DeviceLinkPromptStateFfi_RateLimited value)?  rateLimited,TResult? Function( DeviceLinkPromptStateFfi_CannotLink value)?  cannotLink,TResult? Function( DeviceLinkPromptStateFfi_TooManyDevices value)?  tooManyDevices,TResult? Function( DeviceLinkPromptStateFfi_Linking value)?  linking,TResult? Function( DeviceLinkPromptStateFfi_Linked value)?  linked,TResult? Function( DeviceLinkPromptStateFfi_AddedElsewhere value)?  addedElsewhere,TResult? Function( DeviceLinkPromptStateFfi_Ended value)?  ended,}){
final _that = this;
switch (_that) {
case DeviceLinkPromptStateFfi_Preparing() when preparing != null:
return preparing(_that);case DeviceLinkPromptStateFfi_Comparing() when comparing != null:
return comparing(_that);case DeviceLinkPromptStateFfi_CompetingRequests() when competingRequests != null:
return competingRequests(_that);case DeviceLinkPromptStateFfi_RateLimited() when rateLimited != null:
return rateLimited(_that);case DeviceLinkPromptStateFfi_CannotLink() when cannotLink != null:
return cannotLink(_that);case DeviceLinkPromptStateFfi_TooManyDevices() when tooManyDevices != null:
return tooManyDevices(_that);case DeviceLinkPromptStateFfi_Linking() when linking != null:
return linking(_that);case DeviceLinkPromptStateFfi_Linked() when linked != null:
return linked(_that);case DeviceLinkPromptStateFfi_AddedElsewhere() when addedElsewhere != null:
return addedElsewhere(_that);case DeviceLinkPromptStateFfi_Ended() when ended != null:
return ended(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  preparing,TResult Function( List<DeviceLinkEmojiFfi> code)?  comparing,TResult Function()?  competingRequests,TResult Function( BigInt retryAt)?  rateLimited,TResult Function( List<String> missing)?  cannotLink,TResult Function()?  tooManyDevices,TResult Function()?  linking,TResult Function()?  linked,TResult Function( String deviceLabel,  String addedByLabel)?  addedElsewhere,TResult Function( DeviceLinkEndReasonFfi reason)?  ended,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeviceLinkPromptStateFfi_Preparing() when preparing != null:
return preparing();case DeviceLinkPromptStateFfi_Comparing() when comparing != null:
return comparing(_that.code);case DeviceLinkPromptStateFfi_CompetingRequests() when competingRequests != null:
return competingRequests();case DeviceLinkPromptStateFfi_RateLimited() when rateLimited != null:
return rateLimited(_that.retryAt);case DeviceLinkPromptStateFfi_CannotLink() when cannotLink != null:
return cannotLink(_that.missing);case DeviceLinkPromptStateFfi_TooManyDevices() when tooManyDevices != null:
return tooManyDevices();case DeviceLinkPromptStateFfi_Linking() when linking != null:
return linking();case DeviceLinkPromptStateFfi_Linked() when linked != null:
return linked();case DeviceLinkPromptStateFfi_AddedElsewhere() when addedElsewhere != null:
return addedElsewhere(_that.deviceLabel,_that.addedByLabel);case DeviceLinkPromptStateFfi_Ended() when ended != null:
return ended(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  preparing,required TResult Function( List<DeviceLinkEmojiFfi> code)  comparing,required TResult Function()  competingRequests,required TResult Function( BigInt retryAt)  rateLimited,required TResult Function( List<String> missing)  cannotLink,required TResult Function()  tooManyDevices,required TResult Function()  linking,required TResult Function()  linked,required TResult Function( String deviceLabel,  String addedByLabel)  addedElsewhere,required TResult Function( DeviceLinkEndReasonFfi reason)  ended,}) {final _that = this;
switch (_that) {
case DeviceLinkPromptStateFfi_Preparing():
return preparing();case DeviceLinkPromptStateFfi_Comparing():
return comparing(_that.code);case DeviceLinkPromptStateFfi_CompetingRequests():
return competingRequests();case DeviceLinkPromptStateFfi_RateLimited():
return rateLimited(_that.retryAt);case DeviceLinkPromptStateFfi_CannotLink():
return cannotLink(_that.missing);case DeviceLinkPromptStateFfi_TooManyDevices():
return tooManyDevices();case DeviceLinkPromptStateFfi_Linking():
return linking();case DeviceLinkPromptStateFfi_Linked():
return linked();case DeviceLinkPromptStateFfi_AddedElsewhere():
return addedElsewhere(_that.deviceLabel,_that.addedByLabel);case DeviceLinkPromptStateFfi_Ended():
return ended(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  preparing,TResult? Function( List<DeviceLinkEmojiFfi> code)?  comparing,TResult? Function()?  competingRequests,TResult? Function( BigInt retryAt)?  rateLimited,TResult? Function( List<String> missing)?  cannotLink,TResult? Function()?  tooManyDevices,TResult? Function()?  linking,TResult? Function()?  linked,TResult? Function( String deviceLabel,  String addedByLabel)?  addedElsewhere,TResult? Function( DeviceLinkEndReasonFfi reason)?  ended,}) {final _that = this;
switch (_that) {
case DeviceLinkPromptStateFfi_Preparing() when preparing != null:
return preparing();case DeviceLinkPromptStateFfi_Comparing() when comparing != null:
return comparing(_that.code);case DeviceLinkPromptStateFfi_CompetingRequests() when competingRequests != null:
return competingRequests();case DeviceLinkPromptStateFfi_RateLimited() when rateLimited != null:
return rateLimited(_that.retryAt);case DeviceLinkPromptStateFfi_CannotLink() when cannotLink != null:
return cannotLink(_that.missing);case DeviceLinkPromptStateFfi_TooManyDevices() when tooManyDevices != null:
return tooManyDevices();case DeviceLinkPromptStateFfi_Linking() when linking != null:
return linking();case DeviceLinkPromptStateFfi_Linked() when linked != null:
return linked();case DeviceLinkPromptStateFfi_AddedElsewhere() when addedElsewhere != null:
return addedElsewhere(_that.deviceLabel,_that.addedByLabel);case DeviceLinkPromptStateFfi_Ended() when ended != null:
return ended(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class DeviceLinkPromptStateFfi_Preparing extends DeviceLinkPromptStateFfi {
  const DeviceLinkPromptStateFfi_Preparing(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi_Preparing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceLinkPromptStateFfi.preparing()';
}


}




/// @nodoc


class DeviceLinkPromptStateFfi_Comparing extends DeviceLinkPromptStateFfi {
  const DeviceLinkPromptStateFfi_Comparing({required final  List<DeviceLinkEmojiFfi> code}): _code = code,super._();
  

 final  List<DeviceLinkEmojiFfi> _code;
 List<DeviceLinkEmojiFfi> get code {
  if (_code is EqualUnmodifiableListView) return _code;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_code);
}


/// Create a copy of DeviceLinkPromptStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceLinkPromptStateFfi_ComparingCopyWith<DeviceLinkPromptStateFfi_Comparing> get copyWith => _$DeviceLinkPromptStateFfi_ComparingCopyWithImpl<DeviceLinkPromptStateFfi_Comparing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi_Comparing&&const DeepCollectionEquality().equals(other._code, _code));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_code));

@override
String toString() {
  return 'DeviceLinkPromptStateFfi.comparing(code: $code)';
}


}

/// @nodoc
abstract mixin class $DeviceLinkPromptStateFfi_ComparingCopyWith<$Res> implements $DeviceLinkPromptStateFfiCopyWith<$Res> {
  factory $DeviceLinkPromptStateFfi_ComparingCopyWith(DeviceLinkPromptStateFfi_Comparing value, $Res Function(DeviceLinkPromptStateFfi_Comparing) _then) = _$DeviceLinkPromptStateFfi_ComparingCopyWithImpl;
@useResult
$Res call({
 List<DeviceLinkEmojiFfi> code
});




}
/// @nodoc
class _$DeviceLinkPromptStateFfi_ComparingCopyWithImpl<$Res>
    implements $DeviceLinkPromptStateFfi_ComparingCopyWith<$Res> {
  _$DeviceLinkPromptStateFfi_ComparingCopyWithImpl(this._self, this._then);

  final DeviceLinkPromptStateFfi_Comparing _self;
  final $Res Function(DeviceLinkPromptStateFfi_Comparing) _then;

/// Create a copy of DeviceLinkPromptStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(DeviceLinkPromptStateFfi_Comparing(
code: null == code ? _self._code : code // ignore: cast_nullable_to_non_nullable
as List<DeviceLinkEmojiFfi>,
  ));
}


}

/// @nodoc


class DeviceLinkPromptStateFfi_CompetingRequests extends DeviceLinkPromptStateFfi {
  const DeviceLinkPromptStateFfi_CompetingRequests(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi_CompetingRequests);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceLinkPromptStateFfi.competingRequests()';
}


}




/// @nodoc


class DeviceLinkPromptStateFfi_RateLimited extends DeviceLinkPromptStateFfi {
  const DeviceLinkPromptStateFfi_RateLimited({required this.retryAt}): super._();
  

 final  BigInt retryAt;

/// Create a copy of DeviceLinkPromptStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceLinkPromptStateFfi_RateLimitedCopyWith<DeviceLinkPromptStateFfi_RateLimited> get copyWith => _$DeviceLinkPromptStateFfi_RateLimitedCopyWithImpl<DeviceLinkPromptStateFfi_RateLimited>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi_RateLimited&&(identical(other.retryAt, retryAt) || other.retryAt == retryAt));
}


@override
int get hashCode => Object.hash(runtimeType,retryAt);

@override
String toString() {
  return 'DeviceLinkPromptStateFfi.rateLimited(retryAt: $retryAt)';
}


}

/// @nodoc
abstract mixin class $DeviceLinkPromptStateFfi_RateLimitedCopyWith<$Res> implements $DeviceLinkPromptStateFfiCopyWith<$Res> {
  factory $DeviceLinkPromptStateFfi_RateLimitedCopyWith(DeviceLinkPromptStateFfi_RateLimited value, $Res Function(DeviceLinkPromptStateFfi_RateLimited) _then) = _$DeviceLinkPromptStateFfi_RateLimitedCopyWithImpl;
@useResult
$Res call({
 BigInt retryAt
});




}
/// @nodoc
class _$DeviceLinkPromptStateFfi_RateLimitedCopyWithImpl<$Res>
    implements $DeviceLinkPromptStateFfi_RateLimitedCopyWith<$Res> {
  _$DeviceLinkPromptStateFfi_RateLimitedCopyWithImpl(this._self, this._then);

  final DeviceLinkPromptStateFfi_RateLimited _self;
  final $Res Function(DeviceLinkPromptStateFfi_RateLimited) _then;

/// Create a copy of DeviceLinkPromptStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? retryAt = null,}) {
  return _then(DeviceLinkPromptStateFfi_RateLimited(
retryAt: null == retryAt ? _self.retryAt : retryAt // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class DeviceLinkPromptStateFfi_CannotLink extends DeviceLinkPromptStateFfi {
  const DeviceLinkPromptStateFfi_CannotLink({required final  List<String> missing}): _missing = missing,super._();
  

 final  List<String> _missing;
 List<String> get missing {
  if (_missing is EqualUnmodifiableListView) return _missing;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missing);
}


/// Create a copy of DeviceLinkPromptStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceLinkPromptStateFfi_CannotLinkCopyWith<DeviceLinkPromptStateFfi_CannotLink> get copyWith => _$DeviceLinkPromptStateFfi_CannotLinkCopyWithImpl<DeviceLinkPromptStateFfi_CannotLink>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi_CannotLink&&const DeepCollectionEquality().equals(other._missing, _missing));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_missing));

@override
String toString() {
  return 'DeviceLinkPromptStateFfi.cannotLink(missing: $missing)';
}


}

/// @nodoc
abstract mixin class $DeviceLinkPromptStateFfi_CannotLinkCopyWith<$Res> implements $DeviceLinkPromptStateFfiCopyWith<$Res> {
  factory $DeviceLinkPromptStateFfi_CannotLinkCopyWith(DeviceLinkPromptStateFfi_CannotLink value, $Res Function(DeviceLinkPromptStateFfi_CannotLink) _then) = _$DeviceLinkPromptStateFfi_CannotLinkCopyWithImpl;
@useResult
$Res call({
 List<String> missing
});




}
/// @nodoc
class _$DeviceLinkPromptStateFfi_CannotLinkCopyWithImpl<$Res>
    implements $DeviceLinkPromptStateFfi_CannotLinkCopyWith<$Res> {
  _$DeviceLinkPromptStateFfi_CannotLinkCopyWithImpl(this._self, this._then);

  final DeviceLinkPromptStateFfi_CannotLink _self;
  final $Res Function(DeviceLinkPromptStateFfi_CannotLink) _then;

/// Create a copy of DeviceLinkPromptStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? missing = null,}) {
  return _then(DeviceLinkPromptStateFfi_CannotLink(
missing: null == missing ? _self._missing : missing // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class DeviceLinkPromptStateFfi_TooManyDevices extends DeviceLinkPromptStateFfi {
  const DeviceLinkPromptStateFfi_TooManyDevices(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi_TooManyDevices);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceLinkPromptStateFfi.tooManyDevices()';
}


}




/// @nodoc


class DeviceLinkPromptStateFfi_Linking extends DeviceLinkPromptStateFfi {
  const DeviceLinkPromptStateFfi_Linking(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi_Linking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceLinkPromptStateFfi.linking()';
}


}




/// @nodoc


class DeviceLinkPromptStateFfi_Linked extends DeviceLinkPromptStateFfi {
  const DeviceLinkPromptStateFfi_Linked(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi_Linked);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeviceLinkPromptStateFfi.linked()';
}


}




/// @nodoc


class DeviceLinkPromptStateFfi_AddedElsewhere extends DeviceLinkPromptStateFfi {
  const DeviceLinkPromptStateFfi_AddedElsewhere({required this.deviceLabel, required this.addedByLabel}): super._();
  

 final  String deviceLabel;
 final  String addedByLabel;

/// Create a copy of DeviceLinkPromptStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceLinkPromptStateFfi_AddedElsewhereCopyWith<DeviceLinkPromptStateFfi_AddedElsewhere> get copyWith => _$DeviceLinkPromptStateFfi_AddedElsewhereCopyWithImpl<DeviceLinkPromptStateFfi_AddedElsewhere>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi_AddedElsewhere&&(identical(other.deviceLabel, deviceLabel) || other.deviceLabel == deviceLabel)&&(identical(other.addedByLabel, addedByLabel) || other.addedByLabel == addedByLabel));
}


@override
int get hashCode => Object.hash(runtimeType,deviceLabel,addedByLabel);

@override
String toString() {
  return 'DeviceLinkPromptStateFfi.addedElsewhere(deviceLabel: $deviceLabel, addedByLabel: $addedByLabel)';
}


}

/// @nodoc
abstract mixin class $DeviceLinkPromptStateFfi_AddedElsewhereCopyWith<$Res> implements $DeviceLinkPromptStateFfiCopyWith<$Res> {
  factory $DeviceLinkPromptStateFfi_AddedElsewhereCopyWith(DeviceLinkPromptStateFfi_AddedElsewhere value, $Res Function(DeviceLinkPromptStateFfi_AddedElsewhere) _then) = _$DeviceLinkPromptStateFfi_AddedElsewhereCopyWithImpl;
@useResult
$Res call({
 String deviceLabel, String addedByLabel
});




}
/// @nodoc
class _$DeviceLinkPromptStateFfi_AddedElsewhereCopyWithImpl<$Res>
    implements $DeviceLinkPromptStateFfi_AddedElsewhereCopyWith<$Res> {
  _$DeviceLinkPromptStateFfi_AddedElsewhereCopyWithImpl(this._self, this._then);

  final DeviceLinkPromptStateFfi_AddedElsewhere _self;
  final $Res Function(DeviceLinkPromptStateFfi_AddedElsewhere) _then;

/// Create a copy of DeviceLinkPromptStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? deviceLabel = null,Object? addedByLabel = null,}) {
  return _then(DeviceLinkPromptStateFfi_AddedElsewhere(
deviceLabel: null == deviceLabel ? _self.deviceLabel : deviceLabel // ignore: cast_nullable_to_non_nullable
as String,addedByLabel: null == addedByLabel ? _self.addedByLabel : addedByLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DeviceLinkPromptStateFfi_Ended extends DeviceLinkPromptStateFfi {
  const DeviceLinkPromptStateFfi_Ended({required this.reason}): super._();
  

 final  DeviceLinkEndReasonFfi reason;

/// Create a copy of DeviceLinkPromptStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceLinkPromptStateFfi_EndedCopyWith<DeviceLinkPromptStateFfi_Ended> get copyWith => _$DeviceLinkPromptStateFfi_EndedCopyWithImpl<DeviceLinkPromptStateFfi_Ended>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceLinkPromptStateFfi_Ended&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'DeviceLinkPromptStateFfi.ended(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $DeviceLinkPromptStateFfi_EndedCopyWith<$Res> implements $DeviceLinkPromptStateFfiCopyWith<$Res> {
  factory $DeviceLinkPromptStateFfi_EndedCopyWith(DeviceLinkPromptStateFfi_Ended value, $Res Function(DeviceLinkPromptStateFfi_Ended) _then) = _$DeviceLinkPromptStateFfi_EndedCopyWithImpl;
@useResult
$Res call({
 DeviceLinkEndReasonFfi reason
});




}
/// @nodoc
class _$DeviceLinkPromptStateFfi_EndedCopyWithImpl<$Res>
    implements $DeviceLinkPromptStateFfi_EndedCopyWith<$Res> {
  _$DeviceLinkPromptStateFfi_EndedCopyWithImpl(this._self, this._then);

  final DeviceLinkPromptStateFfi_Ended _self;
  final $Res Function(DeviceLinkPromptStateFfi_Ended) _then;

/// Create a copy of DeviceLinkPromptStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(DeviceLinkPromptStateFfi_Ended(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as DeviceLinkEndReasonFfi,
  ));
}


}

/// @nodoc
mixin _$DisbandRequestFfi {

 BigInt get requestedAtMs;
/// Create a copy of DisbandRequestFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisbandRequestFfiCopyWith<DisbandRequestFfi> get copyWith => _$DisbandRequestFfiCopyWithImpl<DisbandRequestFfi>(this as DisbandRequestFfi, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisbandRequestFfi&&(identical(other.requestedAtMs, requestedAtMs) || other.requestedAtMs == requestedAtMs));
}


@override
int get hashCode => Object.hash(runtimeType,requestedAtMs);

@override
String toString() {
  return 'DisbandRequestFfi(requestedAtMs: $requestedAtMs)';
}


}

/// @nodoc
abstract mixin class $DisbandRequestFfiCopyWith<$Res>  {
  factory $DisbandRequestFfiCopyWith(DisbandRequestFfi value, $Res Function(DisbandRequestFfi) _then) = _$DisbandRequestFfiCopyWithImpl;
@useResult
$Res call({
 BigInt requestedAtMs
});




}
/// @nodoc
class _$DisbandRequestFfiCopyWithImpl<$Res>
    implements $DisbandRequestFfiCopyWith<$Res> {
  _$DisbandRequestFfiCopyWithImpl(this._self, this._then);

  final DisbandRequestFfi _self;
  final $Res Function(DisbandRequestFfi) _then;

/// Create a copy of DisbandRequestFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestedAtMs = null,}) {
  return _then(_self.copyWith(
requestedAtMs: null == requestedAtMs ? _self.requestedAtMs : requestedAtMs // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}

}


/// Adds pattern-matching-related methods to [DisbandRequestFfi].
extension DisbandRequestFfiPatterns on DisbandRequestFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DisbandRequestFfi_Pending value)?  pending,TResult Function( DisbandRequestFfi_Failed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DisbandRequestFfi_Pending() when pending != null:
return pending(_that);case DisbandRequestFfi_Failed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DisbandRequestFfi_Pending value)  pending,required TResult Function( DisbandRequestFfi_Failed value)  failed,}){
final _that = this;
switch (_that) {
case DisbandRequestFfi_Pending():
return pending(_that);case DisbandRequestFfi_Failed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DisbandRequestFfi_Pending value)?  pending,TResult? Function( DisbandRequestFfi_Failed value)?  failed,}){
final _that = this;
switch (_that) {
case DisbandRequestFfi_Pending() when pending != null:
return pending(_that);case DisbandRequestFfi_Failed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( BigInt requestedAtMs)?  pending,TResult Function( BigInt requestedAtMs,  DisbandFailureReasonFfi reason)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DisbandRequestFfi_Pending() when pending != null:
return pending(_that.requestedAtMs);case DisbandRequestFfi_Failed() when failed != null:
return failed(_that.requestedAtMs,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( BigInt requestedAtMs)  pending,required TResult Function( BigInt requestedAtMs,  DisbandFailureReasonFfi reason)  failed,}) {final _that = this;
switch (_that) {
case DisbandRequestFfi_Pending():
return pending(_that.requestedAtMs);case DisbandRequestFfi_Failed():
return failed(_that.requestedAtMs,_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( BigInt requestedAtMs)?  pending,TResult? Function( BigInt requestedAtMs,  DisbandFailureReasonFfi reason)?  failed,}) {final _that = this;
switch (_that) {
case DisbandRequestFfi_Pending() when pending != null:
return pending(_that.requestedAtMs);case DisbandRequestFfi_Failed() when failed != null:
return failed(_that.requestedAtMs,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class DisbandRequestFfi_Pending extends DisbandRequestFfi {
  const DisbandRequestFfi_Pending({required this.requestedAtMs}): super._();
  

@override final  BigInt requestedAtMs;

/// Create a copy of DisbandRequestFfi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisbandRequestFfi_PendingCopyWith<DisbandRequestFfi_Pending> get copyWith => _$DisbandRequestFfi_PendingCopyWithImpl<DisbandRequestFfi_Pending>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisbandRequestFfi_Pending&&(identical(other.requestedAtMs, requestedAtMs) || other.requestedAtMs == requestedAtMs));
}


@override
int get hashCode => Object.hash(runtimeType,requestedAtMs);

@override
String toString() {
  return 'DisbandRequestFfi.pending(requestedAtMs: $requestedAtMs)';
}


}

/// @nodoc
abstract mixin class $DisbandRequestFfi_PendingCopyWith<$Res> implements $DisbandRequestFfiCopyWith<$Res> {
  factory $DisbandRequestFfi_PendingCopyWith(DisbandRequestFfi_Pending value, $Res Function(DisbandRequestFfi_Pending) _then) = _$DisbandRequestFfi_PendingCopyWithImpl;
@override @useResult
$Res call({
 BigInt requestedAtMs
});




}
/// @nodoc
class _$DisbandRequestFfi_PendingCopyWithImpl<$Res>
    implements $DisbandRequestFfi_PendingCopyWith<$Res> {
  _$DisbandRequestFfi_PendingCopyWithImpl(this._self, this._then);

  final DisbandRequestFfi_Pending _self;
  final $Res Function(DisbandRequestFfi_Pending) _then;

/// Create a copy of DisbandRequestFfi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestedAtMs = null,}) {
  return _then(DisbandRequestFfi_Pending(
requestedAtMs: null == requestedAtMs ? _self.requestedAtMs : requestedAtMs // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class DisbandRequestFfi_Failed extends DisbandRequestFfi {
  const DisbandRequestFfi_Failed({required this.requestedAtMs, required this.reason}): super._();
  

@override final  BigInt requestedAtMs;
 final  DisbandFailureReasonFfi reason;

/// Create a copy of DisbandRequestFfi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisbandRequestFfi_FailedCopyWith<DisbandRequestFfi_Failed> get copyWith => _$DisbandRequestFfi_FailedCopyWithImpl<DisbandRequestFfi_Failed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisbandRequestFfi_Failed&&(identical(other.requestedAtMs, requestedAtMs) || other.requestedAtMs == requestedAtMs)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,requestedAtMs,reason);

@override
String toString() {
  return 'DisbandRequestFfi.failed(requestedAtMs: $requestedAtMs, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $DisbandRequestFfi_FailedCopyWith<$Res> implements $DisbandRequestFfiCopyWith<$Res> {
  factory $DisbandRequestFfi_FailedCopyWith(DisbandRequestFfi_Failed value, $Res Function(DisbandRequestFfi_Failed) _then) = _$DisbandRequestFfi_FailedCopyWithImpl;
@override @useResult
$Res call({
 BigInt requestedAtMs, DisbandFailureReasonFfi reason
});




}
/// @nodoc
class _$DisbandRequestFfi_FailedCopyWithImpl<$Res>
    implements $DisbandRequestFfi_FailedCopyWith<$Res> {
  _$DisbandRequestFfi_FailedCopyWithImpl(this._self, this._then);

  final DisbandRequestFfi_Failed _self;
  final $Res Function(DisbandRequestFfi_Failed) _then;

/// Create a copy of DisbandRequestFfi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestedAtMs = null,Object? reason = null,}) {
  return _then(DisbandRequestFfi_Failed(
requestedAtMs: null == requestedAtMs ? _self.requestedAtMs : requestedAtMs // ignore: cast_nullable_to_non_nullable
as BigInt,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as DisbandFailureReasonFfi,
  ));
}


}

/// @nodoc
mixin _$GroupEventKindFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupEventKindFfi()';
}


}

/// @nodoc
class $GroupEventKindFfiCopyWith<$Res>  {
$GroupEventKindFfiCopyWith(GroupEventKindFfi _, $Res Function(GroupEventKindFfi) __);
}


/// Adds pattern-matching-related methods to [GroupEventKindFfi].
extension GroupEventKindFfiPatterns on GroupEventKindFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GroupEventKindFfi_GroupCreated value)?  groupCreated,TResult Function( GroupEventKindFfi_GroupJoined value)?  groupJoined,TResult Function( GroupEventKindFfi_TransportObjectResourceRefused value)?  transportObjectResourceRefused,TResult Function( GroupEventKindFfi_MessageReceived value)?  messageReceived,TResult Function( GroupEventKindFfi_AppMessageInvalidated value)?  appMessageInvalidated,TResult Function( GroupEventKindFfi_GroupStateChanged value)?  groupStateChanged,TResult Function( GroupEventKindFfi_GroupHydrationQuarantined value)?  groupHydrationQuarantined,TResult Function( GroupEventKindFfi_EpochChanged value)?  epochChanged,TResult Function( GroupEventKindFfi_CommitRolledBack value)?  commitRolledBack,TResult Function( GroupEventKindFfi_GroupStateInvalidated value)?  groupStateInvalidated,TResult Function( GroupEventKindFfi_GroupStateRevalidated value)?  groupStateRevalidated,TResult Function( GroupEventKindFfi_GroupUnrecoverable value)?  groupUnrecoverable,TResult Function( GroupEventKindFfi_PendingCommitRecovered value)?  pendingCommitRecovered,TResult Function( GroupEventKindFfi_GroupHydrationRecovered value)?  groupHydrationRecovered,TResult Function( GroupEventKindFfi_LocalGroupCopyTerminated value)?  localGroupCopyTerminated,TResult Function( GroupEventKindFfi_LocalGroupCopyRestored value)?  localGroupCopyRestored,TResult Function( GroupEventKindFfi_GroupMemberLeavesRemoved value)?  groupMemberLeavesRemoved,TResult Function( GroupEventKindFfi_QueuedIntentRefused value)?  queuedIntentRefused,TResult Function( GroupEventKindFfi_GroupChangeNotDelivered value)?  groupChangeNotDelivered,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GroupEventKindFfi_GroupCreated() when groupCreated != null:
return groupCreated(_that);case GroupEventKindFfi_GroupJoined() when groupJoined != null:
return groupJoined(_that);case GroupEventKindFfi_TransportObjectResourceRefused() when transportObjectResourceRefused != null:
return transportObjectResourceRefused(_that);case GroupEventKindFfi_MessageReceived() when messageReceived != null:
return messageReceived(_that);case GroupEventKindFfi_AppMessageInvalidated() when appMessageInvalidated != null:
return appMessageInvalidated(_that);case GroupEventKindFfi_GroupStateChanged() when groupStateChanged != null:
return groupStateChanged(_that);case GroupEventKindFfi_GroupHydrationQuarantined() when groupHydrationQuarantined != null:
return groupHydrationQuarantined(_that);case GroupEventKindFfi_EpochChanged() when epochChanged != null:
return epochChanged(_that);case GroupEventKindFfi_CommitRolledBack() when commitRolledBack != null:
return commitRolledBack(_that);case GroupEventKindFfi_GroupStateInvalidated() when groupStateInvalidated != null:
return groupStateInvalidated(_that);case GroupEventKindFfi_GroupStateRevalidated() when groupStateRevalidated != null:
return groupStateRevalidated(_that);case GroupEventKindFfi_GroupUnrecoverable() when groupUnrecoverable != null:
return groupUnrecoverable(_that);case GroupEventKindFfi_PendingCommitRecovered() when pendingCommitRecovered != null:
return pendingCommitRecovered(_that);case GroupEventKindFfi_GroupHydrationRecovered() when groupHydrationRecovered != null:
return groupHydrationRecovered(_that);case GroupEventKindFfi_LocalGroupCopyTerminated() when localGroupCopyTerminated != null:
return localGroupCopyTerminated(_that);case GroupEventKindFfi_LocalGroupCopyRestored() when localGroupCopyRestored != null:
return localGroupCopyRestored(_that);case GroupEventKindFfi_GroupMemberLeavesRemoved() when groupMemberLeavesRemoved != null:
return groupMemberLeavesRemoved(_that);case GroupEventKindFfi_QueuedIntentRefused() when queuedIntentRefused != null:
return queuedIntentRefused(_that);case GroupEventKindFfi_GroupChangeNotDelivered() when groupChangeNotDelivered != null:
return groupChangeNotDelivered(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GroupEventKindFfi_GroupCreated value)  groupCreated,required TResult Function( GroupEventKindFfi_GroupJoined value)  groupJoined,required TResult Function( GroupEventKindFfi_TransportObjectResourceRefused value)  transportObjectResourceRefused,required TResult Function( GroupEventKindFfi_MessageReceived value)  messageReceived,required TResult Function( GroupEventKindFfi_AppMessageInvalidated value)  appMessageInvalidated,required TResult Function( GroupEventKindFfi_GroupStateChanged value)  groupStateChanged,required TResult Function( GroupEventKindFfi_GroupHydrationQuarantined value)  groupHydrationQuarantined,required TResult Function( GroupEventKindFfi_EpochChanged value)  epochChanged,required TResult Function( GroupEventKindFfi_CommitRolledBack value)  commitRolledBack,required TResult Function( GroupEventKindFfi_GroupStateInvalidated value)  groupStateInvalidated,required TResult Function( GroupEventKindFfi_GroupStateRevalidated value)  groupStateRevalidated,required TResult Function( GroupEventKindFfi_GroupUnrecoverable value)  groupUnrecoverable,required TResult Function( GroupEventKindFfi_PendingCommitRecovered value)  pendingCommitRecovered,required TResult Function( GroupEventKindFfi_GroupHydrationRecovered value)  groupHydrationRecovered,required TResult Function( GroupEventKindFfi_LocalGroupCopyTerminated value)  localGroupCopyTerminated,required TResult Function( GroupEventKindFfi_LocalGroupCopyRestored value)  localGroupCopyRestored,required TResult Function( GroupEventKindFfi_GroupMemberLeavesRemoved value)  groupMemberLeavesRemoved,required TResult Function( GroupEventKindFfi_QueuedIntentRefused value)  queuedIntentRefused,required TResult Function( GroupEventKindFfi_GroupChangeNotDelivered value)  groupChangeNotDelivered,}){
final _that = this;
switch (_that) {
case GroupEventKindFfi_GroupCreated():
return groupCreated(_that);case GroupEventKindFfi_GroupJoined():
return groupJoined(_that);case GroupEventKindFfi_TransportObjectResourceRefused():
return transportObjectResourceRefused(_that);case GroupEventKindFfi_MessageReceived():
return messageReceived(_that);case GroupEventKindFfi_AppMessageInvalidated():
return appMessageInvalidated(_that);case GroupEventKindFfi_GroupStateChanged():
return groupStateChanged(_that);case GroupEventKindFfi_GroupHydrationQuarantined():
return groupHydrationQuarantined(_that);case GroupEventKindFfi_EpochChanged():
return epochChanged(_that);case GroupEventKindFfi_CommitRolledBack():
return commitRolledBack(_that);case GroupEventKindFfi_GroupStateInvalidated():
return groupStateInvalidated(_that);case GroupEventKindFfi_GroupStateRevalidated():
return groupStateRevalidated(_that);case GroupEventKindFfi_GroupUnrecoverable():
return groupUnrecoverable(_that);case GroupEventKindFfi_PendingCommitRecovered():
return pendingCommitRecovered(_that);case GroupEventKindFfi_GroupHydrationRecovered():
return groupHydrationRecovered(_that);case GroupEventKindFfi_LocalGroupCopyTerminated():
return localGroupCopyTerminated(_that);case GroupEventKindFfi_LocalGroupCopyRestored():
return localGroupCopyRestored(_that);case GroupEventKindFfi_GroupMemberLeavesRemoved():
return groupMemberLeavesRemoved(_that);case GroupEventKindFfi_QueuedIntentRefused():
return queuedIntentRefused(_that);case GroupEventKindFfi_GroupChangeNotDelivered():
return groupChangeNotDelivered(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GroupEventKindFfi_GroupCreated value)?  groupCreated,TResult? Function( GroupEventKindFfi_GroupJoined value)?  groupJoined,TResult? Function( GroupEventKindFfi_TransportObjectResourceRefused value)?  transportObjectResourceRefused,TResult? Function( GroupEventKindFfi_MessageReceived value)?  messageReceived,TResult? Function( GroupEventKindFfi_AppMessageInvalidated value)?  appMessageInvalidated,TResult? Function( GroupEventKindFfi_GroupStateChanged value)?  groupStateChanged,TResult? Function( GroupEventKindFfi_GroupHydrationQuarantined value)?  groupHydrationQuarantined,TResult? Function( GroupEventKindFfi_EpochChanged value)?  epochChanged,TResult? Function( GroupEventKindFfi_CommitRolledBack value)?  commitRolledBack,TResult? Function( GroupEventKindFfi_GroupStateInvalidated value)?  groupStateInvalidated,TResult? Function( GroupEventKindFfi_GroupStateRevalidated value)?  groupStateRevalidated,TResult? Function( GroupEventKindFfi_GroupUnrecoverable value)?  groupUnrecoverable,TResult? Function( GroupEventKindFfi_PendingCommitRecovered value)?  pendingCommitRecovered,TResult? Function( GroupEventKindFfi_GroupHydrationRecovered value)?  groupHydrationRecovered,TResult? Function( GroupEventKindFfi_LocalGroupCopyTerminated value)?  localGroupCopyTerminated,TResult? Function( GroupEventKindFfi_LocalGroupCopyRestored value)?  localGroupCopyRestored,TResult? Function( GroupEventKindFfi_GroupMemberLeavesRemoved value)?  groupMemberLeavesRemoved,TResult? Function( GroupEventKindFfi_QueuedIntentRefused value)?  queuedIntentRefused,TResult? Function( GroupEventKindFfi_GroupChangeNotDelivered value)?  groupChangeNotDelivered,}){
final _that = this;
switch (_that) {
case GroupEventKindFfi_GroupCreated() when groupCreated != null:
return groupCreated(_that);case GroupEventKindFfi_GroupJoined() when groupJoined != null:
return groupJoined(_that);case GroupEventKindFfi_TransportObjectResourceRefused() when transportObjectResourceRefused != null:
return transportObjectResourceRefused(_that);case GroupEventKindFfi_MessageReceived() when messageReceived != null:
return messageReceived(_that);case GroupEventKindFfi_AppMessageInvalidated() when appMessageInvalidated != null:
return appMessageInvalidated(_that);case GroupEventKindFfi_GroupStateChanged() when groupStateChanged != null:
return groupStateChanged(_that);case GroupEventKindFfi_GroupHydrationQuarantined() when groupHydrationQuarantined != null:
return groupHydrationQuarantined(_that);case GroupEventKindFfi_EpochChanged() when epochChanged != null:
return epochChanged(_that);case GroupEventKindFfi_CommitRolledBack() when commitRolledBack != null:
return commitRolledBack(_that);case GroupEventKindFfi_GroupStateInvalidated() when groupStateInvalidated != null:
return groupStateInvalidated(_that);case GroupEventKindFfi_GroupStateRevalidated() when groupStateRevalidated != null:
return groupStateRevalidated(_that);case GroupEventKindFfi_GroupUnrecoverable() when groupUnrecoverable != null:
return groupUnrecoverable(_that);case GroupEventKindFfi_PendingCommitRecovered() when pendingCommitRecovered != null:
return pendingCommitRecovered(_that);case GroupEventKindFfi_GroupHydrationRecovered() when groupHydrationRecovered != null:
return groupHydrationRecovered(_that);case GroupEventKindFfi_LocalGroupCopyTerminated() when localGroupCopyTerminated != null:
return localGroupCopyTerminated(_that);case GroupEventKindFfi_LocalGroupCopyRestored() when localGroupCopyRestored != null:
return localGroupCopyRestored(_that);case GroupEventKindFfi_GroupMemberLeavesRemoved() when groupMemberLeavesRemoved != null:
return groupMemberLeavesRemoved(_that);case GroupEventKindFfi_QueuedIntentRefused() when queuedIntentRefused != null:
return queuedIntentRefused(_that);case GroupEventKindFfi_GroupChangeNotDelivered() when groupChangeNotDelivered != null:
return groupChangeNotDelivered(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  groupCreated,TResult Function( String viaWelcomeHex,  String? welcomerIdHex)?  groupJoined,TResult Function( String messageIdHex,  String resource)?  transportObjectResourceRefused,TResult Function( String senderIdHex,  BigInt epoch)?  messageReceived,TResult Function( String messageIdHex,  BigInt epoch,  String reason,  String? decryptedPayloadRef)?  appMessageInvalidated,TResult Function( BigInt epoch,  String? actorIdHex,  String change,  String? originCommitIdHex)?  groupStateChanged,TResult Function( AppGroupHydrationQuarantineReasonFfi reason)?  groupHydrationQuarantined,TResult Function( BigInt from,  BigInt to)?  epochChanged,TResult Function( String invalidatedCommitIdHex)?  commitRolledBack,TResult Function( BigInt epoch,  String invalidatedCommitIdHex,  String reason)?  groupStateInvalidated,TResult Function( BigInt epoch,  String revalidatedCommitIdHex)?  groupStateRevalidated,TResult Function()?  groupUnrecoverable,TResult Function( BigInt recoveredEpoch)?  pendingCommitRecovered,TResult Function( BigInt recoveredEpoch)?  groupHydrationRecovered,TResult Function( bool voluntary)?  localGroupCopyTerminated,TResult Function()?  localGroupCopyRestored,TResult Function( BigInt epoch)?  groupMemberLeavesRemoved,TResult Function( String intentIdHex,  String intentKind,  String reason,  OversizedArtifactFfi? artifact,  EventSizeClassFfi? sizeClass)?  queuedIntentRefused,TResult Function( String commitIdHex,  String intentKind,  String reason)?  groupChangeNotDelivered,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GroupEventKindFfi_GroupCreated() when groupCreated != null:
return groupCreated();case GroupEventKindFfi_GroupJoined() when groupJoined != null:
return groupJoined(_that.viaWelcomeHex,_that.welcomerIdHex);case GroupEventKindFfi_TransportObjectResourceRefused() when transportObjectResourceRefused != null:
return transportObjectResourceRefused(_that.messageIdHex,_that.resource);case GroupEventKindFfi_MessageReceived() when messageReceived != null:
return messageReceived(_that.senderIdHex,_that.epoch);case GroupEventKindFfi_AppMessageInvalidated() when appMessageInvalidated != null:
return appMessageInvalidated(_that.messageIdHex,_that.epoch,_that.reason,_that.decryptedPayloadRef);case GroupEventKindFfi_GroupStateChanged() when groupStateChanged != null:
return groupStateChanged(_that.epoch,_that.actorIdHex,_that.change,_that.originCommitIdHex);case GroupEventKindFfi_GroupHydrationQuarantined() when groupHydrationQuarantined != null:
return groupHydrationQuarantined(_that.reason);case GroupEventKindFfi_EpochChanged() when epochChanged != null:
return epochChanged(_that.from,_that.to);case GroupEventKindFfi_CommitRolledBack() when commitRolledBack != null:
return commitRolledBack(_that.invalidatedCommitIdHex);case GroupEventKindFfi_GroupStateInvalidated() when groupStateInvalidated != null:
return groupStateInvalidated(_that.epoch,_that.invalidatedCommitIdHex,_that.reason);case GroupEventKindFfi_GroupStateRevalidated() when groupStateRevalidated != null:
return groupStateRevalidated(_that.epoch,_that.revalidatedCommitIdHex);case GroupEventKindFfi_GroupUnrecoverable() when groupUnrecoverable != null:
return groupUnrecoverable();case GroupEventKindFfi_PendingCommitRecovered() when pendingCommitRecovered != null:
return pendingCommitRecovered(_that.recoveredEpoch);case GroupEventKindFfi_GroupHydrationRecovered() when groupHydrationRecovered != null:
return groupHydrationRecovered(_that.recoveredEpoch);case GroupEventKindFfi_LocalGroupCopyTerminated() when localGroupCopyTerminated != null:
return localGroupCopyTerminated(_that.voluntary);case GroupEventKindFfi_LocalGroupCopyRestored() when localGroupCopyRestored != null:
return localGroupCopyRestored();case GroupEventKindFfi_GroupMemberLeavesRemoved() when groupMemberLeavesRemoved != null:
return groupMemberLeavesRemoved(_that.epoch);case GroupEventKindFfi_QueuedIntentRefused() when queuedIntentRefused != null:
return queuedIntentRefused(_that.intentIdHex,_that.intentKind,_that.reason,_that.artifact,_that.sizeClass);case GroupEventKindFfi_GroupChangeNotDelivered() when groupChangeNotDelivered != null:
return groupChangeNotDelivered(_that.commitIdHex,_that.intentKind,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  groupCreated,required TResult Function( String viaWelcomeHex,  String? welcomerIdHex)  groupJoined,required TResult Function( String messageIdHex,  String resource)  transportObjectResourceRefused,required TResult Function( String senderIdHex,  BigInt epoch)  messageReceived,required TResult Function( String messageIdHex,  BigInt epoch,  String reason,  String? decryptedPayloadRef)  appMessageInvalidated,required TResult Function( BigInt epoch,  String? actorIdHex,  String change,  String? originCommitIdHex)  groupStateChanged,required TResult Function( AppGroupHydrationQuarantineReasonFfi reason)  groupHydrationQuarantined,required TResult Function( BigInt from,  BigInt to)  epochChanged,required TResult Function( String invalidatedCommitIdHex)  commitRolledBack,required TResult Function( BigInt epoch,  String invalidatedCommitIdHex,  String reason)  groupStateInvalidated,required TResult Function( BigInt epoch,  String revalidatedCommitIdHex)  groupStateRevalidated,required TResult Function()  groupUnrecoverable,required TResult Function( BigInt recoveredEpoch)  pendingCommitRecovered,required TResult Function( BigInt recoveredEpoch)  groupHydrationRecovered,required TResult Function( bool voluntary)  localGroupCopyTerminated,required TResult Function()  localGroupCopyRestored,required TResult Function( BigInt epoch)  groupMemberLeavesRemoved,required TResult Function( String intentIdHex,  String intentKind,  String reason,  OversizedArtifactFfi? artifact,  EventSizeClassFfi? sizeClass)  queuedIntentRefused,required TResult Function( String commitIdHex,  String intentKind,  String reason)  groupChangeNotDelivered,}) {final _that = this;
switch (_that) {
case GroupEventKindFfi_GroupCreated():
return groupCreated();case GroupEventKindFfi_GroupJoined():
return groupJoined(_that.viaWelcomeHex,_that.welcomerIdHex);case GroupEventKindFfi_TransportObjectResourceRefused():
return transportObjectResourceRefused(_that.messageIdHex,_that.resource);case GroupEventKindFfi_MessageReceived():
return messageReceived(_that.senderIdHex,_that.epoch);case GroupEventKindFfi_AppMessageInvalidated():
return appMessageInvalidated(_that.messageIdHex,_that.epoch,_that.reason,_that.decryptedPayloadRef);case GroupEventKindFfi_GroupStateChanged():
return groupStateChanged(_that.epoch,_that.actorIdHex,_that.change,_that.originCommitIdHex);case GroupEventKindFfi_GroupHydrationQuarantined():
return groupHydrationQuarantined(_that.reason);case GroupEventKindFfi_EpochChanged():
return epochChanged(_that.from,_that.to);case GroupEventKindFfi_CommitRolledBack():
return commitRolledBack(_that.invalidatedCommitIdHex);case GroupEventKindFfi_GroupStateInvalidated():
return groupStateInvalidated(_that.epoch,_that.invalidatedCommitIdHex,_that.reason);case GroupEventKindFfi_GroupStateRevalidated():
return groupStateRevalidated(_that.epoch,_that.revalidatedCommitIdHex);case GroupEventKindFfi_GroupUnrecoverable():
return groupUnrecoverable();case GroupEventKindFfi_PendingCommitRecovered():
return pendingCommitRecovered(_that.recoveredEpoch);case GroupEventKindFfi_GroupHydrationRecovered():
return groupHydrationRecovered(_that.recoveredEpoch);case GroupEventKindFfi_LocalGroupCopyTerminated():
return localGroupCopyTerminated(_that.voluntary);case GroupEventKindFfi_LocalGroupCopyRestored():
return localGroupCopyRestored();case GroupEventKindFfi_GroupMemberLeavesRemoved():
return groupMemberLeavesRemoved(_that.epoch);case GroupEventKindFfi_QueuedIntentRefused():
return queuedIntentRefused(_that.intentIdHex,_that.intentKind,_that.reason,_that.artifact,_that.sizeClass);case GroupEventKindFfi_GroupChangeNotDelivered():
return groupChangeNotDelivered(_that.commitIdHex,_that.intentKind,_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  groupCreated,TResult? Function( String viaWelcomeHex,  String? welcomerIdHex)?  groupJoined,TResult? Function( String messageIdHex,  String resource)?  transportObjectResourceRefused,TResult? Function( String senderIdHex,  BigInt epoch)?  messageReceived,TResult? Function( String messageIdHex,  BigInt epoch,  String reason,  String? decryptedPayloadRef)?  appMessageInvalidated,TResult? Function( BigInt epoch,  String? actorIdHex,  String change,  String? originCommitIdHex)?  groupStateChanged,TResult? Function( AppGroupHydrationQuarantineReasonFfi reason)?  groupHydrationQuarantined,TResult? Function( BigInt from,  BigInt to)?  epochChanged,TResult? Function( String invalidatedCommitIdHex)?  commitRolledBack,TResult? Function( BigInt epoch,  String invalidatedCommitIdHex,  String reason)?  groupStateInvalidated,TResult? Function( BigInt epoch,  String revalidatedCommitIdHex)?  groupStateRevalidated,TResult? Function()?  groupUnrecoverable,TResult? Function( BigInt recoveredEpoch)?  pendingCommitRecovered,TResult? Function( BigInt recoveredEpoch)?  groupHydrationRecovered,TResult? Function( bool voluntary)?  localGroupCopyTerminated,TResult? Function()?  localGroupCopyRestored,TResult? Function( BigInt epoch)?  groupMemberLeavesRemoved,TResult? Function( String intentIdHex,  String intentKind,  String reason,  OversizedArtifactFfi? artifact,  EventSizeClassFfi? sizeClass)?  queuedIntentRefused,TResult? Function( String commitIdHex,  String intentKind,  String reason)?  groupChangeNotDelivered,}) {final _that = this;
switch (_that) {
case GroupEventKindFfi_GroupCreated() when groupCreated != null:
return groupCreated();case GroupEventKindFfi_GroupJoined() when groupJoined != null:
return groupJoined(_that.viaWelcomeHex,_that.welcomerIdHex);case GroupEventKindFfi_TransportObjectResourceRefused() when transportObjectResourceRefused != null:
return transportObjectResourceRefused(_that.messageIdHex,_that.resource);case GroupEventKindFfi_MessageReceived() when messageReceived != null:
return messageReceived(_that.senderIdHex,_that.epoch);case GroupEventKindFfi_AppMessageInvalidated() when appMessageInvalidated != null:
return appMessageInvalidated(_that.messageIdHex,_that.epoch,_that.reason,_that.decryptedPayloadRef);case GroupEventKindFfi_GroupStateChanged() when groupStateChanged != null:
return groupStateChanged(_that.epoch,_that.actorIdHex,_that.change,_that.originCommitIdHex);case GroupEventKindFfi_GroupHydrationQuarantined() when groupHydrationQuarantined != null:
return groupHydrationQuarantined(_that.reason);case GroupEventKindFfi_EpochChanged() when epochChanged != null:
return epochChanged(_that.from,_that.to);case GroupEventKindFfi_CommitRolledBack() when commitRolledBack != null:
return commitRolledBack(_that.invalidatedCommitIdHex);case GroupEventKindFfi_GroupStateInvalidated() when groupStateInvalidated != null:
return groupStateInvalidated(_that.epoch,_that.invalidatedCommitIdHex,_that.reason);case GroupEventKindFfi_GroupStateRevalidated() when groupStateRevalidated != null:
return groupStateRevalidated(_that.epoch,_that.revalidatedCommitIdHex);case GroupEventKindFfi_GroupUnrecoverable() when groupUnrecoverable != null:
return groupUnrecoverable();case GroupEventKindFfi_PendingCommitRecovered() when pendingCommitRecovered != null:
return pendingCommitRecovered(_that.recoveredEpoch);case GroupEventKindFfi_GroupHydrationRecovered() when groupHydrationRecovered != null:
return groupHydrationRecovered(_that.recoveredEpoch);case GroupEventKindFfi_LocalGroupCopyTerminated() when localGroupCopyTerminated != null:
return localGroupCopyTerminated(_that.voluntary);case GroupEventKindFfi_LocalGroupCopyRestored() when localGroupCopyRestored != null:
return localGroupCopyRestored();case GroupEventKindFfi_GroupMemberLeavesRemoved() when groupMemberLeavesRemoved != null:
return groupMemberLeavesRemoved(_that.epoch);case GroupEventKindFfi_QueuedIntentRefused() when queuedIntentRefused != null:
return queuedIntentRefused(_that.intentIdHex,_that.intentKind,_that.reason,_that.artifact,_that.sizeClass);case GroupEventKindFfi_GroupChangeNotDelivered() when groupChangeNotDelivered != null:
return groupChangeNotDelivered(_that.commitIdHex,_that.intentKind,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class GroupEventKindFfi_GroupCreated extends GroupEventKindFfi {
  const GroupEventKindFfi_GroupCreated(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_GroupCreated);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupEventKindFfi.groupCreated()';
}


}




/// @nodoc


class GroupEventKindFfi_GroupJoined extends GroupEventKindFfi {
  const GroupEventKindFfi_GroupJoined({required this.viaWelcomeHex, this.welcomerIdHex}): super._();
  

 final  String viaWelcomeHex;
 final  String? welcomerIdHex;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_GroupJoinedCopyWith<GroupEventKindFfi_GroupJoined> get copyWith => _$GroupEventKindFfi_GroupJoinedCopyWithImpl<GroupEventKindFfi_GroupJoined>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_GroupJoined&&(identical(other.viaWelcomeHex, viaWelcomeHex) || other.viaWelcomeHex == viaWelcomeHex)&&(identical(other.welcomerIdHex, welcomerIdHex) || other.welcomerIdHex == welcomerIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,viaWelcomeHex,welcomerIdHex);

@override
String toString() {
  return 'GroupEventKindFfi.groupJoined(viaWelcomeHex: $viaWelcomeHex, welcomerIdHex: $welcomerIdHex)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_GroupJoinedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_GroupJoinedCopyWith(GroupEventKindFfi_GroupJoined value, $Res Function(GroupEventKindFfi_GroupJoined) _then) = _$GroupEventKindFfi_GroupJoinedCopyWithImpl;
@useResult
$Res call({
 String viaWelcomeHex, String? welcomerIdHex
});




}
/// @nodoc
class _$GroupEventKindFfi_GroupJoinedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_GroupJoinedCopyWith<$Res> {
  _$GroupEventKindFfi_GroupJoinedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_GroupJoined _self;
  final $Res Function(GroupEventKindFfi_GroupJoined) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? viaWelcomeHex = null,Object? welcomerIdHex = freezed,}) {
  return _then(GroupEventKindFfi_GroupJoined(
viaWelcomeHex: null == viaWelcomeHex ? _self.viaWelcomeHex : viaWelcomeHex // ignore: cast_nullable_to_non_nullable
as String,welcomerIdHex: freezed == welcomerIdHex ? _self.welcomerIdHex : welcomerIdHex // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_TransportObjectResourceRefused extends GroupEventKindFfi {
  const GroupEventKindFfi_TransportObjectResourceRefused({required this.messageIdHex, required this.resource}): super._();
  

 final  String messageIdHex;
 final  String resource;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_TransportObjectResourceRefusedCopyWith<GroupEventKindFfi_TransportObjectResourceRefused> get copyWith => _$GroupEventKindFfi_TransportObjectResourceRefusedCopyWithImpl<GroupEventKindFfi_TransportObjectResourceRefused>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_TransportObjectResourceRefused&&(identical(other.messageIdHex, messageIdHex) || other.messageIdHex == messageIdHex)&&(identical(other.resource, resource) || other.resource == resource));
}


@override
int get hashCode => Object.hash(runtimeType,messageIdHex,resource);

@override
String toString() {
  return 'GroupEventKindFfi.transportObjectResourceRefused(messageIdHex: $messageIdHex, resource: $resource)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_TransportObjectResourceRefusedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_TransportObjectResourceRefusedCopyWith(GroupEventKindFfi_TransportObjectResourceRefused value, $Res Function(GroupEventKindFfi_TransportObjectResourceRefused) _then) = _$GroupEventKindFfi_TransportObjectResourceRefusedCopyWithImpl;
@useResult
$Res call({
 String messageIdHex, String resource
});




}
/// @nodoc
class _$GroupEventKindFfi_TransportObjectResourceRefusedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_TransportObjectResourceRefusedCopyWith<$Res> {
  _$GroupEventKindFfi_TransportObjectResourceRefusedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_TransportObjectResourceRefused _self;
  final $Res Function(GroupEventKindFfi_TransportObjectResourceRefused) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageIdHex = null,Object? resource = null,}) {
  return _then(GroupEventKindFfi_TransportObjectResourceRefused(
messageIdHex: null == messageIdHex ? _self.messageIdHex : messageIdHex // ignore: cast_nullable_to_non_nullable
as String,resource: null == resource ? _self.resource : resource // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_MessageReceived extends GroupEventKindFfi {
  const GroupEventKindFfi_MessageReceived({required this.senderIdHex, required this.epoch}): super._();
  

 final  String senderIdHex;
 final  BigInt epoch;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_MessageReceivedCopyWith<GroupEventKindFfi_MessageReceived> get copyWith => _$GroupEventKindFfi_MessageReceivedCopyWithImpl<GroupEventKindFfi_MessageReceived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_MessageReceived&&(identical(other.senderIdHex, senderIdHex) || other.senderIdHex == senderIdHex)&&(identical(other.epoch, epoch) || other.epoch == epoch));
}


@override
int get hashCode => Object.hash(runtimeType,senderIdHex,epoch);

@override
String toString() {
  return 'GroupEventKindFfi.messageReceived(senderIdHex: $senderIdHex, epoch: $epoch)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_MessageReceivedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_MessageReceivedCopyWith(GroupEventKindFfi_MessageReceived value, $Res Function(GroupEventKindFfi_MessageReceived) _then) = _$GroupEventKindFfi_MessageReceivedCopyWithImpl;
@useResult
$Res call({
 String senderIdHex, BigInt epoch
});




}
/// @nodoc
class _$GroupEventKindFfi_MessageReceivedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_MessageReceivedCopyWith<$Res> {
  _$GroupEventKindFfi_MessageReceivedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_MessageReceived _self;
  final $Res Function(GroupEventKindFfi_MessageReceived) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? senderIdHex = null,Object? epoch = null,}) {
  return _then(GroupEventKindFfi_MessageReceived(
senderIdHex: null == senderIdHex ? _self.senderIdHex : senderIdHex // ignore: cast_nullable_to_non_nullable
as String,epoch: null == epoch ? _self.epoch : epoch // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_AppMessageInvalidated extends GroupEventKindFfi {
  const GroupEventKindFfi_AppMessageInvalidated({required this.messageIdHex, required this.epoch, required this.reason, this.decryptedPayloadRef}): super._();
  

 final  String messageIdHex;
 final  BigInt epoch;
 final  String reason;
 final  String? decryptedPayloadRef;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_AppMessageInvalidatedCopyWith<GroupEventKindFfi_AppMessageInvalidated> get copyWith => _$GroupEventKindFfi_AppMessageInvalidatedCopyWithImpl<GroupEventKindFfi_AppMessageInvalidated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_AppMessageInvalidated&&(identical(other.messageIdHex, messageIdHex) || other.messageIdHex == messageIdHex)&&(identical(other.epoch, epoch) || other.epoch == epoch)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.decryptedPayloadRef, decryptedPayloadRef) || other.decryptedPayloadRef == decryptedPayloadRef));
}


@override
int get hashCode => Object.hash(runtimeType,messageIdHex,epoch,reason,decryptedPayloadRef);

@override
String toString() {
  return 'GroupEventKindFfi.appMessageInvalidated(messageIdHex: $messageIdHex, epoch: $epoch, reason: $reason, decryptedPayloadRef: $decryptedPayloadRef)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_AppMessageInvalidatedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_AppMessageInvalidatedCopyWith(GroupEventKindFfi_AppMessageInvalidated value, $Res Function(GroupEventKindFfi_AppMessageInvalidated) _then) = _$GroupEventKindFfi_AppMessageInvalidatedCopyWithImpl;
@useResult
$Res call({
 String messageIdHex, BigInt epoch, String reason, String? decryptedPayloadRef
});




}
/// @nodoc
class _$GroupEventKindFfi_AppMessageInvalidatedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_AppMessageInvalidatedCopyWith<$Res> {
  _$GroupEventKindFfi_AppMessageInvalidatedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_AppMessageInvalidated _self;
  final $Res Function(GroupEventKindFfi_AppMessageInvalidated) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageIdHex = null,Object? epoch = null,Object? reason = null,Object? decryptedPayloadRef = freezed,}) {
  return _then(GroupEventKindFfi_AppMessageInvalidated(
messageIdHex: null == messageIdHex ? _self.messageIdHex : messageIdHex // ignore: cast_nullable_to_non_nullable
as String,epoch: null == epoch ? _self.epoch : epoch // ignore: cast_nullable_to_non_nullable
as BigInt,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,decryptedPayloadRef: freezed == decryptedPayloadRef ? _self.decryptedPayloadRef : decryptedPayloadRef // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_GroupStateChanged extends GroupEventKindFfi {
  const GroupEventKindFfi_GroupStateChanged({required this.epoch, this.actorIdHex, required this.change, this.originCommitIdHex}): super._();
  

 final  BigInt epoch;
 final  String? actorIdHex;
 final  String change;
 final  String? originCommitIdHex;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_GroupStateChangedCopyWith<GroupEventKindFfi_GroupStateChanged> get copyWith => _$GroupEventKindFfi_GroupStateChangedCopyWithImpl<GroupEventKindFfi_GroupStateChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_GroupStateChanged&&(identical(other.epoch, epoch) || other.epoch == epoch)&&(identical(other.actorIdHex, actorIdHex) || other.actorIdHex == actorIdHex)&&(identical(other.change, change) || other.change == change)&&(identical(other.originCommitIdHex, originCommitIdHex) || other.originCommitIdHex == originCommitIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,epoch,actorIdHex,change,originCommitIdHex);

@override
String toString() {
  return 'GroupEventKindFfi.groupStateChanged(epoch: $epoch, actorIdHex: $actorIdHex, change: $change, originCommitIdHex: $originCommitIdHex)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_GroupStateChangedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_GroupStateChangedCopyWith(GroupEventKindFfi_GroupStateChanged value, $Res Function(GroupEventKindFfi_GroupStateChanged) _then) = _$GroupEventKindFfi_GroupStateChangedCopyWithImpl;
@useResult
$Res call({
 BigInt epoch, String? actorIdHex, String change, String? originCommitIdHex
});




}
/// @nodoc
class _$GroupEventKindFfi_GroupStateChangedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_GroupStateChangedCopyWith<$Res> {
  _$GroupEventKindFfi_GroupStateChangedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_GroupStateChanged _self;
  final $Res Function(GroupEventKindFfi_GroupStateChanged) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? epoch = null,Object? actorIdHex = freezed,Object? change = null,Object? originCommitIdHex = freezed,}) {
  return _then(GroupEventKindFfi_GroupStateChanged(
epoch: null == epoch ? _self.epoch : epoch // ignore: cast_nullable_to_non_nullable
as BigInt,actorIdHex: freezed == actorIdHex ? _self.actorIdHex : actorIdHex // ignore: cast_nullable_to_non_nullable
as String?,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as String,originCommitIdHex: freezed == originCommitIdHex ? _self.originCommitIdHex : originCommitIdHex // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_GroupHydrationQuarantined extends GroupEventKindFfi {
  const GroupEventKindFfi_GroupHydrationQuarantined({required this.reason}): super._();
  

 final  AppGroupHydrationQuarantineReasonFfi reason;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_GroupHydrationQuarantinedCopyWith<GroupEventKindFfi_GroupHydrationQuarantined> get copyWith => _$GroupEventKindFfi_GroupHydrationQuarantinedCopyWithImpl<GroupEventKindFfi_GroupHydrationQuarantined>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_GroupHydrationQuarantined&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'GroupEventKindFfi.groupHydrationQuarantined(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_GroupHydrationQuarantinedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_GroupHydrationQuarantinedCopyWith(GroupEventKindFfi_GroupHydrationQuarantined value, $Res Function(GroupEventKindFfi_GroupHydrationQuarantined) _then) = _$GroupEventKindFfi_GroupHydrationQuarantinedCopyWithImpl;
@useResult
$Res call({
 AppGroupHydrationQuarantineReasonFfi reason
});




}
/// @nodoc
class _$GroupEventKindFfi_GroupHydrationQuarantinedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_GroupHydrationQuarantinedCopyWith<$Res> {
  _$GroupEventKindFfi_GroupHydrationQuarantinedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_GroupHydrationQuarantined _self;
  final $Res Function(GroupEventKindFfi_GroupHydrationQuarantined) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(GroupEventKindFfi_GroupHydrationQuarantined(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as AppGroupHydrationQuarantineReasonFfi,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_EpochChanged extends GroupEventKindFfi {
  const GroupEventKindFfi_EpochChanged({required this.from, required this.to}): super._();
  

 final  BigInt from;
 final  BigInt to;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_EpochChangedCopyWith<GroupEventKindFfi_EpochChanged> get copyWith => _$GroupEventKindFfi_EpochChangedCopyWithImpl<GroupEventKindFfi_EpochChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_EpochChanged&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode => Object.hash(runtimeType,from,to);

@override
String toString() {
  return 'GroupEventKindFfi.epochChanged(from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_EpochChangedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_EpochChangedCopyWith(GroupEventKindFfi_EpochChanged value, $Res Function(GroupEventKindFfi_EpochChanged) _then) = _$GroupEventKindFfi_EpochChangedCopyWithImpl;
@useResult
$Res call({
 BigInt from, BigInt to
});




}
/// @nodoc
class _$GroupEventKindFfi_EpochChangedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_EpochChangedCopyWith<$Res> {
  _$GroupEventKindFfi_EpochChangedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_EpochChanged _self;
  final $Res Function(GroupEventKindFfi_EpochChanged) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,}) {
  return _then(GroupEventKindFfi_EpochChanged(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as BigInt,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_CommitRolledBack extends GroupEventKindFfi {
  const GroupEventKindFfi_CommitRolledBack({required this.invalidatedCommitIdHex}): super._();
  

 final  String invalidatedCommitIdHex;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_CommitRolledBackCopyWith<GroupEventKindFfi_CommitRolledBack> get copyWith => _$GroupEventKindFfi_CommitRolledBackCopyWithImpl<GroupEventKindFfi_CommitRolledBack>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_CommitRolledBack&&(identical(other.invalidatedCommitIdHex, invalidatedCommitIdHex) || other.invalidatedCommitIdHex == invalidatedCommitIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,invalidatedCommitIdHex);

@override
String toString() {
  return 'GroupEventKindFfi.commitRolledBack(invalidatedCommitIdHex: $invalidatedCommitIdHex)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_CommitRolledBackCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_CommitRolledBackCopyWith(GroupEventKindFfi_CommitRolledBack value, $Res Function(GroupEventKindFfi_CommitRolledBack) _then) = _$GroupEventKindFfi_CommitRolledBackCopyWithImpl;
@useResult
$Res call({
 String invalidatedCommitIdHex
});




}
/// @nodoc
class _$GroupEventKindFfi_CommitRolledBackCopyWithImpl<$Res>
    implements $GroupEventKindFfi_CommitRolledBackCopyWith<$Res> {
  _$GroupEventKindFfi_CommitRolledBackCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_CommitRolledBack _self;
  final $Res Function(GroupEventKindFfi_CommitRolledBack) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? invalidatedCommitIdHex = null,}) {
  return _then(GroupEventKindFfi_CommitRolledBack(
invalidatedCommitIdHex: null == invalidatedCommitIdHex ? _self.invalidatedCommitIdHex : invalidatedCommitIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_GroupStateInvalidated extends GroupEventKindFfi {
  const GroupEventKindFfi_GroupStateInvalidated({required this.epoch, required this.invalidatedCommitIdHex, required this.reason}): super._();
  

 final  BigInt epoch;
 final  String invalidatedCommitIdHex;
 final  String reason;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_GroupStateInvalidatedCopyWith<GroupEventKindFfi_GroupStateInvalidated> get copyWith => _$GroupEventKindFfi_GroupStateInvalidatedCopyWithImpl<GroupEventKindFfi_GroupStateInvalidated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_GroupStateInvalidated&&(identical(other.epoch, epoch) || other.epoch == epoch)&&(identical(other.invalidatedCommitIdHex, invalidatedCommitIdHex) || other.invalidatedCommitIdHex == invalidatedCommitIdHex)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,epoch,invalidatedCommitIdHex,reason);

@override
String toString() {
  return 'GroupEventKindFfi.groupStateInvalidated(epoch: $epoch, invalidatedCommitIdHex: $invalidatedCommitIdHex, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_GroupStateInvalidatedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_GroupStateInvalidatedCopyWith(GroupEventKindFfi_GroupStateInvalidated value, $Res Function(GroupEventKindFfi_GroupStateInvalidated) _then) = _$GroupEventKindFfi_GroupStateInvalidatedCopyWithImpl;
@useResult
$Res call({
 BigInt epoch, String invalidatedCommitIdHex, String reason
});




}
/// @nodoc
class _$GroupEventKindFfi_GroupStateInvalidatedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_GroupStateInvalidatedCopyWith<$Res> {
  _$GroupEventKindFfi_GroupStateInvalidatedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_GroupStateInvalidated _self;
  final $Res Function(GroupEventKindFfi_GroupStateInvalidated) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? epoch = null,Object? invalidatedCommitIdHex = null,Object? reason = null,}) {
  return _then(GroupEventKindFfi_GroupStateInvalidated(
epoch: null == epoch ? _self.epoch : epoch // ignore: cast_nullable_to_non_nullable
as BigInt,invalidatedCommitIdHex: null == invalidatedCommitIdHex ? _self.invalidatedCommitIdHex : invalidatedCommitIdHex // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_GroupStateRevalidated extends GroupEventKindFfi {
  const GroupEventKindFfi_GroupStateRevalidated({required this.epoch, required this.revalidatedCommitIdHex}): super._();
  

 final  BigInt epoch;
 final  String revalidatedCommitIdHex;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_GroupStateRevalidatedCopyWith<GroupEventKindFfi_GroupStateRevalidated> get copyWith => _$GroupEventKindFfi_GroupStateRevalidatedCopyWithImpl<GroupEventKindFfi_GroupStateRevalidated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_GroupStateRevalidated&&(identical(other.epoch, epoch) || other.epoch == epoch)&&(identical(other.revalidatedCommitIdHex, revalidatedCommitIdHex) || other.revalidatedCommitIdHex == revalidatedCommitIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,epoch,revalidatedCommitIdHex);

@override
String toString() {
  return 'GroupEventKindFfi.groupStateRevalidated(epoch: $epoch, revalidatedCommitIdHex: $revalidatedCommitIdHex)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_GroupStateRevalidatedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_GroupStateRevalidatedCopyWith(GroupEventKindFfi_GroupStateRevalidated value, $Res Function(GroupEventKindFfi_GroupStateRevalidated) _then) = _$GroupEventKindFfi_GroupStateRevalidatedCopyWithImpl;
@useResult
$Res call({
 BigInt epoch, String revalidatedCommitIdHex
});




}
/// @nodoc
class _$GroupEventKindFfi_GroupStateRevalidatedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_GroupStateRevalidatedCopyWith<$Res> {
  _$GroupEventKindFfi_GroupStateRevalidatedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_GroupStateRevalidated _self;
  final $Res Function(GroupEventKindFfi_GroupStateRevalidated) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? epoch = null,Object? revalidatedCommitIdHex = null,}) {
  return _then(GroupEventKindFfi_GroupStateRevalidated(
epoch: null == epoch ? _self.epoch : epoch // ignore: cast_nullable_to_non_nullable
as BigInt,revalidatedCommitIdHex: null == revalidatedCommitIdHex ? _self.revalidatedCommitIdHex : revalidatedCommitIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_GroupUnrecoverable extends GroupEventKindFfi {
  const GroupEventKindFfi_GroupUnrecoverable(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_GroupUnrecoverable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupEventKindFfi.groupUnrecoverable()';
}


}




/// @nodoc


class GroupEventKindFfi_PendingCommitRecovered extends GroupEventKindFfi {
  const GroupEventKindFfi_PendingCommitRecovered({required this.recoveredEpoch}): super._();
  

 final  BigInt recoveredEpoch;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_PendingCommitRecoveredCopyWith<GroupEventKindFfi_PendingCommitRecovered> get copyWith => _$GroupEventKindFfi_PendingCommitRecoveredCopyWithImpl<GroupEventKindFfi_PendingCommitRecovered>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_PendingCommitRecovered&&(identical(other.recoveredEpoch, recoveredEpoch) || other.recoveredEpoch == recoveredEpoch));
}


@override
int get hashCode => Object.hash(runtimeType,recoveredEpoch);

@override
String toString() {
  return 'GroupEventKindFfi.pendingCommitRecovered(recoveredEpoch: $recoveredEpoch)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_PendingCommitRecoveredCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_PendingCommitRecoveredCopyWith(GroupEventKindFfi_PendingCommitRecovered value, $Res Function(GroupEventKindFfi_PendingCommitRecovered) _then) = _$GroupEventKindFfi_PendingCommitRecoveredCopyWithImpl;
@useResult
$Res call({
 BigInt recoveredEpoch
});




}
/// @nodoc
class _$GroupEventKindFfi_PendingCommitRecoveredCopyWithImpl<$Res>
    implements $GroupEventKindFfi_PendingCommitRecoveredCopyWith<$Res> {
  _$GroupEventKindFfi_PendingCommitRecoveredCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_PendingCommitRecovered _self;
  final $Res Function(GroupEventKindFfi_PendingCommitRecovered) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? recoveredEpoch = null,}) {
  return _then(GroupEventKindFfi_PendingCommitRecovered(
recoveredEpoch: null == recoveredEpoch ? _self.recoveredEpoch : recoveredEpoch // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_GroupHydrationRecovered extends GroupEventKindFfi {
  const GroupEventKindFfi_GroupHydrationRecovered({required this.recoveredEpoch}): super._();
  

 final  BigInt recoveredEpoch;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_GroupHydrationRecoveredCopyWith<GroupEventKindFfi_GroupHydrationRecovered> get copyWith => _$GroupEventKindFfi_GroupHydrationRecoveredCopyWithImpl<GroupEventKindFfi_GroupHydrationRecovered>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_GroupHydrationRecovered&&(identical(other.recoveredEpoch, recoveredEpoch) || other.recoveredEpoch == recoveredEpoch));
}


@override
int get hashCode => Object.hash(runtimeType,recoveredEpoch);

@override
String toString() {
  return 'GroupEventKindFfi.groupHydrationRecovered(recoveredEpoch: $recoveredEpoch)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_GroupHydrationRecoveredCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_GroupHydrationRecoveredCopyWith(GroupEventKindFfi_GroupHydrationRecovered value, $Res Function(GroupEventKindFfi_GroupHydrationRecovered) _then) = _$GroupEventKindFfi_GroupHydrationRecoveredCopyWithImpl;
@useResult
$Res call({
 BigInt recoveredEpoch
});




}
/// @nodoc
class _$GroupEventKindFfi_GroupHydrationRecoveredCopyWithImpl<$Res>
    implements $GroupEventKindFfi_GroupHydrationRecoveredCopyWith<$Res> {
  _$GroupEventKindFfi_GroupHydrationRecoveredCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_GroupHydrationRecovered _self;
  final $Res Function(GroupEventKindFfi_GroupHydrationRecovered) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? recoveredEpoch = null,}) {
  return _then(GroupEventKindFfi_GroupHydrationRecovered(
recoveredEpoch: null == recoveredEpoch ? _self.recoveredEpoch : recoveredEpoch // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_LocalGroupCopyTerminated extends GroupEventKindFfi {
  const GroupEventKindFfi_LocalGroupCopyTerminated({required this.voluntary}): super._();
  

 final  bool voluntary;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_LocalGroupCopyTerminatedCopyWith<GroupEventKindFfi_LocalGroupCopyTerminated> get copyWith => _$GroupEventKindFfi_LocalGroupCopyTerminatedCopyWithImpl<GroupEventKindFfi_LocalGroupCopyTerminated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_LocalGroupCopyTerminated&&(identical(other.voluntary, voluntary) || other.voluntary == voluntary));
}


@override
int get hashCode => Object.hash(runtimeType,voluntary);

@override
String toString() {
  return 'GroupEventKindFfi.localGroupCopyTerminated(voluntary: $voluntary)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_LocalGroupCopyTerminatedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_LocalGroupCopyTerminatedCopyWith(GroupEventKindFfi_LocalGroupCopyTerminated value, $Res Function(GroupEventKindFfi_LocalGroupCopyTerminated) _then) = _$GroupEventKindFfi_LocalGroupCopyTerminatedCopyWithImpl;
@useResult
$Res call({
 bool voluntary
});




}
/// @nodoc
class _$GroupEventKindFfi_LocalGroupCopyTerminatedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_LocalGroupCopyTerminatedCopyWith<$Res> {
  _$GroupEventKindFfi_LocalGroupCopyTerminatedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_LocalGroupCopyTerminated _self;
  final $Res Function(GroupEventKindFfi_LocalGroupCopyTerminated) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? voluntary = null,}) {
  return _then(GroupEventKindFfi_LocalGroupCopyTerminated(
voluntary: null == voluntary ? _self.voluntary : voluntary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_LocalGroupCopyRestored extends GroupEventKindFfi {
  const GroupEventKindFfi_LocalGroupCopyRestored(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_LocalGroupCopyRestored);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupEventKindFfi.localGroupCopyRestored()';
}


}




/// @nodoc


class GroupEventKindFfi_GroupMemberLeavesRemoved extends GroupEventKindFfi {
  const GroupEventKindFfi_GroupMemberLeavesRemoved({required this.epoch}): super._();
  

 final  BigInt epoch;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_GroupMemberLeavesRemovedCopyWith<GroupEventKindFfi_GroupMemberLeavesRemoved> get copyWith => _$GroupEventKindFfi_GroupMemberLeavesRemovedCopyWithImpl<GroupEventKindFfi_GroupMemberLeavesRemoved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_GroupMemberLeavesRemoved&&(identical(other.epoch, epoch) || other.epoch == epoch));
}


@override
int get hashCode => Object.hash(runtimeType,epoch);

@override
String toString() {
  return 'GroupEventKindFfi.groupMemberLeavesRemoved(epoch: $epoch)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_GroupMemberLeavesRemovedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_GroupMemberLeavesRemovedCopyWith(GroupEventKindFfi_GroupMemberLeavesRemoved value, $Res Function(GroupEventKindFfi_GroupMemberLeavesRemoved) _then) = _$GroupEventKindFfi_GroupMemberLeavesRemovedCopyWithImpl;
@useResult
$Res call({
 BigInt epoch
});




}
/// @nodoc
class _$GroupEventKindFfi_GroupMemberLeavesRemovedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_GroupMemberLeavesRemovedCopyWith<$Res> {
  _$GroupEventKindFfi_GroupMemberLeavesRemovedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_GroupMemberLeavesRemoved _self;
  final $Res Function(GroupEventKindFfi_GroupMemberLeavesRemoved) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? epoch = null,}) {
  return _then(GroupEventKindFfi_GroupMemberLeavesRemoved(
epoch: null == epoch ? _self.epoch : epoch // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_QueuedIntentRefused extends GroupEventKindFfi {
  const GroupEventKindFfi_QueuedIntentRefused({required this.intentIdHex, required this.intentKind, required this.reason, this.artifact, this.sizeClass}): super._();
  

 final  String intentIdHex;
 final  String intentKind;
 final  String reason;
 final  OversizedArtifactFfi? artifact;
 final  EventSizeClassFfi? sizeClass;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_QueuedIntentRefusedCopyWith<GroupEventKindFfi_QueuedIntentRefused> get copyWith => _$GroupEventKindFfi_QueuedIntentRefusedCopyWithImpl<GroupEventKindFfi_QueuedIntentRefused>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_QueuedIntentRefused&&(identical(other.intentIdHex, intentIdHex) || other.intentIdHex == intentIdHex)&&(identical(other.intentKind, intentKind) || other.intentKind == intentKind)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.artifact, artifact) || other.artifact == artifact)&&(identical(other.sizeClass, sizeClass) || other.sizeClass == sizeClass));
}


@override
int get hashCode => Object.hash(runtimeType,intentIdHex,intentKind,reason,artifact,sizeClass);

@override
String toString() {
  return 'GroupEventKindFfi.queuedIntentRefused(intentIdHex: $intentIdHex, intentKind: $intentKind, reason: $reason, artifact: $artifact, sizeClass: $sizeClass)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_QueuedIntentRefusedCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_QueuedIntentRefusedCopyWith(GroupEventKindFfi_QueuedIntentRefused value, $Res Function(GroupEventKindFfi_QueuedIntentRefused) _then) = _$GroupEventKindFfi_QueuedIntentRefusedCopyWithImpl;
@useResult
$Res call({
 String intentIdHex, String intentKind, String reason, OversizedArtifactFfi? artifact, EventSizeClassFfi? sizeClass
});




}
/// @nodoc
class _$GroupEventKindFfi_QueuedIntentRefusedCopyWithImpl<$Res>
    implements $GroupEventKindFfi_QueuedIntentRefusedCopyWith<$Res> {
  _$GroupEventKindFfi_QueuedIntentRefusedCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_QueuedIntentRefused _self;
  final $Res Function(GroupEventKindFfi_QueuedIntentRefused) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? intentIdHex = null,Object? intentKind = null,Object? reason = null,Object? artifact = freezed,Object? sizeClass = freezed,}) {
  return _then(GroupEventKindFfi_QueuedIntentRefused(
intentIdHex: null == intentIdHex ? _self.intentIdHex : intentIdHex // ignore: cast_nullable_to_non_nullable
as String,intentKind: null == intentKind ? _self.intentKind : intentKind // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,artifact: freezed == artifact ? _self.artifact : artifact // ignore: cast_nullable_to_non_nullable
as OversizedArtifactFfi?,sizeClass: freezed == sizeClass ? _self.sizeClass : sizeClass // ignore: cast_nullable_to_non_nullable
as EventSizeClassFfi?,
  ));
}


}

/// @nodoc


class GroupEventKindFfi_GroupChangeNotDelivered extends GroupEventKindFfi {
  const GroupEventKindFfi_GroupChangeNotDelivered({required this.commitIdHex, required this.intentKind, required this.reason}): super._();
  

 final  String commitIdHex;
 final  String intentKind;
 final  String reason;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupEventKindFfi_GroupChangeNotDeliveredCopyWith<GroupEventKindFfi_GroupChangeNotDelivered> get copyWith => _$GroupEventKindFfi_GroupChangeNotDeliveredCopyWithImpl<GroupEventKindFfi_GroupChangeNotDelivered>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupEventKindFfi_GroupChangeNotDelivered&&(identical(other.commitIdHex, commitIdHex) || other.commitIdHex == commitIdHex)&&(identical(other.intentKind, intentKind) || other.intentKind == intentKind)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,commitIdHex,intentKind,reason);

@override
String toString() {
  return 'GroupEventKindFfi.groupChangeNotDelivered(commitIdHex: $commitIdHex, intentKind: $intentKind, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $GroupEventKindFfi_GroupChangeNotDeliveredCopyWith<$Res> implements $GroupEventKindFfiCopyWith<$Res> {
  factory $GroupEventKindFfi_GroupChangeNotDeliveredCopyWith(GroupEventKindFfi_GroupChangeNotDelivered value, $Res Function(GroupEventKindFfi_GroupChangeNotDelivered) _then) = _$GroupEventKindFfi_GroupChangeNotDeliveredCopyWithImpl;
@useResult
$Res call({
 String commitIdHex, String intentKind, String reason
});




}
/// @nodoc
class _$GroupEventKindFfi_GroupChangeNotDeliveredCopyWithImpl<$Res>
    implements $GroupEventKindFfi_GroupChangeNotDeliveredCopyWith<$Res> {
  _$GroupEventKindFfi_GroupChangeNotDeliveredCopyWithImpl(this._self, this._then);

  final GroupEventKindFfi_GroupChangeNotDelivered _self;
  final $Res Function(GroupEventKindFfi_GroupChangeNotDelivered) _then;

/// Create a copy of GroupEventKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? commitIdHex = null,Object? intentKind = null,Object? reason = null,}) {
  return _then(GroupEventKindFfi_GroupChangeNotDelivered(
commitIdHex: null == commitIdHex ? _self.commitIdHex : commitIdHex // ignore: cast_nullable_to_non_nullable
as String,intentKind: null == intentKind ? _self.intentKind : intentKind // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HistoryImportProvenanceFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryImportProvenanceFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HistoryImportProvenanceFfi()';
}


}

/// @nodoc
class $HistoryImportProvenanceFfiCopyWith<$Res>  {
$HistoryImportProvenanceFfiCopyWith(HistoryImportProvenanceFfi _, $Res Function(HistoryImportProvenanceFfi) __);
}


/// Adds pattern-matching-related methods to [HistoryImportProvenanceFfi].
extension HistoryImportProvenanceFfiPatterns on HistoryImportProvenanceFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HistoryImportProvenanceFfi_Device value)?  device,TResult Function( HistoryImportProvenanceFfi_Backup value)?  backup,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HistoryImportProvenanceFfi_Device() when device != null:
return device(_that);case HistoryImportProvenanceFfi_Backup() when backup != null:
return backup(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HistoryImportProvenanceFfi_Device value)  device,required TResult Function( HistoryImportProvenanceFfi_Backup value)  backup,}){
final _that = this;
switch (_that) {
case HistoryImportProvenanceFfi_Device():
return device(_that);case HistoryImportProvenanceFfi_Backup():
return backup(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HistoryImportProvenanceFfi_Device value)?  device,TResult? Function( HistoryImportProvenanceFfi_Backup value)?  backup,}){
final _that = this;
switch (_that) {
case HistoryImportProvenanceFfi_Device() when device != null:
return device(_that);case HistoryImportProvenanceFfi_Backup() when backup != null:
return backup(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String deviceSlotIdHex)?  device,TResult Function( BackupHistorySourceFfi source)?  backup,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HistoryImportProvenanceFfi_Device() when device != null:
return device(_that.deviceSlotIdHex);case HistoryImportProvenanceFfi_Backup() when backup != null:
return backup(_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String deviceSlotIdHex)  device,required TResult Function( BackupHistorySourceFfi source)  backup,}) {final _that = this;
switch (_that) {
case HistoryImportProvenanceFfi_Device():
return device(_that.deviceSlotIdHex);case HistoryImportProvenanceFfi_Backup():
return backup(_that.source);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String deviceSlotIdHex)?  device,TResult? Function( BackupHistorySourceFfi source)?  backup,}) {final _that = this;
switch (_that) {
case HistoryImportProvenanceFfi_Device() when device != null:
return device(_that.deviceSlotIdHex);case HistoryImportProvenanceFfi_Backup() when backup != null:
return backup(_that.source);case _:
  return null;

}
}

}

/// @nodoc


class HistoryImportProvenanceFfi_Device extends HistoryImportProvenanceFfi {
  const HistoryImportProvenanceFfi_Device({required this.deviceSlotIdHex}): super._();
  

 final  String deviceSlotIdHex;

/// Create a copy of HistoryImportProvenanceFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryImportProvenanceFfi_DeviceCopyWith<HistoryImportProvenanceFfi_Device> get copyWith => _$HistoryImportProvenanceFfi_DeviceCopyWithImpl<HistoryImportProvenanceFfi_Device>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryImportProvenanceFfi_Device&&(identical(other.deviceSlotIdHex, deviceSlotIdHex) || other.deviceSlotIdHex == deviceSlotIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,deviceSlotIdHex);

@override
String toString() {
  return 'HistoryImportProvenanceFfi.device(deviceSlotIdHex: $deviceSlotIdHex)';
}


}

/// @nodoc
abstract mixin class $HistoryImportProvenanceFfi_DeviceCopyWith<$Res> implements $HistoryImportProvenanceFfiCopyWith<$Res> {
  factory $HistoryImportProvenanceFfi_DeviceCopyWith(HistoryImportProvenanceFfi_Device value, $Res Function(HistoryImportProvenanceFfi_Device) _then) = _$HistoryImportProvenanceFfi_DeviceCopyWithImpl;
@useResult
$Res call({
 String deviceSlotIdHex
});




}
/// @nodoc
class _$HistoryImportProvenanceFfi_DeviceCopyWithImpl<$Res>
    implements $HistoryImportProvenanceFfi_DeviceCopyWith<$Res> {
  _$HistoryImportProvenanceFfi_DeviceCopyWithImpl(this._self, this._then);

  final HistoryImportProvenanceFfi_Device _self;
  final $Res Function(HistoryImportProvenanceFfi_Device) _then;

/// Create a copy of HistoryImportProvenanceFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? deviceSlotIdHex = null,}) {
  return _then(HistoryImportProvenanceFfi_Device(
deviceSlotIdHex: null == deviceSlotIdHex ? _self.deviceSlotIdHex : deviceSlotIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class HistoryImportProvenanceFfi_Backup extends HistoryImportProvenanceFfi {
  const HistoryImportProvenanceFfi_Backup({required this.source}): super._();
  

 final  BackupHistorySourceFfi source;

/// Create a copy of HistoryImportProvenanceFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryImportProvenanceFfi_BackupCopyWith<HistoryImportProvenanceFfi_Backup> get copyWith => _$HistoryImportProvenanceFfi_BackupCopyWithImpl<HistoryImportProvenanceFfi_Backup>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryImportProvenanceFfi_Backup&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode => Object.hash(runtimeType,source);

@override
String toString() {
  return 'HistoryImportProvenanceFfi.backup(source: $source)';
}


}

/// @nodoc
abstract mixin class $HistoryImportProvenanceFfi_BackupCopyWith<$Res> implements $HistoryImportProvenanceFfiCopyWith<$Res> {
  factory $HistoryImportProvenanceFfi_BackupCopyWith(HistoryImportProvenanceFfi_Backup value, $Res Function(HistoryImportProvenanceFfi_Backup) _then) = _$HistoryImportProvenanceFfi_BackupCopyWithImpl;
@useResult
$Res call({
 BackupHistorySourceFfi source
});




}
/// @nodoc
class _$HistoryImportProvenanceFfi_BackupCopyWithImpl<$Res>
    implements $HistoryImportProvenanceFfi_BackupCopyWith<$Res> {
  _$HistoryImportProvenanceFfi_BackupCopyWithImpl(this._self, this._then);

  final HistoryImportProvenanceFfi_Backup _self;
  final $Res Function(HistoryImportProvenanceFfi_Backup) _then;

/// Create a copy of HistoryImportProvenanceFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,}) {
  return _then(HistoryImportProvenanceFfi_Backup(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as BackupHistorySourceFfi,
  ));
}


}

/// @nodoc
mixin _$InviteDeliveryStateFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteDeliveryStateFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InviteDeliveryStateFfi()';
}


}

/// @nodoc
class $InviteDeliveryStateFfiCopyWith<$Res>  {
$InviteDeliveryStateFfiCopyWith(InviteDeliveryStateFfi _, $Res Function(InviteDeliveryStateFfi) __);
}


/// Adds pattern-matching-related methods to [InviteDeliveryStateFfi].
extension InviteDeliveryStateFfiPatterns on InviteDeliveryStateFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InviteDeliveryStateFfi_Waiting value)?  waiting,TResult Function( InviteDeliveryStateFfi_Sending value)?  sending,TResult Function( InviteDeliveryStateFfi_RelayAccepted value)?  relayAccepted,TResult Function( InviteDeliveryStateFfi_Undeliverable value)?  undeliverable,TResult Function( InviteDeliveryStateFfi_Cancelled value)?  cancelled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InviteDeliveryStateFfi_Waiting() when waiting != null:
return waiting(_that);case InviteDeliveryStateFfi_Sending() when sending != null:
return sending(_that);case InviteDeliveryStateFfi_RelayAccepted() when relayAccepted != null:
return relayAccepted(_that);case InviteDeliveryStateFfi_Undeliverable() when undeliverable != null:
return undeliverable(_that);case InviteDeliveryStateFfi_Cancelled() when cancelled != null:
return cancelled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InviteDeliveryStateFfi_Waiting value)  waiting,required TResult Function( InviteDeliveryStateFfi_Sending value)  sending,required TResult Function( InviteDeliveryStateFfi_RelayAccepted value)  relayAccepted,required TResult Function( InviteDeliveryStateFfi_Undeliverable value)  undeliverable,required TResult Function( InviteDeliveryStateFfi_Cancelled value)  cancelled,}){
final _that = this;
switch (_that) {
case InviteDeliveryStateFfi_Waiting():
return waiting(_that);case InviteDeliveryStateFfi_Sending():
return sending(_that);case InviteDeliveryStateFfi_RelayAccepted():
return relayAccepted(_that);case InviteDeliveryStateFfi_Undeliverable():
return undeliverable(_that);case InviteDeliveryStateFfi_Cancelled():
return cancelled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InviteDeliveryStateFfi_Waiting value)?  waiting,TResult? Function( InviteDeliveryStateFfi_Sending value)?  sending,TResult? Function( InviteDeliveryStateFfi_RelayAccepted value)?  relayAccepted,TResult? Function( InviteDeliveryStateFfi_Undeliverable value)?  undeliverable,TResult? Function( InviteDeliveryStateFfi_Cancelled value)?  cancelled,}){
final _that = this;
switch (_that) {
case InviteDeliveryStateFfi_Waiting() when waiting != null:
return waiting(_that);case InviteDeliveryStateFfi_Sending() when sending != null:
return sending(_that);case InviteDeliveryStateFfi_RelayAccepted() when relayAccepted != null:
return relayAccepted(_that);case InviteDeliveryStateFfi_Undeliverable() when undeliverable != null:
return undeliverable(_that);case InviteDeliveryStateFfi_Cancelled() when cancelled != null:
return cancelled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  waiting,TResult Function( InviteDeliveryProblemFfi? lastProblem)?  sending,TResult Function()?  relayAccepted,TResult Function( InviteDeliveryProblemFfi cause)?  undeliverable,TResult Function( InviteCancelReasonFfi reason)?  cancelled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InviteDeliveryStateFfi_Waiting() when waiting != null:
return waiting();case InviteDeliveryStateFfi_Sending() when sending != null:
return sending(_that.lastProblem);case InviteDeliveryStateFfi_RelayAccepted() when relayAccepted != null:
return relayAccepted();case InviteDeliveryStateFfi_Undeliverable() when undeliverable != null:
return undeliverable(_that.cause);case InviteDeliveryStateFfi_Cancelled() when cancelled != null:
return cancelled(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  waiting,required TResult Function( InviteDeliveryProblemFfi? lastProblem)  sending,required TResult Function()  relayAccepted,required TResult Function( InviteDeliveryProblemFfi cause)  undeliverable,required TResult Function( InviteCancelReasonFfi reason)  cancelled,}) {final _that = this;
switch (_that) {
case InviteDeliveryStateFfi_Waiting():
return waiting();case InviteDeliveryStateFfi_Sending():
return sending(_that.lastProblem);case InviteDeliveryStateFfi_RelayAccepted():
return relayAccepted();case InviteDeliveryStateFfi_Undeliverable():
return undeliverable(_that.cause);case InviteDeliveryStateFfi_Cancelled():
return cancelled(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  waiting,TResult? Function( InviteDeliveryProblemFfi? lastProblem)?  sending,TResult? Function()?  relayAccepted,TResult? Function( InviteDeliveryProblemFfi cause)?  undeliverable,TResult? Function( InviteCancelReasonFfi reason)?  cancelled,}) {final _that = this;
switch (_that) {
case InviteDeliveryStateFfi_Waiting() when waiting != null:
return waiting();case InviteDeliveryStateFfi_Sending() when sending != null:
return sending(_that.lastProblem);case InviteDeliveryStateFfi_RelayAccepted() when relayAccepted != null:
return relayAccepted();case InviteDeliveryStateFfi_Undeliverable() when undeliverable != null:
return undeliverable(_that.cause);case InviteDeliveryStateFfi_Cancelled() when cancelled != null:
return cancelled(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class InviteDeliveryStateFfi_Waiting extends InviteDeliveryStateFfi {
  const InviteDeliveryStateFfi_Waiting(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteDeliveryStateFfi_Waiting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InviteDeliveryStateFfi.waiting()';
}


}




/// @nodoc


class InviteDeliveryStateFfi_Sending extends InviteDeliveryStateFfi {
  const InviteDeliveryStateFfi_Sending({this.lastProblem}): super._();
  

 final  InviteDeliveryProblemFfi? lastProblem;

/// Create a copy of InviteDeliveryStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteDeliveryStateFfi_SendingCopyWith<InviteDeliveryStateFfi_Sending> get copyWith => _$InviteDeliveryStateFfi_SendingCopyWithImpl<InviteDeliveryStateFfi_Sending>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteDeliveryStateFfi_Sending&&(identical(other.lastProblem, lastProblem) || other.lastProblem == lastProblem));
}


@override
int get hashCode => Object.hash(runtimeType,lastProblem);

@override
String toString() {
  return 'InviteDeliveryStateFfi.sending(lastProblem: $lastProblem)';
}


}

/// @nodoc
abstract mixin class $InviteDeliveryStateFfi_SendingCopyWith<$Res> implements $InviteDeliveryStateFfiCopyWith<$Res> {
  factory $InviteDeliveryStateFfi_SendingCopyWith(InviteDeliveryStateFfi_Sending value, $Res Function(InviteDeliveryStateFfi_Sending) _then) = _$InviteDeliveryStateFfi_SendingCopyWithImpl;
@useResult
$Res call({
 InviteDeliveryProblemFfi? lastProblem
});




}
/// @nodoc
class _$InviteDeliveryStateFfi_SendingCopyWithImpl<$Res>
    implements $InviteDeliveryStateFfi_SendingCopyWith<$Res> {
  _$InviteDeliveryStateFfi_SendingCopyWithImpl(this._self, this._then);

  final InviteDeliveryStateFfi_Sending _self;
  final $Res Function(InviteDeliveryStateFfi_Sending) _then;

/// Create a copy of InviteDeliveryStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lastProblem = freezed,}) {
  return _then(InviteDeliveryStateFfi_Sending(
lastProblem: freezed == lastProblem ? _self.lastProblem : lastProblem // ignore: cast_nullable_to_non_nullable
as InviteDeliveryProblemFfi?,
  ));
}


}

/// @nodoc


class InviteDeliveryStateFfi_RelayAccepted extends InviteDeliveryStateFfi {
  const InviteDeliveryStateFfi_RelayAccepted(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteDeliveryStateFfi_RelayAccepted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'InviteDeliveryStateFfi.relayAccepted()';
}


}




/// @nodoc


class InviteDeliveryStateFfi_Undeliverable extends InviteDeliveryStateFfi {
  const InviteDeliveryStateFfi_Undeliverable({required this.cause}): super._();
  

 final  InviteDeliveryProblemFfi cause;

/// Create a copy of InviteDeliveryStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteDeliveryStateFfi_UndeliverableCopyWith<InviteDeliveryStateFfi_Undeliverable> get copyWith => _$InviteDeliveryStateFfi_UndeliverableCopyWithImpl<InviteDeliveryStateFfi_Undeliverable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteDeliveryStateFfi_Undeliverable&&(identical(other.cause, cause) || other.cause == cause));
}


@override
int get hashCode => Object.hash(runtimeType,cause);

@override
String toString() {
  return 'InviteDeliveryStateFfi.undeliverable(cause: $cause)';
}


}

/// @nodoc
abstract mixin class $InviteDeliveryStateFfi_UndeliverableCopyWith<$Res> implements $InviteDeliveryStateFfiCopyWith<$Res> {
  factory $InviteDeliveryStateFfi_UndeliverableCopyWith(InviteDeliveryStateFfi_Undeliverable value, $Res Function(InviteDeliveryStateFfi_Undeliverable) _then) = _$InviteDeliveryStateFfi_UndeliverableCopyWithImpl;
@useResult
$Res call({
 InviteDeliveryProblemFfi cause
});




}
/// @nodoc
class _$InviteDeliveryStateFfi_UndeliverableCopyWithImpl<$Res>
    implements $InviteDeliveryStateFfi_UndeliverableCopyWith<$Res> {
  _$InviteDeliveryStateFfi_UndeliverableCopyWithImpl(this._self, this._then);

  final InviteDeliveryStateFfi_Undeliverable _self;
  final $Res Function(InviteDeliveryStateFfi_Undeliverable) _then;

/// Create a copy of InviteDeliveryStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cause = null,}) {
  return _then(InviteDeliveryStateFfi_Undeliverable(
cause: null == cause ? _self.cause : cause // ignore: cast_nullable_to_non_nullable
as InviteDeliveryProblemFfi,
  ));
}


}

/// @nodoc


class InviteDeliveryStateFfi_Cancelled extends InviteDeliveryStateFfi {
  const InviteDeliveryStateFfi_Cancelled({required this.reason}): super._();
  

 final  InviteCancelReasonFfi reason;

/// Create a copy of InviteDeliveryStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteDeliveryStateFfi_CancelledCopyWith<InviteDeliveryStateFfi_Cancelled> get copyWith => _$InviteDeliveryStateFfi_CancelledCopyWithImpl<InviteDeliveryStateFfi_Cancelled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteDeliveryStateFfi_Cancelled&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'InviteDeliveryStateFfi.cancelled(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $InviteDeliveryStateFfi_CancelledCopyWith<$Res> implements $InviteDeliveryStateFfiCopyWith<$Res> {
  factory $InviteDeliveryStateFfi_CancelledCopyWith(InviteDeliveryStateFfi_Cancelled value, $Res Function(InviteDeliveryStateFfi_Cancelled) _then) = _$InviteDeliveryStateFfi_CancelledCopyWithImpl;
@useResult
$Res call({
 InviteCancelReasonFfi reason
});




}
/// @nodoc
class _$InviteDeliveryStateFfi_CancelledCopyWithImpl<$Res>
    implements $InviteDeliveryStateFfi_CancelledCopyWith<$Res> {
  _$InviteDeliveryStateFfi_CancelledCopyWithImpl(this._self, this._then);

  final InviteDeliveryStateFfi_Cancelled _self;
  final $Res Function(InviteDeliveryStateFfi_Cancelled) _then;

/// Create a copy of InviteDeliveryStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(InviteDeliveryStateFfi_Cancelled(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as InviteCancelReasonFfi,
  ));
}


}

/// @nodoc
mixin _$LocalSendStatusFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalSendStatusFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocalSendStatusFfi()';
}


}

/// @nodoc
class $LocalSendStatusFfiCopyWith<$Res>  {
$LocalSendStatusFfiCopyWith(LocalSendStatusFfi _, $Res Function(LocalSendStatusFfi) __);
}


/// Adds pattern-matching-related methods to [LocalSendStatusFfi].
extension LocalSendStatusFfiPatterns on LocalSendStatusFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LocalSendStatusFfi_Queued value)?  queued,TResult Function( LocalSendStatusFfi_EngineOwned value)?  engineOwned,TResult Function( LocalSendStatusFfi_Completed value)?  completed,TResult Function( LocalSendStatusFfi_Rejected value)?  rejected,TResult Function( LocalSendStatusFfi_RefusedNewMembers value)?  refusedNewMembers,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LocalSendStatusFfi_Queued() when queued != null:
return queued(_that);case LocalSendStatusFfi_EngineOwned() when engineOwned != null:
return engineOwned(_that);case LocalSendStatusFfi_Completed() when completed != null:
return completed(_that);case LocalSendStatusFfi_Rejected() when rejected != null:
return rejected(_that);case LocalSendStatusFfi_RefusedNewMembers() when refusedNewMembers != null:
return refusedNewMembers(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LocalSendStatusFfi_Queued value)  queued,required TResult Function( LocalSendStatusFfi_EngineOwned value)  engineOwned,required TResult Function( LocalSendStatusFfi_Completed value)  completed,required TResult Function( LocalSendStatusFfi_Rejected value)  rejected,required TResult Function( LocalSendStatusFfi_RefusedNewMembers value)  refusedNewMembers,}){
final _that = this;
switch (_that) {
case LocalSendStatusFfi_Queued():
return queued(_that);case LocalSendStatusFfi_EngineOwned():
return engineOwned(_that);case LocalSendStatusFfi_Completed():
return completed(_that);case LocalSendStatusFfi_Rejected():
return rejected(_that);case LocalSendStatusFfi_RefusedNewMembers():
return refusedNewMembers(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LocalSendStatusFfi_Queued value)?  queued,TResult? Function( LocalSendStatusFfi_EngineOwned value)?  engineOwned,TResult? Function( LocalSendStatusFfi_Completed value)?  completed,TResult? Function( LocalSendStatusFfi_Rejected value)?  rejected,TResult? Function( LocalSendStatusFfi_RefusedNewMembers value)?  refusedNewMembers,}){
final _that = this;
switch (_that) {
case LocalSendStatusFfi_Queued() when queued != null:
return queued(_that);case LocalSendStatusFfi_EngineOwned() when engineOwned != null:
return engineOwned(_that);case LocalSendStatusFfi_Completed() when completed != null:
return completed(_that);case LocalSendStatusFfi_Rejected() when rejected != null:
return rejected(_that);case LocalSendStatusFfi_RefusedNewMembers() when refusedNewMembers != null:
return refusedNewMembers(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String messageIdHex)?  queued,TResult Function( String messageIdHex)?  engineOwned,TResult Function( SendSummaryFfi summary)?  completed,TResult Function()?  rejected,TResult Function()?  refusedNewMembers,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LocalSendStatusFfi_Queued() when queued != null:
return queued(_that.messageIdHex);case LocalSendStatusFfi_EngineOwned() when engineOwned != null:
return engineOwned(_that.messageIdHex);case LocalSendStatusFfi_Completed() when completed != null:
return completed(_that.summary);case LocalSendStatusFfi_Rejected() when rejected != null:
return rejected();case LocalSendStatusFfi_RefusedNewMembers() when refusedNewMembers != null:
return refusedNewMembers();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String messageIdHex)  queued,required TResult Function( String messageIdHex)  engineOwned,required TResult Function( SendSummaryFfi summary)  completed,required TResult Function()  rejected,required TResult Function()  refusedNewMembers,}) {final _that = this;
switch (_that) {
case LocalSendStatusFfi_Queued():
return queued(_that.messageIdHex);case LocalSendStatusFfi_EngineOwned():
return engineOwned(_that.messageIdHex);case LocalSendStatusFfi_Completed():
return completed(_that.summary);case LocalSendStatusFfi_Rejected():
return rejected();case LocalSendStatusFfi_RefusedNewMembers():
return refusedNewMembers();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String messageIdHex)?  queued,TResult? Function( String messageIdHex)?  engineOwned,TResult? Function( SendSummaryFfi summary)?  completed,TResult? Function()?  rejected,TResult? Function()?  refusedNewMembers,}) {final _that = this;
switch (_that) {
case LocalSendStatusFfi_Queued() when queued != null:
return queued(_that.messageIdHex);case LocalSendStatusFfi_EngineOwned() when engineOwned != null:
return engineOwned(_that.messageIdHex);case LocalSendStatusFfi_Completed() when completed != null:
return completed(_that.summary);case LocalSendStatusFfi_Rejected() when rejected != null:
return rejected();case LocalSendStatusFfi_RefusedNewMembers() when refusedNewMembers != null:
return refusedNewMembers();case _:
  return null;

}
}

}

/// @nodoc


class LocalSendStatusFfi_Queued extends LocalSendStatusFfi {
  const LocalSendStatusFfi_Queued({required this.messageIdHex}): super._();
  

 final  String messageIdHex;

/// Create a copy of LocalSendStatusFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalSendStatusFfi_QueuedCopyWith<LocalSendStatusFfi_Queued> get copyWith => _$LocalSendStatusFfi_QueuedCopyWithImpl<LocalSendStatusFfi_Queued>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalSendStatusFfi_Queued&&(identical(other.messageIdHex, messageIdHex) || other.messageIdHex == messageIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,messageIdHex);

@override
String toString() {
  return 'LocalSendStatusFfi.queued(messageIdHex: $messageIdHex)';
}


}

/// @nodoc
abstract mixin class $LocalSendStatusFfi_QueuedCopyWith<$Res> implements $LocalSendStatusFfiCopyWith<$Res> {
  factory $LocalSendStatusFfi_QueuedCopyWith(LocalSendStatusFfi_Queued value, $Res Function(LocalSendStatusFfi_Queued) _then) = _$LocalSendStatusFfi_QueuedCopyWithImpl;
@useResult
$Res call({
 String messageIdHex
});




}
/// @nodoc
class _$LocalSendStatusFfi_QueuedCopyWithImpl<$Res>
    implements $LocalSendStatusFfi_QueuedCopyWith<$Res> {
  _$LocalSendStatusFfi_QueuedCopyWithImpl(this._self, this._then);

  final LocalSendStatusFfi_Queued _self;
  final $Res Function(LocalSendStatusFfi_Queued) _then;

/// Create a copy of LocalSendStatusFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageIdHex = null,}) {
  return _then(LocalSendStatusFfi_Queued(
messageIdHex: null == messageIdHex ? _self.messageIdHex : messageIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LocalSendStatusFfi_EngineOwned extends LocalSendStatusFfi {
  const LocalSendStatusFfi_EngineOwned({required this.messageIdHex}): super._();
  

 final  String messageIdHex;

/// Create a copy of LocalSendStatusFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalSendStatusFfi_EngineOwnedCopyWith<LocalSendStatusFfi_EngineOwned> get copyWith => _$LocalSendStatusFfi_EngineOwnedCopyWithImpl<LocalSendStatusFfi_EngineOwned>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalSendStatusFfi_EngineOwned&&(identical(other.messageIdHex, messageIdHex) || other.messageIdHex == messageIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,messageIdHex);

@override
String toString() {
  return 'LocalSendStatusFfi.engineOwned(messageIdHex: $messageIdHex)';
}


}

/// @nodoc
abstract mixin class $LocalSendStatusFfi_EngineOwnedCopyWith<$Res> implements $LocalSendStatusFfiCopyWith<$Res> {
  factory $LocalSendStatusFfi_EngineOwnedCopyWith(LocalSendStatusFfi_EngineOwned value, $Res Function(LocalSendStatusFfi_EngineOwned) _then) = _$LocalSendStatusFfi_EngineOwnedCopyWithImpl;
@useResult
$Res call({
 String messageIdHex
});




}
/// @nodoc
class _$LocalSendStatusFfi_EngineOwnedCopyWithImpl<$Res>
    implements $LocalSendStatusFfi_EngineOwnedCopyWith<$Res> {
  _$LocalSendStatusFfi_EngineOwnedCopyWithImpl(this._self, this._then);

  final LocalSendStatusFfi_EngineOwned _self;
  final $Res Function(LocalSendStatusFfi_EngineOwned) _then;

/// Create a copy of LocalSendStatusFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageIdHex = null,}) {
  return _then(LocalSendStatusFfi_EngineOwned(
messageIdHex: null == messageIdHex ? _self.messageIdHex : messageIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LocalSendStatusFfi_Completed extends LocalSendStatusFfi {
  const LocalSendStatusFfi_Completed({required this.summary}): super._();
  

 final  SendSummaryFfi summary;

/// Create a copy of LocalSendStatusFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalSendStatusFfi_CompletedCopyWith<LocalSendStatusFfi_Completed> get copyWith => _$LocalSendStatusFfi_CompletedCopyWithImpl<LocalSendStatusFfi_Completed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalSendStatusFfi_Completed&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode => Object.hash(runtimeType,summary);

@override
String toString() {
  return 'LocalSendStatusFfi.completed(summary: $summary)';
}


}

/// @nodoc
abstract mixin class $LocalSendStatusFfi_CompletedCopyWith<$Res> implements $LocalSendStatusFfiCopyWith<$Res> {
  factory $LocalSendStatusFfi_CompletedCopyWith(LocalSendStatusFfi_Completed value, $Res Function(LocalSendStatusFfi_Completed) _then) = _$LocalSendStatusFfi_CompletedCopyWithImpl;
@useResult
$Res call({
 SendSummaryFfi summary
});




}
/// @nodoc
class _$LocalSendStatusFfi_CompletedCopyWithImpl<$Res>
    implements $LocalSendStatusFfi_CompletedCopyWith<$Res> {
  _$LocalSendStatusFfi_CompletedCopyWithImpl(this._self, this._then);

  final LocalSendStatusFfi_Completed _self;
  final $Res Function(LocalSendStatusFfi_Completed) _then;

/// Create a copy of LocalSendStatusFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? summary = null,}) {
  return _then(LocalSendStatusFfi_Completed(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as SendSummaryFfi,
  ));
}


}

/// @nodoc


class LocalSendStatusFfi_Rejected extends LocalSendStatusFfi {
  const LocalSendStatusFfi_Rejected(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalSendStatusFfi_Rejected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocalSendStatusFfi.rejected()';
}


}




/// @nodoc


class LocalSendStatusFfi_RefusedNewMembers extends LocalSendStatusFfi {
  const LocalSendStatusFfi_RefusedNewMembers(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalSendStatusFfi_RefusedNewMembers);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocalSendStatusFfi.refusedNewMembers()';
}


}




/// @nodoc
mixin _$MarkdownBlockFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownBlockFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarkdownBlockFfi()';
}


}

/// @nodoc
class $MarkdownBlockFfiCopyWith<$Res>  {
$MarkdownBlockFfiCopyWith(MarkdownBlockFfi _, $Res Function(MarkdownBlockFfi) __);
}


/// Adds pattern-matching-related methods to [MarkdownBlockFfi].
extension MarkdownBlockFfiPatterns on MarkdownBlockFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarkdownBlockFfi_Paragraph value)?  paragraph,TResult Function( MarkdownBlockFfi_Heading value)?  heading,TResult Function( MarkdownBlockFfi_ThematicBreak value)?  thematicBreak,TResult Function( MarkdownBlockFfi_CodeBlock value)?  codeBlock,TResult Function( MarkdownBlockFfi_BlockQuote value)?  blockQuote,TResult Function( MarkdownBlockFfi_ListBlock value)?  listBlock,TResult Function( MarkdownBlockFfi_Table value)?  table,TResult Function( MarkdownBlockFfi_MathBlock value)?  mathBlock,TResult Function( MarkdownBlockFfi_Details value)?  details,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarkdownBlockFfi_Paragraph() when paragraph != null:
return paragraph(_that);case MarkdownBlockFfi_Heading() when heading != null:
return heading(_that);case MarkdownBlockFfi_ThematicBreak() when thematicBreak != null:
return thematicBreak(_that);case MarkdownBlockFfi_CodeBlock() when codeBlock != null:
return codeBlock(_that);case MarkdownBlockFfi_BlockQuote() when blockQuote != null:
return blockQuote(_that);case MarkdownBlockFfi_ListBlock() when listBlock != null:
return listBlock(_that);case MarkdownBlockFfi_Table() when table != null:
return table(_that);case MarkdownBlockFfi_MathBlock() when mathBlock != null:
return mathBlock(_that);case MarkdownBlockFfi_Details() when details != null:
return details(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarkdownBlockFfi_Paragraph value)  paragraph,required TResult Function( MarkdownBlockFfi_Heading value)  heading,required TResult Function( MarkdownBlockFfi_ThematicBreak value)  thematicBreak,required TResult Function( MarkdownBlockFfi_CodeBlock value)  codeBlock,required TResult Function( MarkdownBlockFfi_BlockQuote value)  blockQuote,required TResult Function( MarkdownBlockFfi_ListBlock value)  listBlock,required TResult Function( MarkdownBlockFfi_Table value)  table,required TResult Function( MarkdownBlockFfi_MathBlock value)  mathBlock,required TResult Function( MarkdownBlockFfi_Details value)  details,}){
final _that = this;
switch (_that) {
case MarkdownBlockFfi_Paragraph():
return paragraph(_that);case MarkdownBlockFfi_Heading():
return heading(_that);case MarkdownBlockFfi_ThematicBreak():
return thematicBreak(_that);case MarkdownBlockFfi_CodeBlock():
return codeBlock(_that);case MarkdownBlockFfi_BlockQuote():
return blockQuote(_that);case MarkdownBlockFfi_ListBlock():
return listBlock(_that);case MarkdownBlockFfi_Table():
return table(_that);case MarkdownBlockFfi_MathBlock():
return mathBlock(_that);case MarkdownBlockFfi_Details():
return details(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarkdownBlockFfi_Paragraph value)?  paragraph,TResult? Function( MarkdownBlockFfi_Heading value)?  heading,TResult? Function( MarkdownBlockFfi_ThematicBreak value)?  thematicBreak,TResult? Function( MarkdownBlockFfi_CodeBlock value)?  codeBlock,TResult? Function( MarkdownBlockFfi_BlockQuote value)?  blockQuote,TResult? Function( MarkdownBlockFfi_ListBlock value)?  listBlock,TResult? Function( MarkdownBlockFfi_Table value)?  table,TResult? Function( MarkdownBlockFfi_MathBlock value)?  mathBlock,TResult? Function( MarkdownBlockFfi_Details value)?  details,}){
final _that = this;
switch (_that) {
case MarkdownBlockFfi_Paragraph() when paragraph != null:
return paragraph(_that);case MarkdownBlockFfi_Heading() when heading != null:
return heading(_that);case MarkdownBlockFfi_ThematicBreak() when thematicBreak != null:
return thematicBreak(_that);case MarkdownBlockFfi_CodeBlock() when codeBlock != null:
return codeBlock(_that);case MarkdownBlockFfi_BlockQuote() when blockQuote != null:
return blockQuote(_that);case MarkdownBlockFfi_ListBlock() when listBlock != null:
return listBlock(_that);case MarkdownBlockFfi_Table() when table != null:
return table(_that);case MarkdownBlockFfi_MathBlock() when mathBlock != null:
return mathBlock(_that);case MarkdownBlockFfi_Details() when details != null:
return details(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<MarkdownInlineFfi> inlines)?  paragraph,TResult Function( int level,  List<MarkdownInlineFfi> inlines)?  heading,TResult Function()?  thematicBreak,TResult Function( MarkdownCodeBlockKindFfi kind,  String info,  String content)?  codeBlock,TResult Function( List<MarkdownBlockFfi> blocks,  Uint8List blankLinesBefore)?  blockQuote,TResult Function( MarkdownListKindFfi kind,  bool tight,  List<MarkdownListItemFfi> items)?  listBlock,TResult Function( List<MarkdownAlignmentFfi> alignments,  List<MarkdownTableCellFfi> header,  List<List<MarkdownTableCellFfi>> rows)?  table,TResult Function( String content)?  mathBlock,TResult Function( List<MarkdownInlineFfi> summary,  bool open,  List<MarkdownBlockFfi> body,  Uint8List blankLinesBefore)?  details,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarkdownBlockFfi_Paragraph() when paragraph != null:
return paragraph(_that.inlines);case MarkdownBlockFfi_Heading() when heading != null:
return heading(_that.level,_that.inlines);case MarkdownBlockFfi_ThematicBreak() when thematicBreak != null:
return thematicBreak();case MarkdownBlockFfi_CodeBlock() when codeBlock != null:
return codeBlock(_that.kind,_that.info,_that.content);case MarkdownBlockFfi_BlockQuote() when blockQuote != null:
return blockQuote(_that.blocks,_that.blankLinesBefore);case MarkdownBlockFfi_ListBlock() when listBlock != null:
return listBlock(_that.kind,_that.tight,_that.items);case MarkdownBlockFfi_Table() when table != null:
return table(_that.alignments,_that.header,_that.rows);case MarkdownBlockFfi_MathBlock() when mathBlock != null:
return mathBlock(_that.content);case MarkdownBlockFfi_Details() when details != null:
return details(_that.summary,_that.open,_that.body,_that.blankLinesBefore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<MarkdownInlineFfi> inlines)  paragraph,required TResult Function( int level,  List<MarkdownInlineFfi> inlines)  heading,required TResult Function()  thematicBreak,required TResult Function( MarkdownCodeBlockKindFfi kind,  String info,  String content)  codeBlock,required TResult Function( List<MarkdownBlockFfi> blocks,  Uint8List blankLinesBefore)  blockQuote,required TResult Function( MarkdownListKindFfi kind,  bool tight,  List<MarkdownListItemFfi> items)  listBlock,required TResult Function( List<MarkdownAlignmentFfi> alignments,  List<MarkdownTableCellFfi> header,  List<List<MarkdownTableCellFfi>> rows)  table,required TResult Function( String content)  mathBlock,required TResult Function( List<MarkdownInlineFfi> summary,  bool open,  List<MarkdownBlockFfi> body,  Uint8List blankLinesBefore)  details,}) {final _that = this;
switch (_that) {
case MarkdownBlockFfi_Paragraph():
return paragraph(_that.inlines);case MarkdownBlockFfi_Heading():
return heading(_that.level,_that.inlines);case MarkdownBlockFfi_ThematicBreak():
return thematicBreak();case MarkdownBlockFfi_CodeBlock():
return codeBlock(_that.kind,_that.info,_that.content);case MarkdownBlockFfi_BlockQuote():
return blockQuote(_that.blocks,_that.blankLinesBefore);case MarkdownBlockFfi_ListBlock():
return listBlock(_that.kind,_that.tight,_that.items);case MarkdownBlockFfi_Table():
return table(_that.alignments,_that.header,_that.rows);case MarkdownBlockFfi_MathBlock():
return mathBlock(_that.content);case MarkdownBlockFfi_Details():
return details(_that.summary,_that.open,_that.body,_that.blankLinesBefore);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<MarkdownInlineFfi> inlines)?  paragraph,TResult? Function( int level,  List<MarkdownInlineFfi> inlines)?  heading,TResult? Function()?  thematicBreak,TResult? Function( MarkdownCodeBlockKindFfi kind,  String info,  String content)?  codeBlock,TResult? Function( List<MarkdownBlockFfi> blocks,  Uint8List blankLinesBefore)?  blockQuote,TResult? Function( MarkdownListKindFfi kind,  bool tight,  List<MarkdownListItemFfi> items)?  listBlock,TResult? Function( List<MarkdownAlignmentFfi> alignments,  List<MarkdownTableCellFfi> header,  List<List<MarkdownTableCellFfi>> rows)?  table,TResult? Function( String content)?  mathBlock,TResult? Function( List<MarkdownInlineFfi> summary,  bool open,  List<MarkdownBlockFfi> body,  Uint8List blankLinesBefore)?  details,}) {final _that = this;
switch (_that) {
case MarkdownBlockFfi_Paragraph() when paragraph != null:
return paragraph(_that.inlines);case MarkdownBlockFfi_Heading() when heading != null:
return heading(_that.level,_that.inlines);case MarkdownBlockFfi_ThematicBreak() when thematicBreak != null:
return thematicBreak();case MarkdownBlockFfi_CodeBlock() when codeBlock != null:
return codeBlock(_that.kind,_that.info,_that.content);case MarkdownBlockFfi_BlockQuote() when blockQuote != null:
return blockQuote(_that.blocks,_that.blankLinesBefore);case MarkdownBlockFfi_ListBlock() when listBlock != null:
return listBlock(_that.kind,_that.tight,_that.items);case MarkdownBlockFfi_Table() when table != null:
return table(_that.alignments,_that.header,_that.rows);case MarkdownBlockFfi_MathBlock() when mathBlock != null:
return mathBlock(_that.content);case MarkdownBlockFfi_Details() when details != null:
return details(_that.summary,_that.open,_that.body,_that.blankLinesBefore);case _:
  return null;

}
}

}

/// @nodoc


class MarkdownBlockFfi_Paragraph extends MarkdownBlockFfi {
  const MarkdownBlockFfi_Paragraph({required final  List<MarkdownInlineFfi> inlines}): _inlines = inlines,super._();
  

 final  List<MarkdownInlineFfi> _inlines;
 List<MarkdownInlineFfi> get inlines {
  if (_inlines is EqualUnmodifiableListView) return _inlines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inlines);
}


/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownBlockFfi_ParagraphCopyWith<MarkdownBlockFfi_Paragraph> get copyWith => _$MarkdownBlockFfi_ParagraphCopyWithImpl<MarkdownBlockFfi_Paragraph>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownBlockFfi_Paragraph&&const DeepCollectionEquality().equals(other._inlines, _inlines));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_inlines));

@override
String toString() {
  return 'MarkdownBlockFfi.paragraph(inlines: $inlines)';
}


}

/// @nodoc
abstract mixin class $MarkdownBlockFfi_ParagraphCopyWith<$Res> implements $MarkdownBlockFfiCopyWith<$Res> {
  factory $MarkdownBlockFfi_ParagraphCopyWith(MarkdownBlockFfi_Paragraph value, $Res Function(MarkdownBlockFfi_Paragraph) _then) = _$MarkdownBlockFfi_ParagraphCopyWithImpl;
@useResult
$Res call({
 List<MarkdownInlineFfi> inlines
});




}
/// @nodoc
class _$MarkdownBlockFfi_ParagraphCopyWithImpl<$Res>
    implements $MarkdownBlockFfi_ParagraphCopyWith<$Res> {
  _$MarkdownBlockFfi_ParagraphCopyWithImpl(this._self, this._then);

  final MarkdownBlockFfi_Paragraph _self;
  final $Res Function(MarkdownBlockFfi_Paragraph) _then;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? inlines = null,}) {
  return _then(MarkdownBlockFfi_Paragraph(
inlines: null == inlines ? _self._inlines : inlines // ignore: cast_nullable_to_non_nullable
as List<MarkdownInlineFfi>,
  ));
}


}

/// @nodoc


class MarkdownBlockFfi_Heading extends MarkdownBlockFfi {
  const MarkdownBlockFfi_Heading({required this.level, required final  List<MarkdownInlineFfi> inlines}): _inlines = inlines,super._();
  

 final  int level;
 final  List<MarkdownInlineFfi> _inlines;
 List<MarkdownInlineFfi> get inlines {
  if (_inlines is EqualUnmodifiableListView) return _inlines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inlines);
}


/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownBlockFfi_HeadingCopyWith<MarkdownBlockFfi_Heading> get copyWith => _$MarkdownBlockFfi_HeadingCopyWithImpl<MarkdownBlockFfi_Heading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownBlockFfi_Heading&&(identical(other.level, level) || other.level == level)&&const DeepCollectionEquality().equals(other._inlines, _inlines));
}


@override
int get hashCode => Object.hash(runtimeType,level,const DeepCollectionEquality().hash(_inlines));

@override
String toString() {
  return 'MarkdownBlockFfi.heading(level: $level, inlines: $inlines)';
}


}

/// @nodoc
abstract mixin class $MarkdownBlockFfi_HeadingCopyWith<$Res> implements $MarkdownBlockFfiCopyWith<$Res> {
  factory $MarkdownBlockFfi_HeadingCopyWith(MarkdownBlockFfi_Heading value, $Res Function(MarkdownBlockFfi_Heading) _then) = _$MarkdownBlockFfi_HeadingCopyWithImpl;
@useResult
$Res call({
 int level, List<MarkdownInlineFfi> inlines
});




}
/// @nodoc
class _$MarkdownBlockFfi_HeadingCopyWithImpl<$Res>
    implements $MarkdownBlockFfi_HeadingCopyWith<$Res> {
  _$MarkdownBlockFfi_HeadingCopyWithImpl(this._self, this._then);

  final MarkdownBlockFfi_Heading _self;
  final $Res Function(MarkdownBlockFfi_Heading) _then;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? level = null,Object? inlines = null,}) {
  return _then(MarkdownBlockFfi_Heading(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,inlines: null == inlines ? _self._inlines : inlines // ignore: cast_nullable_to_non_nullable
as List<MarkdownInlineFfi>,
  ));
}


}

/// @nodoc


class MarkdownBlockFfi_ThematicBreak extends MarkdownBlockFfi {
  const MarkdownBlockFfi_ThematicBreak(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownBlockFfi_ThematicBreak);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarkdownBlockFfi.thematicBreak()';
}


}




/// @nodoc


class MarkdownBlockFfi_CodeBlock extends MarkdownBlockFfi {
  const MarkdownBlockFfi_CodeBlock({required this.kind, required this.info, required this.content}): super._();
  

 final  MarkdownCodeBlockKindFfi kind;
 final  String info;
 final  String content;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownBlockFfi_CodeBlockCopyWith<MarkdownBlockFfi_CodeBlock> get copyWith => _$MarkdownBlockFfi_CodeBlockCopyWithImpl<MarkdownBlockFfi_CodeBlock>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownBlockFfi_CodeBlock&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.info, info) || other.info == info)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,kind,info,content);

@override
String toString() {
  return 'MarkdownBlockFfi.codeBlock(kind: $kind, info: $info, content: $content)';
}


}

/// @nodoc
abstract mixin class $MarkdownBlockFfi_CodeBlockCopyWith<$Res> implements $MarkdownBlockFfiCopyWith<$Res> {
  factory $MarkdownBlockFfi_CodeBlockCopyWith(MarkdownBlockFfi_CodeBlock value, $Res Function(MarkdownBlockFfi_CodeBlock) _then) = _$MarkdownBlockFfi_CodeBlockCopyWithImpl;
@useResult
$Res call({
 MarkdownCodeBlockKindFfi kind, String info, String content
});




}
/// @nodoc
class _$MarkdownBlockFfi_CodeBlockCopyWithImpl<$Res>
    implements $MarkdownBlockFfi_CodeBlockCopyWith<$Res> {
  _$MarkdownBlockFfi_CodeBlockCopyWithImpl(this._self, this._then);

  final MarkdownBlockFfi_CodeBlock _self;
  final $Res Function(MarkdownBlockFfi_CodeBlock) _then;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? info = null,Object? content = null,}) {
  return _then(MarkdownBlockFfi_CodeBlock(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MarkdownCodeBlockKindFfi,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkdownBlockFfi_BlockQuote extends MarkdownBlockFfi {
  const MarkdownBlockFfi_BlockQuote({required final  List<MarkdownBlockFfi> blocks, required this.blankLinesBefore}): _blocks = blocks,super._();
  

 final  List<MarkdownBlockFfi> _blocks;
 List<MarkdownBlockFfi> get blocks {
  if (_blocks is EqualUnmodifiableListView) return _blocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocks);
}

/// Blank source lines before each corresponding child block.
 final  Uint8List blankLinesBefore;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownBlockFfi_BlockQuoteCopyWith<MarkdownBlockFfi_BlockQuote> get copyWith => _$MarkdownBlockFfi_BlockQuoteCopyWithImpl<MarkdownBlockFfi_BlockQuote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownBlockFfi_BlockQuote&&const DeepCollectionEquality().equals(other._blocks, _blocks)&&const DeepCollectionEquality().equals(other.blankLinesBefore, blankLinesBefore));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_blocks),const DeepCollectionEquality().hash(blankLinesBefore));

@override
String toString() {
  return 'MarkdownBlockFfi.blockQuote(blocks: $blocks, blankLinesBefore: $blankLinesBefore)';
}


}

/// @nodoc
abstract mixin class $MarkdownBlockFfi_BlockQuoteCopyWith<$Res> implements $MarkdownBlockFfiCopyWith<$Res> {
  factory $MarkdownBlockFfi_BlockQuoteCopyWith(MarkdownBlockFfi_BlockQuote value, $Res Function(MarkdownBlockFfi_BlockQuote) _then) = _$MarkdownBlockFfi_BlockQuoteCopyWithImpl;
@useResult
$Res call({
 List<MarkdownBlockFfi> blocks, Uint8List blankLinesBefore
});




}
/// @nodoc
class _$MarkdownBlockFfi_BlockQuoteCopyWithImpl<$Res>
    implements $MarkdownBlockFfi_BlockQuoteCopyWith<$Res> {
  _$MarkdownBlockFfi_BlockQuoteCopyWithImpl(this._self, this._then);

  final MarkdownBlockFfi_BlockQuote _self;
  final $Res Function(MarkdownBlockFfi_BlockQuote) _then;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? blocks = null,Object? blankLinesBefore = null,}) {
  return _then(MarkdownBlockFfi_BlockQuote(
blocks: null == blocks ? _self._blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<MarkdownBlockFfi>,blankLinesBefore: null == blankLinesBefore ? _self.blankLinesBefore : blankLinesBefore // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class MarkdownBlockFfi_ListBlock extends MarkdownBlockFfi {
  const MarkdownBlockFfi_ListBlock({required this.kind, required this.tight, required final  List<MarkdownListItemFfi> items}): _items = items,super._();
  

 final  MarkdownListKindFfi kind;
 final  bool tight;
 final  List<MarkdownListItemFfi> _items;
 List<MarkdownListItemFfi> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownBlockFfi_ListBlockCopyWith<MarkdownBlockFfi_ListBlock> get copyWith => _$MarkdownBlockFfi_ListBlockCopyWithImpl<MarkdownBlockFfi_ListBlock>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownBlockFfi_ListBlock&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.tight, tight) || other.tight == tight)&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,kind,tight,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'MarkdownBlockFfi.listBlock(kind: $kind, tight: $tight, items: $items)';
}


}

/// @nodoc
abstract mixin class $MarkdownBlockFfi_ListBlockCopyWith<$Res> implements $MarkdownBlockFfiCopyWith<$Res> {
  factory $MarkdownBlockFfi_ListBlockCopyWith(MarkdownBlockFfi_ListBlock value, $Res Function(MarkdownBlockFfi_ListBlock) _then) = _$MarkdownBlockFfi_ListBlockCopyWithImpl;
@useResult
$Res call({
 MarkdownListKindFfi kind, bool tight, List<MarkdownListItemFfi> items
});


$MarkdownListKindFfiCopyWith<$Res> get kind;

}
/// @nodoc
class _$MarkdownBlockFfi_ListBlockCopyWithImpl<$Res>
    implements $MarkdownBlockFfi_ListBlockCopyWith<$Res> {
  _$MarkdownBlockFfi_ListBlockCopyWithImpl(this._self, this._then);

  final MarkdownBlockFfi_ListBlock _self;
  final $Res Function(MarkdownBlockFfi_ListBlock) _then;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? tight = null,Object? items = null,}) {
  return _then(MarkdownBlockFfi_ListBlock(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MarkdownListKindFfi,tight: null == tight ? _self.tight : tight // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MarkdownListItemFfi>,
  ));
}

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MarkdownListKindFfiCopyWith<$Res> get kind {
  
  return $MarkdownListKindFfiCopyWith<$Res>(_self.kind, (value) {
    return _then(_self.copyWith(kind: value));
  });
}
}

/// @nodoc


class MarkdownBlockFfi_Table extends MarkdownBlockFfi {
  const MarkdownBlockFfi_Table({required final  List<MarkdownAlignmentFfi> alignments, required final  List<MarkdownTableCellFfi> header, required final  List<List<MarkdownTableCellFfi>> rows}): _alignments = alignments,_header = header,_rows = rows,super._();
  

 final  List<MarkdownAlignmentFfi> _alignments;
 List<MarkdownAlignmentFfi> get alignments {
  if (_alignments is EqualUnmodifiableListView) return _alignments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alignments);
}

 final  List<MarkdownTableCellFfi> _header;
 List<MarkdownTableCellFfi> get header {
  if (_header is EqualUnmodifiableListView) return _header;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_header);
}

 final  List<List<MarkdownTableCellFfi>> _rows;
 List<List<MarkdownTableCellFfi>> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownBlockFfi_TableCopyWith<MarkdownBlockFfi_Table> get copyWith => _$MarkdownBlockFfi_TableCopyWithImpl<MarkdownBlockFfi_Table>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownBlockFfi_Table&&const DeepCollectionEquality().equals(other._alignments, _alignments)&&const DeepCollectionEquality().equals(other._header, _header)&&const DeepCollectionEquality().equals(other._rows, _rows));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_alignments),const DeepCollectionEquality().hash(_header),const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'MarkdownBlockFfi.table(alignments: $alignments, header: $header, rows: $rows)';
}


}

/// @nodoc
abstract mixin class $MarkdownBlockFfi_TableCopyWith<$Res> implements $MarkdownBlockFfiCopyWith<$Res> {
  factory $MarkdownBlockFfi_TableCopyWith(MarkdownBlockFfi_Table value, $Res Function(MarkdownBlockFfi_Table) _then) = _$MarkdownBlockFfi_TableCopyWithImpl;
@useResult
$Res call({
 List<MarkdownAlignmentFfi> alignments, List<MarkdownTableCellFfi> header, List<List<MarkdownTableCellFfi>> rows
});




}
/// @nodoc
class _$MarkdownBlockFfi_TableCopyWithImpl<$Res>
    implements $MarkdownBlockFfi_TableCopyWith<$Res> {
  _$MarkdownBlockFfi_TableCopyWithImpl(this._self, this._then);

  final MarkdownBlockFfi_Table _self;
  final $Res Function(MarkdownBlockFfi_Table) _then;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? alignments = null,Object? header = null,Object? rows = null,}) {
  return _then(MarkdownBlockFfi_Table(
alignments: null == alignments ? _self._alignments : alignments // ignore: cast_nullable_to_non_nullable
as List<MarkdownAlignmentFfi>,header: null == header ? _self._header : header // ignore: cast_nullable_to_non_nullable
as List<MarkdownTableCellFfi>,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<List<MarkdownTableCellFfi>>,
  ));
}


}

/// @nodoc


class MarkdownBlockFfi_MathBlock extends MarkdownBlockFfi {
  const MarkdownBlockFfi_MathBlock({required this.content}): super._();
  

 final  String content;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownBlockFfi_MathBlockCopyWith<MarkdownBlockFfi_MathBlock> get copyWith => _$MarkdownBlockFfi_MathBlockCopyWithImpl<MarkdownBlockFfi_MathBlock>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownBlockFfi_MathBlock&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,content);

@override
String toString() {
  return 'MarkdownBlockFfi.mathBlock(content: $content)';
}


}

/// @nodoc
abstract mixin class $MarkdownBlockFfi_MathBlockCopyWith<$Res> implements $MarkdownBlockFfiCopyWith<$Res> {
  factory $MarkdownBlockFfi_MathBlockCopyWith(MarkdownBlockFfi_MathBlock value, $Res Function(MarkdownBlockFfi_MathBlock) _then) = _$MarkdownBlockFfi_MathBlockCopyWithImpl;
@useResult
$Res call({
 String content
});




}
/// @nodoc
class _$MarkdownBlockFfi_MathBlockCopyWithImpl<$Res>
    implements $MarkdownBlockFfi_MathBlockCopyWith<$Res> {
  _$MarkdownBlockFfi_MathBlockCopyWithImpl(this._self, this._then);

  final MarkdownBlockFfi_MathBlock _self;
  final $Res Function(MarkdownBlockFfi_MathBlock) _then;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? content = null,}) {
  return _then(MarkdownBlockFfi_MathBlock(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkdownBlockFfi_Details extends MarkdownBlockFfi {
  const MarkdownBlockFfi_Details({required final  List<MarkdownInlineFfi> summary, required this.open, required final  List<MarkdownBlockFfi> body, required this.blankLinesBefore}): _summary = summary,_body = body,super._();
  

 final  List<MarkdownInlineFfi> _summary;
 List<MarkdownInlineFfi> get summary {
  if (_summary is EqualUnmodifiableListView) return _summary;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_summary);
}

 final  bool open;
 final  List<MarkdownBlockFfi> _body;
 List<MarkdownBlockFfi> get body {
  if (_body is EqualUnmodifiableListView) return _body;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_body);
}

/// Blank source lines before each corresponding body block.
 final  Uint8List blankLinesBefore;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownBlockFfi_DetailsCopyWith<MarkdownBlockFfi_Details> get copyWith => _$MarkdownBlockFfi_DetailsCopyWithImpl<MarkdownBlockFfi_Details>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownBlockFfi_Details&&const DeepCollectionEquality().equals(other._summary, _summary)&&(identical(other.open, open) || other.open == open)&&const DeepCollectionEquality().equals(other._body, _body)&&const DeepCollectionEquality().equals(other.blankLinesBefore, blankLinesBefore));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_summary),open,const DeepCollectionEquality().hash(_body),const DeepCollectionEquality().hash(blankLinesBefore));

@override
String toString() {
  return 'MarkdownBlockFfi.details(summary: $summary, open: $open, body: $body, blankLinesBefore: $blankLinesBefore)';
}


}

/// @nodoc
abstract mixin class $MarkdownBlockFfi_DetailsCopyWith<$Res> implements $MarkdownBlockFfiCopyWith<$Res> {
  factory $MarkdownBlockFfi_DetailsCopyWith(MarkdownBlockFfi_Details value, $Res Function(MarkdownBlockFfi_Details) _then) = _$MarkdownBlockFfi_DetailsCopyWithImpl;
@useResult
$Res call({
 List<MarkdownInlineFfi> summary, bool open, List<MarkdownBlockFfi> body, Uint8List blankLinesBefore
});




}
/// @nodoc
class _$MarkdownBlockFfi_DetailsCopyWithImpl<$Res>
    implements $MarkdownBlockFfi_DetailsCopyWith<$Res> {
  _$MarkdownBlockFfi_DetailsCopyWithImpl(this._self, this._then);

  final MarkdownBlockFfi_Details _self;
  final $Res Function(MarkdownBlockFfi_Details) _then;

/// Create a copy of MarkdownBlockFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? open = null,Object? body = null,Object? blankLinesBefore = null,}) {
  return _then(MarkdownBlockFfi_Details(
summary: null == summary ? _self._summary : summary // ignore: cast_nullable_to_non_nullable
as List<MarkdownInlineFfi>,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as bool,body: null == body ? _self._body : body // ignore: cast_nullable_to_non_nullable
as List<MarkdownBlockFfi>,blankLinesBefore: null == blankLinesBefore ? _self.blankLinesBefore : blankLinesBefore // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc
mixin _$MarkdownInlineFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarkdownInlineFfi()';
}


}

/// @nodoc
class $MarkdownInlineFfiCopyWith<$Res>  {
$MarkdownInlineFfiCopyWith(MarkdownInlineFfi _, $Res Function(MarkdownInlineFfi) __);
}


/// Adds pattern-matching-related methods to [MarkdownInlineFfi].
extension MarkdownInlineFfiPatterns on MarkdownInlineFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarkdownInlineFfi_Text value)?  text,TResult Function( MarkdownInlineFfi_SoftBreak value)?  softBreak,TResult Function( MarkdownInlineFfi_HardBreak value)?  hardBreak,TResult Function( MarkdownInlineFfi_Code value)?  code,TResult Function( MarkdownInlineFfi_Emph value)?  emph,TResult Function( MarkdownInlineFfi_Strong value)?  strong,TResult Function( MarkdownInlineFfi_Strikethrough value)?  strikethrough,TResult Function( MarkdownInlineFfi_Link value)?  link,TResult Function( MarkdownInlineFfi_Image value)?  image,TResult Function( MarkdownInlineFfi_Autolink value)?  autolink,TResult Function( MarkdownInlineFfi_Math value)?  math,TResult Function( MarkdownInlineFfi_NostrMention value)?  nostrMention,TResult Function( MarkdownInlineFfi_NostrUri value)?  nostrUri,TResult Function( MarkdownInlineFfi_Timestamp value)?  timestamp,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarkdownInlineFfi_Text() when text != null:
return text(_that);case MarkdownInlineFfi_SoftBreak() when softBreak != null:
return softBreak(_that);case MarkdownInlineFfi_HardBreak() when hardBreak != null:
return hardBreak(_that);case MarkdownInlineFfi_Code() when code != null:
return code(_that);case MarkdownInlineFfi_Emph() when emph != null:
return emph(_that);case MarkdownInlineFfi_Strong() when strong != null:
return strong(_that);case MarkdownInlineFfi_Strikethrough() when strikethrough != null:
return strikethrough(_that);case MarkdownInlineFfi_Link() when link != null:
return link(_that);case MarkdownInlineFfi_Image() when image != null:
return image(_that);case MarkdownInlineFfi_Autolink() when autolink != null:
return autolink(_that);case MarkdownInlineFfi_Math() when math != null:
return math(_that);case MarkdownInlineFfi_NostrMention() when nostrMention != null:
return nostrMention(_that);case MarkdownInlineFfi_NostrUri() when nostrUri != null:
return nostrUri(_that);case MarkdownInlineFfi_Timestamp() when timestamp != null:
return timestamp(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarkdownInlineFfi_Text value)  text,required TResult Function( MarkdownInlineFfi_SoftBreak value)  softBreak,required TResult Function( MarkdownInlineFfi_HardBreak value)  hardBreak,required TResult Function( MarkdownInlineFfi_Code value)  code,required TResult Function( MarkdownInlineFfi_Emph value)  emph,required TResult Function( MarkdownInlineFfi_Strong value)  strong,required TResult Function( MarkdownInlineFfi_Strikethrough value)  strikethrough,required TResult Function( MarkdownInlineFfi_Link value)  link,required TResult Function( MarkdownInlineFfi_Image value)  image,required TResult Function( MarkdownInlineFfi_Autolink value)  autolink,required TResult Function( MarkdownInlineFfi_Math value)  math,required TResult Function( MarkdownInlineFfi_NostrMention value)  nostrMention,required TResult Function( MarkdownInlineFfi_NostrUri value)  nostrUri,required TResult Function( MarkdownInlineFfi_Timestamp value)  timestamp,}){
final _that = this;
switch (_that) {
case MarkdownInlineFfi_Text():
return text(_that);case MarkdownInlineFfi_SoftBreak():
return softBreak(_that);case MarkdownInlineFfi_HardBreak():
return hardBreak(_that);case MarkdownInlineFfi_Code():
return code(_that);case MarkdownInlineFfi_Emph():
return emph(_that);case MarkdownInlineFfi_Strong():
return strong(_that);case MarkdownInlineFfi_Strikethrough():
return strikethrough(_that);case MarkdownInlineFfi_Link():
return link(_that);case MarkdownInlineFfi_Image():
return image(_that);case MarkdownInlineFfi_Autolink():
return autolink(_that);case MarkdownInlineFfi_Math():
return math(_that);case MarkdownInlineFfi_NostrMention():
return nostrMention(_that);case MarkdownInlineFfi_NostrUri():
return nostrUri(_that);case MarkdownInlineFfi_Timestamp():
return timestamp(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarkdownInlineFfi_Text value)?  text,TResult? Function( MarkdownInlineFfi_SoftBreak value)?  softBreak,TResult? Function( MarkdownInlineFfi_HardBreak value)?  hardBreak,TResult? Function( MarkdownInlineFfi_Code value)?  code,TResult? Function( MarkdownInlineFfi_Emph value)?  emph,TResult? Function( MarkdownInlineFfi_Strong value)?  strong,TResult? Function( MarkdownInlineFfi_Strikethrough value)?  strikethrough,TResult? Function( MarkdownInlineFfi_Link value)?  link,TResult? Function( MarkdownInlineFfi_Image value)?  image,TResult? Function( MarkdownInlineFfi_Autolink value)?  autolink,TResult? Function( MarkdownInlineFfi_Math value)?  math,TResult? Function( MarkdownInlineFfi_NostrMention value)?  nostrMention,TResult? Function( MarkdownInlineFfi_NostrUri value)?  nostrUri,TResult? Function( MarkdownInlineFfi_Timestamp value)?  timestamp,}){
final _that = this;
switch (_that) {
case MarkdownInlineFfi_Text() when text != null:
return text(_that);case MarkdownInlineFfi_SoftBreak() when softBreak != null:
return softBreak(_that);case MarkdownInlineFfi_HardBreak() when hardBreak != null:
return hardBreak(_that);case MarkdownInlineFfi_Code() when code != null:
return code(_that);case MarkdownInlineFfi_Emph() when emph != null:
return emph(_that);case MarkdownInlineFfi_Strong() when strong != null:
return strong(_that);case MarkdownInlineFfi_Strikethrough() when strikethrough != null:
return strikethrough(_that);case MarkdownInlineFfi_Link() when link != null:
return link(_that);case MarkdownInlineFfi_Image() when image != null:
return image(_that);case MarkdownInlineFfi_Autolink() when autolink != null:
return autolink(_that);case MarkdownInlineFfi_Math() when math != null:
return math(_that);case MarkdownInlineFfi_NostrMention() when nostrMention != null:
return nostrMention(_that);case MarkdownInlineFfi_NostrUri() when nostrUri != null:
return nostrUri(_that);case MarkdownInlineFfi_Timestamp() when timestamp != null:
return timestamp(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String content)?  text,TResult Function()?  softBreak,TResult Function()?  hardBreak,TResult Function( String content)?  code,TResult Function( List<MarkdownInlineFfi> children)?  emph,TResult Function( List<MarkdownInlineFfi> children)?  strong,TResult Function( List<MarkdownInlineFfi> children)?  strikethrough,TResult Function( String dest,  String? title,  List<MarkdownInlineFfi> children,  MarkdownLinkDestinationKindFfi classification)?  link,TResult Function( String dest,  String? title,  List<MarkdownInlineFfi> alt,  MarkdownLinkDestinationKindFfi classification)?  image,TResult Function( String url,  MarkdownAutolinkKindFfi kind,  MarkdownLinkDestinationKindFfi classification)?  autolink,TResult Function( String content)?  math,TResult Function( MarkdownNostrEntityFfi entity)?  nostrMention,TResult Function( MarkdownNostrEntityFfi entity)?  nostrUri,TResult Function( PlatformInt64 unixSeconds,  MarkdownTimestampStyleFfi style)?  timestamp,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarkdownInlineFfi_Text() when text != null:
return text(_that.content);case MarkdownInlineFfi_SoftBreak() when softBreak != null:
return softBreak();case MarkdownInlineFfi_HardBreak() when hardBreak != null:
return hardBreak();case MarkdownInlineFfi_Code() when code != null:
return code(_that.content);case MarkdownInlineFfi_Emph() when emph != null:
return emph(_that.children);case MarkdownInlineFfi_Strong() when strong != null:
return strong(_that.children);case MarkdownInlineFfi_Strikethrough() when strikethrough != null:
return strikethrough(_that.children);case MarkdownInlineFfi_Link() when link != null:
return link(_that.dest,_that.title,_that.children,_that.classification);case MarkdownInlineFfi_Image() when image != null:
return image(_that.dest,_that.title,_that.alt,_that.classification);case MarkdownInlineFfi_Autolink() when autolink != null:
return autolink(_that.url,_that.kind,_that.classification);case MarkdownInlineFfi_Math() when math != null:
return math(_that.content);case MarkdownInlineFfi_NostrMention() when nostrMention != null:
return nostrMention(_that.entity);case MarkdownInlineFfi_NostrUri() when nostrUri != null:
return nostrUri(_that.entity);case MarkdownInlineFfi_Timestamp() when timestamp != null:
return timestamp(_that.unixSeconds,_that.style);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String content)  text,required TResult Function()  softBreak,required TResult Function()  hardBreak,required TResult Function( String content)  code,required TResult Function( List<MarkdownInlineFfi> children)  emph,required TResult Function( List<MarkdownInlineFfi> children)  strong,required TResult Function( List<MarkdownInlineFfi> children)  strikethrough,required TResult Function( String dest,  String? title,  List<MarkdownInlineFfi> children,  MarkdownLinkDestinationKindFfi classification)  link,required TResult Function( String dest,  String? title,  List<MarkdownInlineFfi> alt,  MarkdownLinkDestinationKindFfi classification)  image,required TResult Function( String url,  MarkdownAutolinkKindFfi kind,  MarkdownLinkDestinationKindFfi classification)  autolink,required TResult Function( String content)  math,required TResult Function( MarkdownNostrEntityFfi entity)  nostrMention,required TResult Function( MarkdownNostrEntityFfi entity)  nostrUri,required TResult Function( PlatformInt64 unixSeconds,  MarkdownTimestampStyleFfi style)  timestamp,}) {final _that = this;
switch (_that) {
case MarkdownInlineFfi_Text():
return text(_that.content);case MarkdownInlineFfi_SoftBreak():
return softBreak();case MarkdownInlineFfi_HardBreak():
return hardBreak();case MarkdownInlineFfi_Code():
return code(_that.content);case MarkdownInlineFfi_Emph():
return emph(_that.children);case MarkdownInlineFfi_Strong():
return strong(_that.children);case MarkdownInlineFfi_Strikethrough():
return strikethrough(_that.children);case MarkdownInlineFfi_Link():
return link(_that.dest,_that.title,_that.children,_that.classification);case MarkdownInlineFfi_Image():
return image(_that.dest,_that.title,_that.alt,_that.classification);case MarkdownInlineFfi_Autolink():
return autolink(_that.url,_that.kind,_that.classification);case MarkdownInlineFfi_Math():
return math(_that.content);case MarkdownInlineFfi_NostrMention():
return nostrMention(_that.entity);case MarkdownInlineFfi_NostrUri():
return nostrUri(_that.entity);case MarkdownInlineFfi_Timestamp():
return timestamp(_that.unixSeconds,_that.style);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String content)?  text,TResult? Function()?  softBreak,TResult? Function()?  hardBreak,TResult? Function( String content)?  code,TResult? Function( List<MarkdownInlineFfi> children)?  emph,TResult? Function( List<MarkdownInlineFfi> children)?  strong,TResult? Function( List<MarkdownInlineFfi> children)?  strikethrough,TResult? Function( String dest,  String? title,  List<MarkdownInlineFfi> children,  MarkdownLinkDestinationKindFfi classification)?  link,TResult? Function( String dest,  String? title,  List<MarkdownInlineFfi> alt,  MarkdownLinkDestinationKindFfi classification)?  image,TResult? Function( String url,  MarkdownAutolinkKindFfi kind,  MarkdownLinkDestinationKindFfi classification)?  autolink,TResult? Function( String content)?  math,TResult? Function( MarkdownNostrEntityFfi entity)?  nostrMention,TResult? Function( MarkdownNostrEntityFfi entity)?  nostrUri,TResult? Function( PlatformInt64 unixSeconds,  MarkdownTimestampStyleFfi style)?  timestamp,}) {final _that = this;
switch (_that) {
case MarkdownInlineFfi_Text() when text != null:
return text(_that.content);case MarkdownInlineFfi_SoftBreak() when softBreak != null:
return softBreak();case MarkdownInlineFfi_HardBreak() when hardBreak != null:
return hardBreak();case MarkdownInlineFfi_Code() when code != null:
return code(_that.content);case MarkdownInlineFfi_Emph() when emph != null:
return emph(_that.children);case MarkdownInlineFfi_Strong() when strong != null:
return strong(_that.children);case MarkdownInlineFfi_Strikethrough() when strikethrough != null:
return strikethrough(_that.children);case MarkdownInlineFfi_Link() when link != null:
return link(_that.dest,_that.title,_that.children,_that.classification);case MarkdownInlineFfi_Image() when image != null:
return image(_that.dest,_that.title,_that.alt,_that.classification);case MarkdownInlineFfi_Autolink() when autolink != null:
return autolink(_that.url,_that.kind,_that.classification);case MarkdownInlineFfi_Math() when math != null:
return math(_that.content);case MarkdownInlineFfi_NostrMention() when nostrMention != null:
return nostrMention(_that.entity);case MarkdownInlineFfi_NostrUri() when nostrUri != null:
return nostrUri(_that.entity);case MarkdownInlineFfi_Timestamp() when timestamp != null:
return timestamp(_that.unixSeconds,_that.style);case _:
  return null;

}
}

}

/// @nodoc


class MarkdownInlineFfi_Text extends MarkdownInlineFfi {
  const MarkdownInlineFfi_Text({required this.content}): super._();
  

 final  String content;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_TextCopyWith<MarkdownInlineFfi_Text> get copyWith => _$MarkdownInlineFfi_TextCopyWithImpl<MarkdownInlineFfi_Text>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_Text&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,content);

@override
String toString() {
  return 'MarkdownInlineFfi.text(content: $content)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_TextCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_TextCopyWith(MarkdownInlineFfi_Text value, $Res Function(MarkdownInlineFfi_Text) _then) = _$MarkdownInlineFfi_TextCopyWithImpl;
@useResult
$Res call({
 String content
});




}
/// @nodoc
class _$MarkdownInlineFfi_TextCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_TextCopyWith<$Res> {
  _$MarkdownInlineFfi_TextCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_Text _self;
  final $Res Function(MarkdownInlineFfi_Text) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? content = null,}) {
  return _then(MarkdownInlineFfi_Text(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_SoftBreak extends MarkdownInlineFfi {
  const MarkdownInlineFfi_SoftBreak(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_SoftBreak);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarkdownInlineFfi.softBreak()';
}


}




/// @nodoc


class MarkdownInlineFfi_HardBreak extends MarkdownInlineFfi {
  const MarkdownInlineFfi_HardBreak(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_HardBreak);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarkdownInlineFfi.hardBreak()';
}


}




/// @nodoc


class MarkdownInlineFfi_Code extends MarkdownInlineFfi {
  const MarkdownInlineFfi_Code({required this.content}): super._();
  

 final  String content;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_CodeCopyWith<MarkdownInlineFfi_Code> get copyWith => _$MarkdownInlineFfi_CodeCopyWithImpl<MarkdownInlineFfi_Code>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_Code&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,content);

@override
String toString() {
  return 'MarkdownInlineFfi.code(content: $content)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_CodeCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_CodeCopyWith(MarkdownInlineFfi_Code value, $Res Function(MarkdownInlineFfi_Code) _then) = _$MarkdownInlineFfi_CodeCopyWithImpl;
@useResult
$Res call({
 String content
});




}
/// @nodoc
class _$MarkdownInlineFfi_CodeCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_CodeCopyWith<$Res> {
  _$MarkdownInlineFfi_CodeCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_Code _self;
  final $Res Function(MarkdownInlineFfi_Code) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? content = null,}) {
  return _then(MarkdownInlineFfi_Code(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_Emph extends MarkdownInlineFfi {
  const MarkdownInlineFfi_Emph({required final  List<MarkdownInlineFfi> children}): _children = children,super._();
  

 final  List<MarkdownInlineFfi> _children;
 List<MarkdownInlineFfi> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}


/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_EmphCopyWith<MarkdownInlineFfi_Emph> get copyWith => _$MarkdownInlineFfi_EmphCopyWithImpl<MarkdownInlineFfi_Emph>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_Emph&&const DeepCollectionEquality().equals(other._children, _children));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_children));

@override
String toString() {
  return 'MarkdownInlineFfi.emph(children: $children)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_EmphCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_EmphCopyWith(MarkdownInlineFfi_Emph value, $Res Function(MarkdownInlineFfi_Emph) _then) = _$MarkdownInlineFfi_EmphCopyWithImpl;
@useResult
$Res call({
 List<MarkdownInlineFfi> children
});




}
/// @nodoc
class _$MarkdownInlineFfi_EmphCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_EmphCopyWith<$Res> {
  _$MarkdownInlineFfi_EmphCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_Emph _self;
  final $Res Function(MarkdownInlineFfi_Emph) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? children = null,}) {
  return _then(MarkdownInlineFfi_Emph(
children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<MarkdownInlineFfi>,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_Strong extends MarkdownInlineFfi {
  const MarkdownInlineFfi_Strong({required final  List<MarkdownInlineFfi> children}): _children = children,super._();
  

 final  List<MarkdownInlineFfi> _children;
 List<MarkdownInlineFfi> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}


/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_StrongCopyWith<MarkdownInlineFfi_Strong> get copyWith => _$MarkdownInlineFfi_StrongCopyWithImpl<MarkdownInlineFfi_Strong>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_Strong&&const DeepCollectionEquality().equals(other._children, _children));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_children));

@override
String toString() {
  return 'MarkdownInlineFfi.strong(children: $children)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_StrongCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_StrongCopyWith(MarkdownInlineFfi_Strong value, $Res Function(MarkdownInlineFfi_Strong) _then) = _$MarkdownInlineFfi_StrongCopyWithImpl;
@useResult
$Res call({
 List<MarkdownInlineFfi> children
});




}
/// @nodoc
class _$MarkdownInlineFfi_StrongCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_StrongCopyWith<$Res> {
  _$MarkdownInlineFfi_StrongCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_Strong _self;
  final $Res Function(MarkdownInlineFfi_Strong) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? children = null,}) {
  return _then(MarkdownInlineFfi_Strong(
children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<MarkdownInlineFfi>,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_Strikethrough extends MarkdownInlineFfi {
  const MarkdownInlineFfi_Strikethrough({required final  List<MarkdownInlineFfi> children}): _children = children,super._();
  

 final  List<MarkdownInlineFfi> _children;
 List<MarkdownInlineFfi> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}


/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_StrikethroughCopyWith<MarkdownInlineFfi_Strikethrough> get copyWith => _$MarkdownInlineFfi_StrikethroughCopyWithImpl<MarkdownInlineFfi_Strikethrough>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_Strikethrough&&const DeepCollectionEquality().equals(other._children, _children));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_children));

@override
String toString() {
  return 'MarkdownInlineFfi.strikethrough(children: $children)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_StrikethroughCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_StrikethroughCopyWith(MarkdownInlineFfi_Strikethrough value, $Res Function(MarkdownInlineFfi_Strikethrough) _then) = _$MarkdownInlineFfi_StrikethroughCopyWithImpl;
@useResult
$Res call({
 List<MarkdownInlineFfi> children
});




}
/// @nodoc
class _$MarkdownInlineFfi_StrikethroughCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_StrikethroughCopyWith<$Res> {
  _$MarkdownInlineFfi_StrikethroughCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_Strikethrough _self;
  final $Res Function(MarkdownInlineFfi_Strikethrough) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? children = null,}) {
  return _then(MarkdownInlineFfi_Strikethrough(
children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<MarkdownInlineFfi>,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_Link extends MarkdownInlineFfi {
  const MarkdownInlineFfi_Link({required this.dest, this.title, required final  List<MarkdownInlineFfi> children, required this.classification}): _children = children,super._();
  

 final  String dest;
 final  String? title;
 final  List<MarkdownInlineFfi> _children;
 List<MarkdownInlineFfi> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}

 final  MarkdownLinkDestinationKindFfi classification;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_LinkCopyWith<MarkdownInlineFfi_Link> get copyWith => _$MarkdownInlineFfi_LinkCopyWithImpl<MarkdownInlineFfi_Link>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_Link&&(identical(other.dest, dest) || other.dest == dest)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._children, _children)&&(identical(other.classification, classification) || other.classification == classification));
}


@override
int get hashCode => Object.hash(runtimeType,dest,title,const DeepCollectionEquality().hash(_children),classification);

@override
String toString() {
  return 'MarkdownInlineFfi.link(dest: $dest, title: $title, children: $children, classification: $classification)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_LinkCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_LinkCopyWith(MarkdownInlineFfi_Link value, $Res Function(MarkdownInlineFfi_Link) _then) = _$MarkdownInlineFfi_LinkCopyWithImpl;
@useResult
$Res call({
 String dest, String? title, List<MarkdownInlineFfi> children, MarkdownLinkDestinationKindFfi classification
});




}
/// @nodoc
class _$MarkdownInlineFfi_LinkCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_LinkCopyWith<$Res> {
  _$MarkdownInlineFfi_LinkCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_Link _self;
  final $Res Function(MarkdownInlineFfi_Link) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dest = null,Object? title = freezed,Object? children = null,Object? classification = null,}) {
  return _then(MarkdownInlineFfi_Link(
dest: null == dest ? _self.dest : dest // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<MarkdownInlineFfi>,classification: null == classification ? _self.classification : classification // ignore: cast_nullable_to_non_nullable
as MarkdownLinkDestinationKindFfi,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_Image extends MarkdownInlineFfi {
  const MarkdownInlineFfi_Image({required this.dest, this.title, required final  List<MarkdownInlineFfi> alt, required this.classification}): _alt = alt,super._();
  

 final  String dest;
 final  String? title;
 final  List<MarkdownInlineFfi> _alt;
 List<MarkdownInlineFfi> get alt {
  if (_alt is EqualUnmodifiableListView) return _alt;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alt);
}

 final  MarkdownLinkDestinationKindFfi classification;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_ImageCopyWith<MarkdownInlineFfi_Image> get copyWith => _$MarkdownInlineFfi_ImageCopyWithImpl<MarkdownInlineFfi_Image>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_Image&&(identical(other.dest, dest) || other.dest == dest)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._alt, _alt)&&(identical(other.classification, classification) || other.classification == classification));
}


@override
int get hashCode => Object.hash(runtimeType,dest,title,const DeepCollectionEquality().hash(_alt),classification);

@override
String toString() {
  return 'MarkdownInlineFfi.image(dest: $dest, title: $title, alt: $alt, classification: $classification)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_ImageCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_ImageCopyWith(MarkdownInlineFfi_Image value, $Res Function(MarkdownInlineFfi_Image) _then) = _$MarkdownInlineFfi_ImageCopyWithImpl;
@useResult
$Res call({
 String dest, String? title, List<MarkdownInlineFfi> alt, MarkdownLinkDestinationKindFfi classification
});




}
/// @nodoc
class _$MarkdownInlineFfi_ImageCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_ImageCopyWith<$Res> {
  _$MarkdownInlineFfi_ImageCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_Image _self;
  final $Res Function(MarkdownInlineFfi_Image) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dest = null,Object? title = freezed,Object? alt = null,Object? classification = null,}) {
  return _then(MarkdownInlineFfi_Image(
dest: null == dest ? _self.dest : dest // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,alt: null == alt ? _self._alt : alt // ignore: cast_nullable_to_non_nullable
as List<MarkdownInlineFfi>,classification: null == classification ? _self.classification : classification // ignore: cast_nullable_to_non_nullable
as MarkdownLinkDestinationKindFfi,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_Autolink extends MarkdownInlineFfi {
  const MarkdownInlineFfi_Autolink({required this.url, required this.kind, required this.classification}): super._();
  

 final  String url;
 final  MarkdownAutolinkKindFfi kind;
 final  MarkdownLinkDestinationKindFfi classification;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_AutolinkCopyWith<MarkdownInlineFfi_Autolink> get copyWith => _$MarkdownInlineFfi_AutolinkCopyWithImpl<MarkdownInlineFfi_Autolink>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_Autolink&&(identical(other.url, url) || other.url == url)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.classification, classification) || other.classification == classification));
}


@override
int get hashCode => Object.hash(runtimeType,url,kind,classification);

@override
String toString() {
  return 'MarkdownInlineFfi.autolink(url: $url, kind: $kind, classification: $classification)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_AutolinkCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_AutolinkCopyWith(MarkdownInlineFfi_Autolink value, $Res Function(MarkdownInlineFfi_Autolink) _then) = _$MarkdownInlineFfi_AutolinkCopyWithImpl;
@useResult
$Res call({
 String url, MarkdownAutolinkKindFfi kind, MarkdownLinkDestinationKindFfi classification
});




}
/// @nodoc
class _$MarkdownInlineFfi_AutolinkCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_AutolinkCopyWith<$Res> {
  _$MarkdownInlineFfi_AutolinkCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_Autolink _self;
  final $Res Function(MarkdownInlineFfi_Autolink) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? url = null,Object? kind = null,Object? classification = null,}) {
  return _then(MarkdownInlineFfi_Autolink(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MarkdownAutolinkKindFfi,classification: null == classification ? _self.classification : classification // ignore: cast_nullable_to_non_nullable
as MarkdownLinkDestinationKindFfi,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_Math extends MarkdownInlineFfi {
  const MarkdownInlineFfi_Math({required this.content}): super._();
  

 final  String content;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_MathCopyWith<MarkdownInlineFfi_Math> get copyWith => _$MarkdownInlineFfi_MathCopyWithImpl<MarkdownInlineFfi_Math>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_Math&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,content);

@override
String toString() {
  return 'MarkdownInlineFfi.math(content: $content)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_MathCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_MathCopyWith(MarkdownInlineFfi_Math value, $Res Function(MarkdownInlineFfi_Math) _then) = _$MarkdownInlineFfi_MathCopyWithImpl;
@useResult
$Res call({
 String content
});




}
/// @nodoc
class _$MarkdownInlineFfi_MathCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_MathCopyWith<$Res> {
  _$MarkdownInlineFfi_MathCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_Math _self;
  final $Res Function(MarkdownInlineFfi_Math) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? content = null,}) {
  return _then(MarkdownInlineFfi_Math(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_NostrMention extends MarkdownInlineFfi {
  const MarkdownInlineFfi_NostrMention({required this.entity}): super._();
  

 final  MarkdownNostrEntityFfi entity;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_NostrMentionCopyWith<MarkdownInlineFfi_NostrMention> get copyWith => _$MarkdownInlineFfi_NostrMentionCopyWithImpl<MarkdownInlineFfi_NostrMention>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_NostrMention&&(identical(other.entity, entity) || other.entity == entity));
}


@override
int get hashCode => Object.hash(runtimeType,entity);

@override
String toString() {
  return 'MarkdownInlineFfi.nostrMention(entity: $entity)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_NostrMentionCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_NostrMentionCopyWith(MarkdownInlineFfi_NostrMention value, $Res Function(MarkdownInlineFfi_NostrMention) _then) = _$MarkdownInlineFfi_NostrMentionCopyWithImpl;
@useResult
$Res call({
 MarkdownNostrEntityFfi entity
});




}
/// @nodoc
class _$MarkdownInlineFfi_NostrMentionCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_NostrMentionCopyWith<$Res> {
  _$MarkdownInlineFfi_NostrMentionCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_NostrMention _self;
  final $Res Function(MarkdownInlineFfi_NostrMention) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entity = null,}) {
  return _then(MarkdownInlineFfi_NostrMention(
entity: null == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as MarkdownNostrEntityFfi,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_NostrUri extends MarkdownInlineFfi {
  const MarkdownInlineFfi_NostrUri({required this.entity}): super._();
  

 final  MarkdownNostrEntityFfi entity;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_NostrUriCopyWith<MarkdownInlineFfi_NostrUri> get copyWith => _$MarkdownInlineFfi_NostrUriCopyWithImpl<MarkdownInlineFfi_NostrUri>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_NostrUri&&(identical(other.entity, entity) || other.entity == entity));
}


@override
int get hashCode => Object.hash(runtimeType,entity);

@override
String toString() {
  return 'MarkdownInlineFfi.nostrUri(entity: $entity)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_NostrUriCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_NostrUriCopyWith(MarkdownInlineFfi_NostrUri value, $Res Function(MarkdownInlineFfi_NostrUri) _then) = _$MarkdownInlineFfi_NostrUriCopyWithImpl;
@useResult
$Res call({
 MarkdownNostrEntityFfi entity
});




}
/// @nodoc
class _$MarkdownInlineFfi_NostrUriCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_NostrUriCopyWith<$Res> {
  _$MarkdownInlineFfi_NostrUriCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_NostrUri _self;
  final $Res Function(MarkdownInlineFfi_NostrUri) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entity = null,}) {
  return _then(MarkdownInlineFfi_NostrUri(
entity: null == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as MarkdownNostrEntityFfi,
  ));
}


}

/// @nodoc


class MarkdownInlineFfi_Timestamp extends MarkdownInlineFfi {
  const MarkdownInlineFfi_Timestamp({required this.unixSeconds, required this.style}): super._();
  

 final  PlatformInt64 unixSeconds;
 final  MarkdownTimestampStyleFfi style;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownInlineFfi_TimestampCopyWith<MarkdownInlineFfi_Timestamp> get copyWith => _$MarkdownInlineFfi_TimestampCopyWithImpl<MarkdownInlineFfi_Timestamp>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownInlineFfi_Timestamp&&(identical(other.unixSeconds, unixSeconds) || other.unixSeconds == unixSeconds)&&(identical(other.style, style) || other.style == style));
}


@override
int get hashCode => Object.hash(runtimeType,unixSeconds,style);

@override
String toString() {
  return 'MarkdownInlineFfi.timestamp(unixSeconds: $unixSeconds, style: $style)';
}


}

/// @nodoc
abstract mixin class $MarkdownInlineFfi_TimestampCopyWith<$Res> implements $MarkdownInlineFfiCopyWith<$Res> {
  factory $MarkdownInlineFfi_TimestampCopyWith(MarkdownInlineFfi_Timestamp value, $Res Function(MarkdownInlineFfi_Timestamp) _then) = _$MarkdownInlineFfi_TimestampCopyWithImpl;
@useResult
$Res call({
 PlatformInt64 unixSeconds, MarkdownTimestampStyleFfi style
});




}
/// @nodoc
class _$MarkdownInlineFfi_TimestampCopyWithImpl<$Res>
    implements $MarkdownInlineFfi_TimestampCopyWith<$Res> {
  _$MarkdownInlineFfi_TimestampCopyWithImpl(this._self, this._then);

  final MarkdownInlineFfi_Timestamp _self;
  final $Res Function(MarkdownInlineFfi_Timestamp) _then;

/// Create a copy of MarkdownInlineFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? unixSeconds = null,Object? style = null,}) {
  return _then(MarkdownInlineFfi_Timestamp(
unixSeconds: null == unixSeconds ? _self.unixSeconds : unixSeconds // ignore: cast_nullable_to_non_nullable
as PlatformInt64,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as MarkdownTimestampStyleFfi,
  ));
}


}

/// @nodoc
mixin _$MarkdownListKindFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownListKindFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarkdownListKindFfi()';
}


}

/// @nodoc
class $MarkdownListKindFfiCopyWith<$Res>  {
$MarkdownListKindFfiCopyWith(MarkdownListKindFfi _, $Res Function(MarkdownListKindFfi) __);
}


/// Adds pattern-matching-related methods to [MarkdownListKindFfi].
extension MarkdownListKindFfiPatterns on MarkdownListKindFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarkdownListKindFfi_Bullet value)?  bullet,TResult Function( MarkdownListKindFfi_Ordered value)?  ordered,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarkdownListKindFfi_Bullet() when bullet != null:
return bullet(_that);case MarkdownListKindFfi_Ordered() when ordered != null:
return ordered(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarkdownListKindFfi_Bullet value)  bullet,required TResult Function( MarkdownListKindFfi_Ordered value)  ordered,}){
final _that = this;
switch (_that) {
case MarkdownListKindFfi_Bullet():
return bullet(_that);case MarkdownListKindFfi_Ordered():
return ordered(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarkdownListKindFfi_Bullet value)?  bullet,TResult? Function( MarkdownListKindFfi_Ordered value)?  ordered,}){
final _that = this;
switch (_that) {
case MarkdownListKindFfi_Bullet() when bullet != null:
return bullet(_that);case MarkdownListKindFfi_Ordered() when ordered != null:
return ordered(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String marker)?  bullet,TResult Function( int start,  String delimiter)?  ordered,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarkdownListKindFfi_Bullet() when bullet != null:
return bullet(_that.marker);case MarkdownListKindFfi_Ordered() when ordered != null:
return ordered(_that.start,_that.delimiter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String marker)  bullet,required TResult Function( int start,  String delimiter)  ordered,}) {final _that = this;
switch (_that) {
case MarkdownListKindFfi_Bullet():
return bullet(_that.marker);case MarkdownListKindFfi_Ordered():
return ordered(_that.start,_that.delimiter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String marker)?  bullet,TResult? Function( int start,  String delimiter)?  ordered,}) {final _that = this;
switch (_that) {
case MarkdownListKindFfi_Bullet() when bullet != null:
return bullet(_that.marker);case MarkdownListKindFfi_Ordered() when ordered != null:
return ordered(_that.start,_that.delimiter);case _:
  return null;

}
}

}

/// @nodoc


class MarkdownListKindFfi_Bullet extends MarkdownListKindFfi {
  const MarkdownListKindFfi_Bullet({required this.marker}): super._();
  

 final  String marker;

/// Create a copy of MarkdownListKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownListKindFfi_BulletCopyWith<MarkdownListKindFfi_Bullet> get copyWith => _$MarkdownListKindFfi_BulletCopyWithImpl<MarkdownListKindFfi_Bullet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownListKindFfi_Bullet&&(identical(other.marker, marker) || other.marker == marker));
}


@override
int get hashCode => Object.hash(runtimeType,marker);

@override
String toString() {
  return 'MarkdownListKindFfi.bullet(marker: $marker)';
}


}

/// @nodoc
abstract mixin class $MarkdownListKindFfi_BulletCopyWith<$Res> implements $MarkdownListKindFfiCopyWith<$Res> {
  factory $MarkdownListKindFfi_BulletCopyWith(MarkdownListKindFfi_Bullet value, $Res Function(MarkdownListKindFfi_Bullet) _then) = _$MarkdownListKindFfi_BulletCopyWithImpl;
@useResult
$Res call({
 String marker
});




}
/// @nodoc
class _$MarkdownListKindFfi_BulletCopyWithImpl<$Res>
    implements $MarkdownListKindFfi_BulletCopyWith<$Res> {
  _$MarkdownListKindFfi_BulletCopyWithImpl(this._self, this._then);

  final MarkdownListKindFfi_Bullet _self;
  final $Res Function(MarkdownListKindFfi_Bullet) _then;

/// Create a copy of MarkdownListKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? marker = null,}) {
  return _then(MarkdownListKindFfi_Bullet(
marker: null == marker ? _self.marker : marker // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkdownListKindFfi_Ordered extends MarkdownListKindFfi {
  const MarkdownListKindFfi_Ordered({required this.start, required this.delimiter}): super._();
  

 final  int start;
 final  String delimiter;

/// Create a copy of MarkdownListKindFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkdownListKindFfi_OrderedCopyWith<MarkdownListKindFfi_Ordered> get copyWith => _$MarkdownListKindFfi_OrderedCopyWithImpl<MarkdownListKindFfi_Ordered>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkdownListKindFfi_Ordered&&(identical(other.start, start) || other.start == start)&&(identical(other.delimiter, delimiter) || other.delimiter == delimiter));
}


@override
int get hashCode => Object.hash(runtimeType,start,delimiter);

@override
String toString() {
  return 'MarkdownListKindFfi.ordered(start: $start, delimiter: $delimiter)';
}


}

/// @nodoc
abstract mixin class $MarkdownListKindFfi_OrderedCopyWith<$Res> implements $MarkdownListKindFfiCopyWith<$Res> {
  factory $MarkdownListKindFfi_OrderedCopyWith(MarkdownListKindFfi_Ordered value, $Res Function(MarkdownListKindFfi_Ordered) _then) = _$MarkdownListKindFfi_OrderedCopyWithImpl;
@useResult
$Res call({
 int start, String delimiter
});




}
/// @nodoc
class _$MarkdownListKindFfi_OrderedCopyWithImpl<$Res>
    implements $MarkdownListKindFfi_OrderedCopyWith<$Res> {
  _$MarkdownListKindFfi_OrderedCopyWithImpl(this._self, this._then);

  final MarkdownListKindFfi_Ordered _self;
  final $Res Function(MarkdownListKindFfi_Ordered) _then;

/// Create a copy of MarkdownListKindFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? start = null,Object? delimiter = null,}) {
  return _then(MarkdownListKindFfi_Ordered(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int,delimiter: null == delimiter ? _self.delimiter : delimiter // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MarmotEventFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotEventFfi()';
}


}

/// @nodoc
class $MarmotEventFfiCopyWith<$Res>  {
$MarmotEventFfiCopyWith(MarmotEventFfi _, $Res Function(MarmotEventFfi) __);
}


/// Adds pattern-matching-related methods to [MarmotEventFfi].
extension MarmotEventFfiPatterns on MarmotEventFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarmotEventFfi_GroupJoined value)?  groupJoined,TResult Function( MarmotEventFfi_GroupStateUpdated value)?  groupStateUpdated,TResult Function( MarmotEventFfi_MessageReceived value)?  messageReceived,TResult Function( MarmotEventFfi_ProjectionUpdated value)?  projectionUpdated,TResult Function( MarmotEventFfi_GroupEvent value)?  groupEvent,TResult Function( MarmotEventFfi_AccountError value)?  accountError,TResult Function( MarmotEventFfi_WelcomeDeliveryPending value)?  welcomeDeliveryPending,TResult Function( MarmotEventFfi_InviteDeliveryChanged value)?  inviteDeliveryChanged,TResult Function( MarmotEventFfi_EpochStallEscalated value)?  epochStallEscalated,TResult Function( MarmotEventFfi_GroupChangeSuperseded value)?  groupChangeSuperseded,TResult Function( MarmotEventFfi_HistoryNoticesChanged value)?  historyNoticesChanged,TResult Function( MarmotEventFfi_LinkedDevicesChanged value)?  linkedDevicesChanged,TResult Function( MarmotEventFfi_KeyPackageRefreshOverdueChanged value)?  keyPackageRefreshOverdueChanged,TResult Function( MarmotEventFfi_RelayHealthChanged value)?  relayHealthChanged,TResult Function( MarmotEventFfi_UnrecognizedSignInsChanged value)?  unrecognizedSignInsChanged,TResult Function( MarmotEventFfi_CompromiseWarningChanged value)?  compromiseWarningChanged,TResult Function( MarmotEventFfi_DeviceLinkChanged value)?  deviceLinkChanged,TResult Function( MarmotEventFfi_ChatHistoryImportsChanged value)?  chatHistoryImportsChanged,TResult Function( MarmotEventFfi_RecoveryStatusChanged value)?  recoveryStatusChanged,TResult Function( MarmotEventFfi_DeviceUnlinked value)?  deviceUnlinked,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarmotEventFfi_GroupJoined() when groupJoined != null:
return groupJoined(_that);case MarmotEventFfi_GroupStateUpdated() when groupStateUpdated != null:
return groupStateUpdated(_that);case MarmotEventFfi_MessageReceived() when messageReceived != null:
return messageReceived(_that);case MarmotEventFfi_ProjectionUpdated() when projectionUpdated != null:
return projectionUpdated(_that);case MarmotEventFfi_GroupEvent() when groupEvent != null:
return groupEvent(_that);case MarmotEventFfi_AccountError() when accountError != null:
return accountError(_that);case MarmotEventFfi_WelcomeDeliveryPending() when welcomeDeliveryPending != null:
return welcomeDeliveryPending(_that);case MarmotEventFfi_InviteDeliveryChanged() when inviteDeliveryChanged != null:
return inviteDeliveryChanged(_that);case MarmotEventFfi_EpochStallEscalated() when epochStallEscalated != null:
return epochStallEscalated(_that);case MarmotEventFfi_GroupChangeSuperseded() when groupChangeSuperseded != null:
return groupChangeSuperseded(_that);case MarmotEventFfi_HistoryNoticesChanged() when historyNoticesChanged != null:
return historyNoticesChanged(_that);case MarmotEventFfi_LinkedDevicesChanged() when linkedDevicesChanged != null:
return linkedDevicesChanged(_that);case MarmotEventFfi_KeyPackageRefreshOverdueChanged() when keyPackageRefreshOverdueChanged != null:
return keyPackageRefreshOverdueChanged(_that);case MarmotEventFfi_RelayHealthChanged() when relayHealthChanged != null:
return relayHealthChanged(_that);case MarmotEventFfi_UnrecognizedSignInsChanged() when unrecognizedSignInsChanged != null:
return unrecognizedSignInsChanged(_that);case MarmotEventFfi_CompromiseWarningChanged() when compromiseWarningChanged != null:
return compromiseWarningChanged(_that);case MarmotEventFfi_DeviceLinkChanged() when deviceLinkChanged != null:
return deviceLinkChanged(_that);case MarmotEventFfi_ChatHistoryImportsChanged() when chatHistoryImportsChanged != null:
return chatHistoryImportsChanged(_that);case MarmotEventFfi_RecoveryStatusChanged() when recoveryStatusChanged != null:
return recoveryStatusChanged(_that);case MarmotEventFfi_DeviceUnlinked() when deviceUnlinked != null:
return deviceUnlinked(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarmotEventFfi_GroupJoined value)  groupJoined,required TResult Function( MarmotEventFfi_GroupStateUpdated value)  groupStateUpdated,required TResult Function( MarmotEventFfi_MessageReceived value)  messageReceived,required TResult Function( MarmotEventFfi_ProjectionUpdated value)  projectionUpdated,required TResult Function( MarmotEventFfi_GroupEvent value)  groupEvent,required TResult Function( MarmotEventFfi_AccountError value)  accountError,required TResult Function( MarmotEventFfi_WelcomeDeliveryPending value)  welcomeDeliveryPending,required TResult Function( MarmotEventFfi_InviteDeliveryChanged value)  inviteDeliveryChanged,required TResult Function( MarmotEventFfi_EpochStallEscalated value)  epochStallEscalated,required TResult Function( MarmotEventFfi_GroupChangeSuperseded value)  groupChangeSuperseded,required TResult Function( MarmotEventFfi_HistoryNoticesChanged value)  historyNoticesChanged,required TResult Function( MarmotEventFfi_LinkedDevicesChanged value)  linkedDevicesChanged,required TResult Function( MarmotEventFfi_KeyPackageRefreshOverdueChanged value)  keyPackageRefreshOverdueChanged,required TResult Function( MarmotEventFfi_RelayHealthChanged value)  relayHealthChanged,required TResult Function( MarmotEventFfi_UnrecognizedSignInsChanged value)  unrecognizedSignInsChanged,required TResult Function( MarmotEventFfi_CompromiseWarningChanged value)  compromiseWarningChanged,required TResult Function( MarmotEventFfi_DeviceLinkChanged value)  deviceLinkChanged,required TResult Function( MarmotEventFfi_ChatHistoryImportsChanged value)  chatHistoryImportsChanged,required TResult Function( MarmotEventFfi_RecoveryStatusChanged value)  recoveryStatusChanged,required TResult Function( MarmotEventFfi_DeviceUnlinked value)  deviceUnlinked,}){
final _that = this;
switch (_that) {
case MarmotEventFfi_GroupJoined():
return groupJoined(_that);case MarmotEventFfi_GroupStateUpdated():
return groupStateUpdated(_that);case MarmotEventFfi_MessageReceived():
return messageReceived(_that);case MarmotEventFfi_ProjectionUpdated():
return projectionUpdated(_that);case MarmotEventFfi_GroupEvent():
return groupEvent(_that);case MarmotEventFfi_AccountError():
return accountError(_that);case MarmotEventFfi_WelcomeDeliveryPending():
return welcomeDeliveryPending(_that);case MarmotEventFfi_InviteDeliveryChanged():
return inviteDeliveryChanged(_that);case MarmotEventFfi_EpochStallEscalated():
return epochStallEscalated(_that);case MarmotEventFfi_GroupChangeSuperseded():
return groupChangeSuperseded(_that);case MarmotEventFfi_HistoryNoticesChanged():
return historyNoticesChanged(_that);case MarmotEventFfi_LinkedDevicesChanged():
return linkedDevicesChanged(_that);case MarmotEventFfi_KeyPackageRefreshOverdueChanged():
return keyPackageRefreshOverdueChanged(_that);case MarmotEventFfi_RelayHealthChanged():
return relayHealthChanged(_that);case MarmotEventFfi_UnrecognizedSignInsChanged():
return unrecognizedSignInsChanged(_that);case MarmotEventFfi_CompromiseWarningChanged():
return compromiseWarningChanged(_that);case MarmotEventFfi_DeviceLinkChanged():
return deviceLinkChanged(_that);case MarmotEventFfi_ChatHistoryImportsChanged():
return chatHistoryImportsChanged(_that);case MarmotEventFfi_RecoveryStatusChanged():
return recoveryStatusChanged(_that);case MarmotEventFfi_DeviceUnlinked():
return deviceUnlinked(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarmotEventFfi_GroupJoined value)?  groupJoined,TResult? Function( MarmotEventFfi_GroupStateUpdated value)?  groupStateUpdated,TResult? Function( MarmotEventFfi_MessageReceived value)?  messageReceived,TResult? Function( MarmotEventFfi_ProjectionUpdated value)?  projectionUpdated,TResult? Function( MarmotEventFfi_GroupEvent value)?  groupEvent,TResult? Function( MarmotEventFfi_AccountError value)?  accountError,TResult? Function( MarmotEventFfi_WelcomeDeliveryPending value)?  welcomeDeliveryPending,TResult? Function( MarmotEventFfi_InviteDeliveryChanged value)?  inviteDeliveryChanged,TResult? Function( MarmotEventFfi_EpochStallEscalated value)?  epochStallEscalated,TResult? Function( MarmotEventFfi_GroupChangeSuperseded value)?  groupChangeSuperseded,TResult? Function( MarmotEventFfi_HistoryNoticesChanged value)?  historyNoticesChanged,TResult? Function( MarmotEventFfi_LinkedDevicesChanged value)?  linkedDevicesChanged,TResult? Function( MarmotEventFfi_KeyPackageRefreshOverdueChanged value)?  keyPackageRefreshOverdueChanged,TResult? Function( MarmotEventFfi_RelayHealthChanged value)?  relayHealthChanged,TResult? Function( MarmotEventFfi_UnrecognizedSignInsChanged value)?  unrecognizedSignInsChanged,TResult? Function( MarmotEventFfi_CompromiseWarningChanged value)?  compromiseWarningChanged,TResult? Function( MarmotEventFfi_DeviceLinkChanged value)?  deviceLinkChanged,TResult? Function( MarmotEventFfi_ChatHistoryImportsChanged value)?  chatHistoryImportsChanged,TResult? Function( MarmotEventFfi_RecoveryStatusChanged value)?  recoveryStatusChanged,TResult? Function( MarmotEventFfi_DeviceUnlinked value)?  deviceUnlinked,}){
final _that = this;
switch (_that) {
case MarmotEventFfi_GroupJoined() when groupJoined != null:
return groupJoined(_that);case MarmotEventFfi_GroupStateUpdated() when groupStateUpdated != null:
return groupStateUpdated(_that);case MarmotEventFfi_MessageReceived() when messageReceived != null:
return messageReceived(_that);case MarmotEventFfi_ProjectionUpdated() when projectionUpdated != null:
return projectionUpdated(_that);case MarmotEventFfi_GroupEvent() when groupEvent != null:
return groupEvent(_that);case MarmotEventFfi_AccountError() when accountError != null:
return accountError(_that);case MarmotEventFfi_WelcomeDeliveryPending() when welcomeDeliveryPending != null:
return welcomeDeliveryPending(_that);case MarmotEventFfi_InviteDeliveryChanged() when inviteDeliveryChanged != null:
return inviteDeliveryChanged(_that);case MarmotEventFfi_EpochStallEscalated() when epochStallEscalated != null:
return epochStallEscalated(_that);case MarmotEventFfi_GroupChangeSuperseded() when groupChangeSuperseded != null:
return groupChangeSuperseded(_that);case MarmotEventFfi_HistoryNoticesChanged() when historyNoticesChanged != null:
return historyNoticesChanged(_that);case MarmotEventFfi_LinkedDevicesChanged() when linkedDevicesChanged != null:
return linkedDevicesChanged(_that);case MarmotEventFfi_KeyPackageRefreshOverdueChanged() when keyPackageRefreshOverdueChanged != null:
return keyPackageRefreshOverdueChanged(_that);case MarmotEventFfi_RelayHealthChanged() when relayHealthChanged != null:
return relayHealthChanged(_that);case MarmotEventFfi_UnrecognizedSignInsChanged() when unrecognizedSignInsChanged != null:
return unrecognizedSignInsChanged(_that);case MarmotEventFfi_CompromiseWarningChanged() when compromiseWarningChanged != null:
return compromiseWarningChanged(_that);case MarmotEventFfi_DeviceLinkChanged() when deviceLinkChanged != null:
return deviceLinkChanged(_that);case MarmotEventFfi_ChatHistoryImportsChanged() when chatHistoryImportsChanged != null:
return chatHistoryImportsChanged(_that);case MarmotEventFfi_RecoveryStatusChanged() when recoveryStatusChanged != null:
return recoveryStatusChanged(_that);case MarmotEventFfi_DeviceUnlinked() when deviceUnlinked != null:
return deviceUnlinked(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex)?  groupJoined,TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex)?  groupStateUpdated,TResult Function( RuntimeMessageReceivedFfi received)?  messageReceived,TResult Function( RuntimeProjectionUpdateFfi update)?  projectionUpdated,TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex,  GroupEventKindFfi event)?  groupEvent,TResult Function( String accountIdHex,  String accountLabel,  String message)?  accountError,TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex,  String messageIdHex,  String recipientHex,  EventSizeClassFfi? sizeClass)?  welcomeDeliveryPending,TResult Function( String accountIdHex,  String accountLabel,  InviteDeliveryFfi delivery)?  inviteDeliveryChanged,TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex,  BigInt stalledEpoch,  int arms)?  epochStallEscalated,TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex,  String commitIdHex,  String kind,  String outcome,  String reason)?  groupChangeSuperseded,TResult Function( String accountIdHex,  String accountLabel)?  historyNoticesChanged,TResult Function( String accountIdHex,  String accountLabel)?  linkedDevicesChanged,TResult Function( String accountIdHex,  String accountLabel)?  keyPackageRefreshOverdueChanged,TResult Function( String accountIdHex,  String accountLabel)?  relayHealthChanged,TResult Function( String accountIdHex,  String accountLabel)?  unrecognizedSignInsChanged,TResult Function( String accountIdHex,  String accountLabel)?  compromiseWarningChanged,TResult Function( String accountIdHex,  String accountLabel)?  deviceLinkChanged,TResult Function( String accountIdHex,  String accountLabel)?  chatHistoryImportsChanged,TResult Function( String accountIdHex,  String accountLabel)?  recoveryStatusChanged,TResult Function( String accountIdHex,  String accountLabel)?  deviceUnlinked,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarmotEventFfi_GroupJoined() when groupJoined != null:
return groupJoined(_that.accountIdHex,_that.accountLabel,_that.groupIdHex);case MarmotEventFfi_GroupStateUpdated() when groupStateUpdated != null:
return groupStateUpdated(_that.accountIdHex,_that.accountLabel,_that.groupIdHex);case MarmotEventFfi_MessageReceived() when messageReceived != null:
return messageReceived(_that.received);case MarmotEventFfi_ProjectionUpdated() when projectionUpdated != null:
return projectionUpdated(_that.update);case MarmotEventFfi_GroupEvent() when groupEvent != null:
return groupEvent(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.event);case MarmotEventFfi_AccountError() when accountError != null:
return accountError(_that.accountIdHex,_that.accountLabel,_that.message);case MarmotEventFfi_WelcomeDeliveryPending() when welcomeDeliveryPending != null:
return welcomeDeliveryPending(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.messageIdHex,_that.recipientHex,_that.sizeClass);case MarmotEventFfi_InviteDeliveryChanged() when inviteDeliveryChanged != null:
return inviteDeliveryChanged(_that.accountIdHex,_that.accountLabel,_that.delivery);case MarmotEventFfi_EpochStallEscalated() when epochStallEscalated != null:
return epochStallEscalated(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.stalledEpoch,_that.arms);case MarmotEventFfi_GroupChangeSuperseded() when groupChangeSuperseded != null:
return groupChangeSuperseded(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.commitIdHex,_that.kind,_that.outcome,_that.reason);case MarmotEventFfi_HistoryNoticesChanged() when historyNoticesChanged != null:
return historyNoticesChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_LinkedDevicesChanged() when linkedDevicesChanged != null:
return linkedDevicesChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_KeyPackageRefreshOverdueChanged() when keyPackageRefreshOverdueChanged != null:
return keyPackageRefreshOverdueChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_RelayHealthChanged() when relayHealthChanged != null:
return relayHealthChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_UnrecognizedSignInsChanged() when unrecognizedSignInsChanged != null:
return unrecognizedSignInsChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_CompromiseWarningChanged() when compromiseWarningChanged != null:
return compromiseWarningChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_DeviceLinkChanged() when deviceLinkChanged != null:
return deviceLinkChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_ChatHistoryImportsChanged() when chatHistoryImportsChanged != null:
return chatHistoryImportsChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_RecoveryStatusChanged() when recoveryStatusChanged != null:
return recoveryStatusChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_DeviceUnlinked() when deviceUnlinked != null:
return deviceUnlinked(_that.accountIdHex,_that.accountLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex)  groupJoined,required TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex)  groupStateUpdated,required TResult Function( RuntimeMessageReceivedFfi received)  messageReceived,required TResult Function( RuntimeProjectionUpdateFfi update)  projectionUpdated,required TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex,  GroupEventKindFfi event)  groupEvent,required TResult Function( String accountIdHex,  String accountLabel,  String message)  accountError,required TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex,  String messageIdHex,  String recipientHex,  EventSizeClassFfi? sizeClass)  welcomeDeliveryPending,required TResult Function( String accountIdHex,  String accountLabel,  InviteDeliveryFfi delivery)  inviteDeliveryChanged,required TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex,  BigInt stalledEpoch,  int arms)  epochStallEscalated,required TResult Function( String accountIdHex,  String accountLabel,  String groupIdHex,  String commitIdHex,  String kind,  String outcome,  String reason)  groupChangeSuperseded,required TResult Function( String accountIdHex,  String accountLabel)  historyNoticesChanged,required TResult Function( String accountIdHex,  String accountLabel)  linkedDevicesChanged,required TResult Function( String accountIdHex,  String accountLabel)  keyPackageRefreshOverdueChanged,required TResult Function( String accountIdHex,  String accountLabel)  relayHealthChanged,required TResult Function( String accountIdHex,  String accountLabel)  unrecognizedSignInsChanged,required TResult Function( String accountIdHex,  String accountLabel)  compromiseWarningChanged,required TResult Function( String accountIdHex,  String accountLabel)  deviceLinkChanged,required TResult Function( String accountIdHex,  String accountLabel)  chatHistoryImportsChanged,required TResult Function( String accountIdHex,  String accountLabel)  recoveryStatusChanged,required TResult Function( String accountIdHex,  String accountLabel)  deviceUnlinked,}) {final _that = this;
switch (_that) {
case MarmotEventFfi_GroupJoined():
return groupJoined(_that.accountIdHex,_that.accountLabel,_that.groupIdHex);case MarmotEventFfi_GroupStateUpdated():
return groupStateUpdated(_that.accountIdHex,_that.accountLabel,_that.groupIdHex);case MarmotEventFfi_MessageReceived():
return messageReceived(_that.received);case MarmotEventFfi_ProjectionUpdated():
return projectionUpdated(_that.update);case MarmotEventFfi_GroupEvent():
return groupEvent(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.event);case MarmotEventFfi_AccountError():
return accountError(_that.accountIdHex,_that.accountLabel,_that.message);case MarmotEventFfi_WelcomeDeliveryPending():
return welcomeDeliveryPending(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.messageIdHex,_that.recipientHex,_that.sizeClass);case MarmotEventFfi_InviteDeliveryChanged():
return inviteDeliveryChanged(_that.accountIdHex,_that.accountLabel,_that.delivery);case MarmotEventFfi_EpochStallEscalated():
return epochStallEscalated(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.stalledEpoch,_that.arms);case MarmotEventFfi_GroupChangeSuperseded():
return groupChangeSuperseded(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.commitIdHex,_that.kind,_that.outcome,_that.reason);case MarmotEventFfi_HistoryNoticesChanged():
return historyNoticesChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_LinkedDevicesChanged():
return linkedDevicesChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_KeyPackageRefreshOverdueChanged():
return keyPackageRefreshOverdueChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_RelayHealthChanged():
return relayHealthChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_UnrecognizedSignInsChanged():
return unrecognizedSignInsChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_CompromiseWarningChanged():
return compromiseWarningChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_DeviceLinkChanged():
return deviceLinkChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_ChatHistoryImportsChanged():
return chatHistoryImportsChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_RecoveryStatusChanged():
return recoveryStatusChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_DeviceUnlinked():
return deviceUnlinked(_that.accountIdHex,_that.accountLabel);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String accountIdHex,  String accountLabel,  String groupIdHex)?  groupJoined,TResult? Function( String accountIdHex,  String accountLabel,  String groupIdHex)?  groupStateUpdated,TResult? Function( RuntimeMessageReceivedFfi received)?  messageReceived,TResult? Function( RuntimeProjectionUpdateFfi update)?  projectionUpdated,TResult? Function( String accountIdHex,  String accountLabel,  String groupIdHex,  GroupEventKindFfi event)?  groupEvent,TResult? Function( String accountIdHex,  String accountLabel,  String message)?  accountError,TResult? Function( String accountIdHex,  String accountLabel,  String groupIdHex,  String messageIdHex,  String recipientHex,  EventSizeClassFfi? sizeClass)?  welcomeDeliveryPending,TResult? Function( String accountIdHex,  String accountLabel,  InviteDeliveryFfi delivery)?  inviteDeliveryChanged,TResult? Function( String accountIdHex,  String accountLabel,  String groupIdHex,  BigInt stalledEpoch,  int arms)?  epochStallEscalated,TResult? Function( String accountIdHex,  String accountLabel,  String groupIdHex,  String commitIdHex,  String kind,  String outcome,  String reason)?  groupChangeSuperseded,TResult? Function( String accountIdHex,  String accountLabel)?  historyNoticesChanged,TResult? Function( String accountIdHex,  String accountLabel)?  linkedDevicesChanged,TResult? Function( String accountIdHex,  String accountLabel)?  keyPackageRefreshOverdueChanged,TResult? Function( String accountIdHex,  String accountLabel)?  relayHealthChanged,TResult? Function( String accountIdHex,  String accountLabel)?  unrecognizedSignInsChanged,TResult? Function( String accountIdHex,  String accountLabel)?  compromiseWarningChanged,TResult? Function( String accountIdHex,  String accountLabel)?  deviceLinkChanged,TResult? Function( String accountIdHex,  String accountLabel)?  chatHistoryImportsChanged,TResult? Function( String accountIdHex,  String accountLabel)?  recoveryStatusChanged,TResult? Function( String accountIdHex,  String accountLabel)?  deviceUnlinked,}) {final _that = this;
switch (_that) {
case MarmotEventFfi_GroupJoined() when groupJoined != null:
return groupJoined(_that.accountIdHex,_that.accountLabel,_that.groupIdHex);case MarmotEventFfi_GroupStateUpdated() when groupStateUpdated != null:
return groupStateUpdated(_that.accountIdHex,_that.accountLabel,_that.groupIdHex);case MarmotEventFfi_MessageReceived() when messageReceived != null:
return messageReceived(_that.received);case MarmotEventFfi_ProjectionUpdated() when projectionUpdated != null:
return projectionUpdated(_that.update);case MarmotEventFfi_GroupEvent() when groupEvent != null:
return groupEvent(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.event);case MarmotEventFfi_AccountError() when accountError != null:
return accountError(_that.accountIdHex,_that.accountLabel,_that.message);case MarmotEventFfi_WelcomeDeliveryPending() when welcomeDeliveryPending != null:
return welcomeDeliveryPending(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.messageIdHex,_that.recipientHex,_that.sizeClass);case MarmotEventFfi_InviteDeliveryChanged() when inviteDeliveryChanged != null:
return inviteDeliveryChanged(_that.accountIdHex,_that.accountLabel,_that.delivery);case MarmotEventFfi_EpochStallEscalated() when epochStallEscalated != null:
return epochStallEscalated(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.stalledEpoch,_that.arms);case MarmotEventFfi_GroupChangeSuperseded() when groupChangeSuperseded != null:
return groupChangeSuperseded(_that.accountIdHex,_that.accountLabel,_that.groupIdHex,_that.commitIdHex,_that.kind,_that.outcome,_that.reason);case MarmotEventFfi_HistoryNoticesChanged() when historyNoticesChanged != null:
return historyNoticesChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_LinkedDevicesChanged() when linkedDevicesChanged != null:
return linkedDevicesChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_KeyPackageRefreshOverdueChanged() when keyPackageRefreshOverdueChanged != null:
return keyPackageRefreshOverdueChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_RelayHealthChanged() when relayHealthChanged != null:
return relayHealthChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_UnrecognizedSignInsChanged() when unrecognizedSignInsChanged != null:
return unrecognizedSignInsChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_CompromiseWarningChanged() when compromiseWarningChanged != null:
return compromiseWarningChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_DeviceLinkChanged() when deviceLinkChanged != null:
return deviceLinkChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_ChatHistoryImportsChanged() when chatHistoryImportsChanged != null:
return chatHistoryImportsChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_RecoveryStatusChanged() when recoveryStatusChanged != null:
return recoveryStatusChanged(_that.accountIdHex,_that.accountLabel);case MarmotEventFfi_DeviceUnlinked() when deviceUnlinked != null:
return deviceUnlinked(_that.accountIdHex,_that.accountLabel);case _:
  return null;

}
}

}

/// @nodoc


class MarmotEventFfi_GroupJoined extends MarmotEventFfi {
  const MarmotEventFfi_GroupJoined({required this.accountIdHex, required this.accountLabel, required this.groupIdHex}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;
 final  String groupIdHex;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_GroupJoinedCopyWith<MarmotEventFfi_GroupJoined> get copyWith => _$MarmotEventFfi_GroupJoinedCopyWithImpl<MarmotEventFfi_GroupJoined>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_GroupJoined&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel)&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel,groupIdHex);

@override
String toString() {
  return 'MarmotEventFfi.groupJoined(accountIdHex: $accountIdHex, accountLabel: $accountLabel, groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_GroupJoinedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_GroupJoinedCopyWith(MarmotEventFfi_GroupJoined value, $Res Function(MarmotEventFfi_GroupJoined) _then) = _$MarmotEventFfi_GroupJoinedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel, String groupIdHex
});




}
/// @nodoc
class _$MarmotEventFfi_GroupJoinedCopyWithImpl<$Res>
    implements $MarmotEventFfi_GroupJoinedCopyWith<$Res> {
  _$MarmotEventFfi_GroupJoinedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_GroupJoined _self;
  final $Res Function(MarmotEventFfi_GroupJoined) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,Object? groupIdHex = null,}) {
  return _then(MarmotEventFfi_GroupJoined(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_GroupStateUpdated extends MarmotEventFfi {
  const MarmotEventFfi_GroupStateUpdated({required this.accountIdHex, required this.accountLabel, required this.groupIdHex}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;
 final  String groupIdHex;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_GroupStateUpdatedCopyWith<MarmotEventFfi_GroupStateUpdated> get copyWith => _$MarmotEventFfi_GroupStateUpdatedCopyWithImpl<MarmotEventFfi_GroupStateUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_GroupStateUpdated&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel)&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel,groupIdHex);

@override
String toString() {
  return 'MarmotEventFfi.groupStateUpdated(accountIdHex: $accountIdHex, accountLabel: $accountLabel, groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_GroupStateUpdatedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_GroupStateUpdatedCopyWith(MarmotEventFfi_GroupStateUpdated value, $Res Function(MarmotEventFfi_GroupStateUpdated) _then) = _$MarmotEventFfi_GroupStateUpdatedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel, String groupIdHex
});




}
/// @nodoc
class _$MarmotEventFfi_GroupStateUpdatedCopyWithImpl<$Res>
    implements $MarmotEventFfi_GroupStateUpdatedCopyWith<$Res> {
  _$MarmotEventFfi_GroupStateUpdatedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_GroupStateUpdated _self;
  final $Res Function(MarmotEventFfi_GroupStateUpdated) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,Object? groupIdHex = null,}) {
  return _then(MarmotEventFfi_GroupStateUpdated(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_MessageReceived extends MarmotEventFfi {
  const MarmotEventFfi_MessageReceived({required this.received}): super._();
  

 final  RuntimeMessageReceivedFfi received;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_MessageReceivedCopyWith<MarmotEventFfi_MessageReceived> get copyWith => _$MarmotEventFfi_MessageReceivedCopyWithImpl<MarmotEventFfi_MessageReceived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_MessageReceived&&(identical(other.received, received) || other.received == received));
}


@override
int get hashCode => Object.hash(runtimeType,received);

@override
String toString() {
  return 'MarmotEventFfi.messageReceived(received: $received)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_MessageReceivedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_MessageReceivedCopyWith(MarmotEventFfi_MessageReceived value, $Res Function(MarmotEventFfi_MessageReceived) _then) = _$MarmotEventFfi_MessageReceivedCopyWithImpl;
@useResult
$Res call({
 RuntimeMessageReceivedFfi received
});




}
/// @nodoc
class _$MarmotEventFfi_MessageReceivedCopyWithImpl<$Res>
    implements $MarmotEventFfi_MessageReceivedCopyWith<$Res> {
  _$MarmotEventFfi_MessageReceivedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_MessageReceived _self;
  final $Res Function(MarmotEventFfi_MessageReceived) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? received = null,}) {
  return _then(MarmotEventFfi_MessageReceived(
received: null == received ? _self.received : received // ignore: cast_nullable_to_non_nullable
as RuntimeMessageReceivedFfi,
  ));
}


}

/// @nodoc


class MarmotEventFfi_ProjectionUpdated extends MarmotEventFfi {
  const MarmotEventFfi_ProjectionUpdated({required this.update}): super._();
  

 final  RuntimeProjectionUpdateFfi update;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_ProjectionUpdatedCopyWith<MarmotEventFfi_ProjectionUpdated> get copyWith => _$MarmotEventFfi_ProjectionUpdatedCopyWithImpl<MarmotEventFfi_ProjectionUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_ProjectionUpdated&&(identical(other.update, update) || other.update == update));
}


@override
int get hashCode => Object.hash(runtimeType,update);

@override
String toString() {
  return 'MarmotEventFfi.projectionUpdated(update: $update)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_ProjectionUpdatedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_ProjectionUpdatedCopyWith(MarmotEventFfi_ProjectionUpdated value, $Res Function(MarmotEventFfi_ProjectionUpdated) _then) = _$MarmotEventFfi_ProjectionUpdatedCopyWithImpl;
@useResult
$Res call({
 RuntimeProjectionUpdateFfi update
});




}
/// @nodoc
class _$MarmotEventFfi_ProjectionUpdatedCopyWithImpl<$Res>
    implements $MarmotEventFfi_ProjectionUpdatedCopyWith<$Res> {
  _$MarmotEventFfi_ProjectionUpdatedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_ProjectionUpdated _self;
  final $Res Function(MarmotEventFfi_ProjectionUpdated) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? update = null,}) {
  return _then(MarmotEventFfi_ProjectionUpdated(
update: null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as RuntimeProjectionUpdateFfi,
  ));
}


}

/// @nodoc


class MarmotEventFfi_GroupEvent extends MarmotEventFfi {
  const MarmotEventFfi_GroupEvent({required this.accountIdHex, required this.accountLabel, required this.groupIdHex, required this.event}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;
 final  String groupIdHex;
 final  GroupEventKindFfi event;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_GroupEventCopyWith<MarmotEventFfi_GroupEvent> get copyWith => _$MarmotEventFfi_GroupEventCopyWithImpl<MarmotEventFfi_GroupEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_GroupEvent&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel)&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&(identical(other.event, event) || other.event == event));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel,groupIdHex,event);

@override
String toString() {
  return 'MarmotEventFfi.groupEvent(accountIdHex: $accountIdHex, accountLabel: $accountLabel, groupIdHex: $groupIdHex, event: $event)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_GroupEventCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_GroupEventCopyWith(MarmotEventFfi_GroupEvent value, $Res Function(MarmotEventFfi_GroupEvent) _then) = _$MarmotEventFfi_GroupEventCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel, String groupIdHex, GroupEventKindFfi event
});


$GroupEventKindFfiCopyWith<$Res> get event;

}
/// @nodoc
class _$MarmotEventFfi_GroupEventCopyWithImpl<$Res>
    implements $MarmotEventFfi_GroupEventCopyWith<$Res> {
  _$MarmotEventFfi_GroupEventCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_GroupEvent _self;
  final $Res Function(MarmotEventFfi_GroupEvent) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,Object? groupIdHex = null,Object? event = null,}) {
  return _then(MarmotEventFfi_GroupEvent(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as GroupEventKindFfi,
  ));
}

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GroupEventKindFfiCopyWith<$Res> get event {
  
  return $GroupEventKindFfiCopyWith<$Res>(_self.event, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}

/// @nodoc


class MarmotEventFfi_AccountError extends MarmotEventFfi {
  const MarmotEventFfi_AccountError({required this.accountIdHex, required this.accountLabel, required this.message}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;
 final  String message;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_AccountErrorCopyWith<MarmotEventFfi_AccountError> get copyWith => _$MarmotEventFfi_AccountErrorCopyWithImpl<MarmotEventFfi_AccountError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_AccountError&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel,message);

@override
String toString() {
  return 'MarmotEventFfi.accountError(accountIdHex: $accountIdHex, accountLabel: $accountLabel, message: $message)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_AccountErrorCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_AccountErrorCopyWith(MarmotEventFfi_AccountError value, $Res Function(MarmotEventFfi_AccountError) _then) = _$MarmotEventFfi_AccountErrorCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel, String message
});




}
/// @nodoc
class _$MarmotEventFfi_AccountErrorCopyWithImpl<$Res>
    implements $MarmotEventFfi_AccountErrorCopyWith<$Res> {
  _$MarmotEventFfi_AccountErrorCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_AccountError _self;
  final $Res Function(MarmotEventFfi_AccountError) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,Object? message = null,}) {
  return _then(MarmotEventFfi_AccountError(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_WelcomeDeliveryPending extends MarmotEventFfi {
  const MarmotEventFfi_WelcomeDeliveryPending({required this.accountIdHex, required this.accountLabel, required this.groupIdHex, required this.messageIdHex, required this.recipientHex, this.sizeClass}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;
 final  String groupIdHex;
 final  String messageIdHex;
 final  String recipientHex;
/// Observed size refusal, not non-delivery evidence; earlier legacy
/// exposure can be unknown. None means Unknown. Query for later causes;
/// this notice remains once per process/Welcome.
 final  EventSizeClassFfi? sizeClass;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_WelcomeDeliveryPendingCopyWith<MarmotEventFfi_WelcomeDeliveryPending> get copyWith => _$MarmotEventFfi_WelcomeDeliveryPendingCopyWithImpl<MarmotEventFfi_WelcomeDeliveryPending>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_WelcomeDeliveryPending&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel)&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&(identical(other.messageIdHex, messageIdHex) || other.messageIdHex == messageIdHex)&&(identical(other.recipientHex, recipientHex) || other.recipientHex == recipientHex)&&(identical(other.sizeClass, sizeClass) || other.sizeClass == sizeClass));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel,groupIdHex,messageIdHex,recipientHex,sizeClass);

@override
String toString() {
  return 'MarmotEventFfi.welcomeDeliveryPending(accountIdHex: $accountIdHex, accountLabel: $accountLabel, groupIdHex: $groupIdHex, messageIdHex: $messageIdHex, recipientHex: $recipientHex, sizeClass: $sizeClass)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_WelcomeDeliveryPendingCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_WelcomeDeliveryPendingCopyWith(MarmotEventFfi_WelcomeDeliveryPending value, $Res Function(MarmotEventFfi_WelcomeDeliveryPending) _then) = _$MarmotEventFfi_WelcomeDeliveryPendingCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel, String groupIdHex, String messageIdHex, String recipientHex, EventSizeClassFfi? sizeClass
});




}
/// @nodoc
class _$MarmotEventFfi_WelcomeDeliveryPendingCopyWithImpl<$Res>
    implements $MarmotEventFfi_WelcomeDeliveryPendingCopyWith<$Res> {
  _$MarmotEventFfi_WelcomeDeliveryPendingCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_WelcomeDeliveryPending _self;
  final $Res Function(MarmotEventFfi_WelcomeDeliveryPending) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,Object? groupIdHex = null,Object? messageIdHex = null,Object? recipientHex = null,Object? sizeClass = freezed,}) {
  return _then(MarmotEventFfi_WelcomeDeliveryPending(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,messageIdHex: null == messageIdHex ? _self.messageIdHex : messageIdHex // ignore: cast_nullable_to_non_nullable
as String,recipientHex: null == recipientHex ? _self.recipientHex : recipientHex // ignore: cast_nullable_to_non_nullable
as String,sizeClass: freezed == sizeClass ? _self.sizeClass : sizeClass // ignore: cast_nullable_to_non_nullable
as EventSizeClassFfi?,
  ));
}


}

/// @nodoc


class MarmotEventFfi_InviteDeliveryChanged extends MarmotEventFfi {
  const MarmotEventFfi_InviteDeliveryChanged({required this.accountIdHex, required this.accountLabel, required this.delivery}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;
 final  InviteDeliveryFfi delivery;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_InviteDeliveryChangedCopyWith<MarmotEventFfi_InviteDeliveryChanged> get copyWith => _$MarmotEventFfi_InviteDeliveryChangedCopyWithImpl<MarmotEventFfi_InviteDeliveryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_InviteDeliveryChanged&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel)&&(identical(other.delivery, delivery) || other.delivery == delivery));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel,delivery);

@override
String toString() {
  return 'MarmotEventFfi.inviteDeliveryChanged(accountIdHex: $accountIdHex, accountLabel: $accountLabel, delivery: $delivery)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_InviteDeliveryChangedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_InviteDeliveryChangedCopyWith(MarmotEventFfi_InviteDeliveryChanged value, $Res Function(MarmotEventFfi_InviteDeliveryChanged) _then) = _$MarmotEventFfi_InviteDeliveryChangedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel, InviteDeliveryFfi delivery
});




}
/// @nodoc
class _$MarmotEventFfi_InviteDeliveryChangedCopyWithImpl<$Res>
    implements $MarmotEventFfi_InviteDeliveryChangedCopyWith<$Res> {
  _$MarmotEventFfi_InviteDeliveryChangedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_InviteDeliveryChanged _self;
  final $Res Function(MarmotEventFfi_InviteDeliveryChanged) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,Object? delivery = null,}) {
  return _then(MarmotEventFfi_InviteDeliveryChanged(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,delivery: null == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as InviteDeliveryFfi,
  ));
}


}

/// @nodoc


class MarmotEventFfi_EpochStallEscalated extends MarmotEventFfi {
  const MarmotEventFfi_EpochStallEscalated({required this.accountIdHex, required this.accountLabel, required this.groupIdHex, required this.stalledEpoch, required this.arms}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;
 final  String groupIdHex;
 final  BigInt stalledEpoch;
 final  int arms;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_EpochStallEscalatedCopyWith<MarmotEventFfi_EpochStallEscalated> get copyWith => _$MarmotEventFfi_EpochStallEscalatedCopyWithImpl<MarmotEventFfi_EpochStallEscalated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_EpochStallEscalated&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel)&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&(identical(other.stalledEpoch, stalledEpoch) || other.stalledEpoch == stalledEpoch)&&(identical(other.arms, arms) || other.arms == arms));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel,groupIdHex,stalledEpoch,arms);

@override
String toString() {
  return 'MarmotEventFfi.epochStallEscalated(accountIdHex: $accountIdHex, accountLabel: $accountLabel, groupIdHex: $groupIdHex, stalledEpoch: $stalledEpoch, arms: $arms)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_EpochStallEscalatedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_EpochStallEscalatedCopyWith(MarmotEventFfi_EpochStallEscalated value, $Res Function(MarmotEventFfi_EpochStallEscalated) _then) = _$MarmotEventFfi_EpochStallEscalatedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel, String groupIdHex, BigInt stalledEpoch, int arms
});




}
/// @nodoc
class _$MarmotEventFfi_EpochStallEscalatedCopyWithImpl<$Res>
    implements $MarmotEventFfi_EpochStallEscalatedCopyWith<$Res> {
  _$MarmotEventFfi_EpochStallEscalatedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_EpochStallEscalated _self;
  final $Res Function(MarmotEventFfi_EpochStallEscalated) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,Object? groupIdHex = null,Object? stalledEpoch = null,Object? arms = null,}) {
  return _then(MarmotEventFfi_EpochStallEscalated(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,stalledEpoch: null == stalledEpoch ? _self.stalledEpoch : stalledEpoch // ignore: cast_nullable_to_non_nullable
as BigInt,arms: null == arms ? _self.arms : arms // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class MarmotEventFfi_GroupChangeSuperseded extends MarmotEventFfi {
  const MarmotEventFfi_GroupChangeSuperseded({required this.accountIdHex, required this.accountLabel, required this.groupIdHex, required this.commitIdHex, required this.kind, required this.outcome, required this.reason}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;
 final  String groupIdHex;
 final  String commitIdHex;
 final  String kind;
 final  String outcome;
 final  String reason;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_GroupChangeSupersededCopyWith<MarmotEventFfi_GroupChangeSuperseded> get copyWith => _$MarmotEventFfi_GroupChangeSupersededCopyWithImpl<MarmotEventFfi_GroupChangeSuperseded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_GroupChangeSuperseded&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel)&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&(identical(other.commitIdHex, commitIdHex) || other.commitIdHex == commitIdHex)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel,groupIdHex,commitIdHex,kind,outcome,reason);

@override
String toString() {
  return 'MarmotEventFfi.groupChangeSuperseded(accountIdHex: $accountIdHex, accountLabel: $accountLabel, groupIdHex: $groupIdHex, commitIdHex: $commitIdHex, kind: $kind, outcome: $outcome, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_GroupChangeSupersededCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_GroupChangeSupersededCopyWith(MarmotEventFfi_GroupChangeSuperseded value, $Res Function(MarmotEventFfi_GroupChangeSuperseded) _then) = _$MarmotEventFfi_GroupChangeSupersededCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel, String groupIdHex, String commitIdHex, String kind, String outcome, String reason
});




}
/// @nodoc
class _$MarmotEventFfi_GroupChangeSupersededCopyWithImpl<$Res>
    implements $MarmotEventFfi_GroupChangeSupersededCopyWith<$Res> {
  _$MarmotEventFfi_GroupChangeSupersededCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_GroupChangeSuperseded _self;
  final $Res Function(MarmotEventFfi_GroupChangeSuperseded) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,Object? groupIdHex = null,Object? commitIdHex = null,Object? kind = null,Object? outcome = null,Object? reason = null,}) {
  return _then(MarmotEventFfi_GroupChangeSuperseded(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,commitIdHex: null == commitIdHex ? _self.commitIdHex : commitIdHex // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_HistoryNoticesChanged extends MarmotEventFfi {
  const MarmotEventFfi_HistoryNoticesChanged({required this.accountIdHex, required this.accountLabel}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_HistoryNoticesChangedCopyWith<MarmotEventFfi_HistoryNoticesChanged> get copyWith => _$MarmotEventFfi_HistoryNoticesChangedCopyWithImpl<MarmotEventFfi_HistoryNoticesChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_HistoryNoticesChanged&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel);

@override
String toString() {
  return 'MarmotEventFfi.historyNoticesChanged(accountIdHex: $accountIdHex, accountLabel: $accountLabel)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_HistoryNoticesChangedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_HistoryNoticesChangedCopyWith(MarmotEventFfi_HistoryNoticesChanged value, $Res Function(MarmotEventFfi_HistoryNoticesChanged) _then) = _$MarmotEventFfi_HistoryNoticesChangedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel
});




}
/// @nodoc
class _$MarmotEventFfi_HistoryNoticesChangedCopyWithImpl<$Res>
    implements $MarmotEventFfi_HistoryNoticesChangedCopyWith<$Res> {
  _$MarmotEventFfi_HistoryNoticesChangedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_HistoryNoticesChanged _self;
  final $Res Function(MarmotEventFfi_HistoryNoticesChanged) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,}) {
  return _then(MarmotEventFfi_HistoryNoticesChanged(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_LinkedDevicesChanged extends MarmotEventFfi {
  const MarmotEventFfi_LinkedDevicesChanged({required this.accountIdHex, required this.accountLabel}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_LinkedDevicesChangedCopyWith<MarmotEventFfi_LinkedDevicesChanged> get copyWith => _$MarmotEventFfi_LinkedDevicesChangedCopyWithImpl<MarmotEventFfi_LinkedDevicesChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_LinkedDevicesChanged&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel);

@override
String toString() {
  return 'MarmotEventFfi.linkedDevicesChanged(accountIdHex: $accountIdHex, accountLabel: $accountLabel)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_LinkedDevicesChangedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_LinkedDevicesChangedCopyWith(MarmotEventFfi_LinkedDevicesChanged value, $Res Function(MarmotEventFfi_LinkedDevicesChanged) _then) = _$MarmotEventFfi_LinkedDevicesChangedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel
});




}
/// @nodoc
class _$MarmotEventFfi_LinkedDevicesChangedCopyWithImpl<$Res>
    implements $MarmotEventFfi_LinkedDevicesChangedCopyWith<$Res> {
  _$MarmotEventFfi_LinkedDevicesChangedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_LinkedDevicesChanged _self;
  final $Res Function(MarmotEventFfi_LinkedDevicesChanged) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,}) {
  return _then(MarmotEventFfi_LinkedDevicesChanged(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_KeyPackageRefreshOverdueChanged extends MarmotEventFfi {
  const MarmotEventFfi_KeyPackageRefreshOverdueChanged({required this.accountIdHex, required this.accountLabel}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_KeyPackageRefreshOverdueChangedCopyWith<MarmotEventFfi_KeyPackageRefreshOverdueChanged> get copyWith => _$MarmotEventFfi_KeyPackageRefreshOverdueChangedCopyWithImpl<MarmotEventFfi_KeyPackageRefreshOverdueChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_KeyPackageRefreshOverdueChanged&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel);

@override
String toString() {
  return 'MarmotEventFfi.keyPackageRefreshOverdueChanged(accountIdHex: $accountIdHex, accountLabel: $accountLabel)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_KeyPackageRefreshOverdueChangedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_KeyPackageRefreshOverdueChangedCopyWith(MarmotEventFfi_KeyPackageRefreshOverdueChanged value, $Res Function(MarmotEventFfi_KeyPackageRefreshOverdueChanged) _then) = _$MarmotEventFfi_KeyPackageRefreshOverdueChangedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel
});




}
/// @nodoc
class _$MarmotEventFfi_KeyPackageRefreshOverdueChangedCopyWithImpl<$Res>
    implements $MarmotEventFfi_KeyPackageRefreshOverdueChangedCopyWith<$Res> {
  _$MarmotEventFfi_KeyPackageRefreshOverdueChangedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_KeyPackageRefreshOverdueChanged _self;
  final $Res Function(MarmotEventFfi_KeyPackageRefreshOverdueChanged) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,}) {
  return _then(MarmotEventFfi_KeyPackageRefreshOverdueChanged(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_RelayHealthChanged extends MarmotEventFfi {
  const MarmotEventFfi_RelayHealthChanged({required this.accountIdHex, required this.accountLabel}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_RelayHealthChangedCopyWith<MarmotEventFfi_RelayHealthChanged> get copyWith => _$MarmotEventFfi_RelayHealthChangedCopyWithImpl<MarmotEventFfi_RelayHealthChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_RelayHealthChanged&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel);

@override
String toString() {
  return 'MarmotEventFfi.relayHealthChanged(accountIdHex: $accountIdHex, accountLabel: $accountLabel)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_RelayHealthChangedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_RelayHealthChangedCopyWith(MarmotEventFfi_RelayHealthChanged value, $Res Function(MarmotEventFfi_RelayHealthChanged) _then) = _$MarmotEventFfi_RelayHealthChangedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel
});




}
/// @nodoc
class _$MarmotEventFfi_RelayHealthChangedCopyWithImpl<$Res>
    implements $MarmotEventFfi_RelayHealthChangedCopyWith<$Res> {
  _$MarmotEventFfi_RelayHealthChangedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_RelayHealthChanged _self;
  final $Res Function(MarmotEventFfi_RelayHealthChanged) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,}) {
  return _then(MarmotEventFfi_RelayHealthChanged(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_UnrecognizedSignInsChanged extends MarmotEventFfi {
  const MarmotEventFfi_UnrecognizedSignInsChanged({required this.accountIdHex, required this.accountLabel}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_UnrecognizedSignInsChangedCopyWith<MarmotEventFfi_UnrecognizedSignInsChanged> get copyWith => _$MarmotEventFfi_UnrecognizedSignInsChangedCopyWithImpl<MarmotEventFfi_UnrecognizedSignInsChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_UnrecognizedSignInsChanged&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel);

@override
String toString() {
  return 'MarmotEventFfi.unrecognizedSignInsChanged(accountIdHex: $accountIdHex, accountLabel: $accountLabel)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_UnrecognizedSignInsChangedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_UnrecognizedSignInsChangedCopyWith(MarmotEventFfi_UnrecognizedSignInsChanged value, $Res Function(MarmotEventFfi_UnrecognizedSignInsChanged) _then) = _$MarmotEventFfi_UnrecognizedSignInsChangedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel
});




}
/// @nodoc
class _$MarmotEventFfi_UnrecognizedSignInsChangedCopyWithImpl<$Res>
    implements $MarmotEventFfi_UnrecognizedSignInsChangedCopyWith<$Res> {
  _$MarmotEventFfi_UnrecognizedSignInsChangedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_UnrecognizedSignInsChanged _self;
  final $Res Function(MarmotEventFfi_UnrecognizedSignInsChanged) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,}) {
  return _then(MarmotEventFfi_UnrecognizedSignInsChanged(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_CompromiseWarningChanged extends MarmotEventFfi {
  const MarmotEventFfi_CompromiseWarningChanged({required this.accountIdHex, required this.accountLabel}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_CompromiseWarningChangedCopyWith<MarmotEventFfi_CompromiseWarningChanged> get copyWith => _$MarmotEventFfi_CompromiseWarningChangedCopyWithImpl<MarmotEventFfi_CompromiseWarningChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_CompromiseWarningChanged&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel);

@override
String toString() {
  return 'MarmotEventFfi.compromiseWarningChanged(accountIdHex: $accountIdHex, accountLabel: $accountLabel)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_CompromiseWarningChangedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_CompromiseWarningChangedCopyWith(MarmotEventFfi_CompromiseWarningChanged value, $Res Function(MarmotEventFfi_CompromiseWarningChanged) _then) = _$MarmotEventFfi_CompromiseWarningChangedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel
});




}
/// @nodoc
class _$MarmotEventFfi_CompromiseWarningChangedCopyWithImpl<$Res>
    implements $MarmotEventFfi_CompromiseWarningChangedCopyWith<$Res> {
  _$MarmotEventFfi_CompromiseWarningChangedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_CompromiseWarningChanged _self;
  final $Res Function(MarmotEventFfi_CompromiseWarningChanged) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,}) {
  return _then(MarmotEventFfi_CompromiseWarningChanged(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_DeviceLinkChanged extends MarmotEventFfi {
  const MarmotEventFfi_DeviceLinkChanged({required this.accountIdHex, required this.accountLabel}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_DeviceLinkChangedCopyWith<MarmotEventFfi_DeviceLinkChanged> get copyWith => _$MarmotEventFfi_DeviceLinkChangedCopyWithImpl<MarmotEventFfi_DeviceLinkChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_DeviceLinkChanged&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel);

@override
String toString() {
  return 'MarmotEventFfi.deviceLinkChanged(accountIdHex: $accountIdHex, accountLabel: $accountLabel)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_DeviceLinkChangedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_DeviceLinkChangedCopyWith(MarmotEventFfi_DeviceLinkChanged value, $Res Function(MarmotEventFfi_DeviceLinkChanged) _then) = _$MarmotEventFfi_DeviceLinkChangedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel
});




}
/// @nodoc
class _$MarmotEventFfi_DeviceLinkChangedCopyWithImpl<$Res>
    implements $MarmotEventFfi_DeviceLinkChangedCopyWith<$Res> {
  _$MarmotEventFfi_DeviceLinkChangedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_DeviceLinkChanged _self;
  final $Res Function(MarmotEventFfi_DeviceLinkChanged) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,}) {
  return _then(MarmotEventFfi_DeviceLinkChanged(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_ChatHistoryImportsChanged extends MarmotEventFfi {
  const MarmotEventFfi_ChatHistoryImportsChanged({required this.accountIdHex, required this.accountLabel}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_ChatHistoryImportsChangedCopyWith<MarmotEventFfi_ChatHistoryImportsChanged> get copyWith => _$MarmotEventFfi_ChatHistoryImportsChangedCopyWithImpl<MarmotEventFfi_ChatHistoryImportsChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_ChatHistoryImportsChanged&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel);

@override
String toString() {
  return 'MarmotEventFfi.chatHistoryImportsChanged(accountIdHex: $accountIdHex, accountLabel: $accountLabel)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_ChatHistoryImportsChangedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_ChatHistoryImportsChangedCopyWith(MarmotEventFfi_ChatHistoryImportsChanged value, $Res Function(MarmotEventFfi_ChatHistoryImportsChanged) _then) = _$MarmotEventFfi_ChatHistoryImportsChangedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel
});




}
/// @nodoc
class _$MarmotEventFfi_ChatHistoryImportsChangedCopyWithImpl<$Res>
    implements $MarmotEventFfi_ChatHistoryImportsChangedCopyWith<$Res> {
  _$MarmotEventFfi_ChatHistoryImportsChangedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_ChatHistoryImportsChanged _self;
  final $Res Function(MarmotEventFfi_ChatHistoryImportsChanged) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,}) {
  return _then(MarmotEventFfi_ChatHistoryImportsChanged(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_RecoveryStatusChanged extends MarmotEventFfi {
  const MarmotEventFfi_RecoveryStatusChanged({required this.accountIdHex, required this.accountLabel}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_RecoveryStatusChangedCopyWith<MarmotEventFfi_RecoveryStatusChanged> get copyWith => _$MarmotEventFfi_RecoveryStatusChangedCopyWithImpl<MarmotEventFfi_RecoveryStatusChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_RecoveryStatusChanged&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel);

@override
String toString() {
  return 'MarmotEventFfi.recoveryStatusChanged(accountIdHex: $accountIdHex, accountLabel: $accountLabel)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_RecoveryStatusChangedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_RecoveryStatusChangedCopyWith(MarmotEventFfi_RecoveryStatusChanged value, $Res Function(MarmotEventFfi_RecoveryStatusChanged) _then) = _$MarmotEventFfi_RecoveryStatusChangedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel
});




}
/// @nodoc
class _$MarmotEventFfi_RecoveryStatusChangedCopyWithImpl<$Res>
    implements $MarmotEventFfi_RecoveryStatusChangedCopyWith<$Res> {
  _$MarmotEventFfi_RecoveryStatusChangedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_RecoveryStatusChanged _self;
  final $Res Function(MarmotEventFfi_RecoveryStatusChanged) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,}) {
  return _then(MarmotEventFfi_RecoveryStatusChanged(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotEventFfi_DeviceUnlinked extends MarmotEventFfi {
  const MarmotEventFfi_DeviceUnlinked({required this.accountIdHex, required this.accountLabel}): super._();
  

 final  String accountIdHex;
 final  String accountLabel;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotEventFfi_DeviceUnlinkedCopyWith<MarmotEventFfi_DeviceUnlinked> get copyWith => _$MarmotEventFfi_DeviceUnlinkedCopyWithImpl<MarmotEventFfi_DeviceUnlinked>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotEventFfi_DeviceUnlinked&&(identical(other.accountIdHex, accountIdHex) || other.accountIdHex == accountIdHex)&&(identical(other.accountLabel, accountLabel) || other.accountLabel == accountLabel));
}


@override
int get hashCode => Object.hash(runtimeType,accountIdHex,accountLabel);

@override
String toString() {
  return 'MarmotEventFfi.deviceUnlinked(accountIdHex: $accountIdHex, accountLabel: $accountLabel)';
}


}

/// @nodoc
abstract mixin class $MarmotEventFfi_DeviceUnlinkedCopyWith<$Res> implements $MarmotEventFfiCopyWith<$Res> {
  factory $MarmotEventFfi_DeviceUnlinkedCopyWith(MarmotEventFfi_DeviceUnlinked value, $Res Function(MarmotEventFfi_DeviceUnlinked) _then) = _$MarmotEventFfi_DeviceUnlinkedCopyWithImpl;
@useResult
$Res call({
 String accountIdHex, String accountLabel
});




}
/// @nodoc
class _$MarmotEventFfi_DeviceUnlinkedCopyWithImpl<$Res>
    implements $MarmotEventFfi_DeviceUnlinkedCopyWith<$Res> {
  _$MarmotEventFfi_DeviceUnlinkedCopyWithImpl(this._self, this._then);

  final MarmotEventFfi_DeviceUnlinked _self;
  final $Res Function(MarmotEventFfi_DeviceUnlinked) _then;

/// Create a copy of MarmotEventFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountIdHex = null,Object? accountLabel = null,}) {
  return _then(MarmotEventFfi_DeviceUnlinked(
accountIdHex: null == accountIdHex ? _self.accountIdHex : accountIdHex // ignore: cast_nullable_to_non_nullable
as String,accountLabel: null == accountLabel ? _self.accountLabel : accountLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MarmotKitError {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError()';
}


}

/// @nodoc
class $MarmotKitErrorCopyWith<$Res>  {
$MarmotKitErrorCopyWith(MarmotKitError _, $Res Function(MarmotKitError) __);
}


/// Adds pattern-matching-related methods to [MarmotKitError].
extension MarmotKitErrorPatterns on MarmotKitError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarmotKitError_UserBlocked value)?  userBlocked,TResult Function( MarmotKitError_BlockListUnavailable value)?  blockListUnavailable,TResult Function( MarmotKitError_BlockPublicationUncertain value)?  blockPublicationUncertain,TResult Function( MarmotKitError_ModerationReportingNotConfigured value)?  moderationReportingNotConfigured,TResult Function( MarmotKitError_InvalidModerationReportConfig value)?  invalidModerationReportConfig,TResult Function( MarmotKitError_InvalidReportedPublicKey value)?  invalidReportedPublicKey,TResult Function( MarmotKitError_CannotReportSelf value)?  cannotReportSelf,TResult Function( MarmotKitError_ModerationReportRateLimited value)?  moderationReportRateLimited,TResult Function( MarmotKitError_InvalidEditTarget value)?  invalidEditTarget,TResult Function( MarmotKitError_ConsentRequired value)?  consentRequired,TResult Function( MarmotKitError_InvalidProductAnalyticsConfiguration value)?  invalidProductAnalyticsConfiguration,TResult Function( MarmotKitError_InvalidProductObservation value)?  invalidProductObservation,TResult Function( MarmotKitError_DuplicateIdentity value)?  duplicateIdentity,TResult Function( MarmotKitError_UnknownAccount value)?  unknownAccount,TResult Function( MarmotKitError_UnknownGroup value)?  unknownGroup,TResult Function( MarmotKitError_GroupInviteNotPending value)?  groupInviteNotPending,TResult Function( MarmotKitError_CreatedGroupProjectionUnavailable value)?  createdGroupProjectionUnavailable,TResult Function( MarmotKitError_CreatedGroupMemberReportUnavailable value)?  createdGroupMemberReportUnavailable,TResult Function( MarmotKitError_InvalidGroupMembershipPage value)?  invalidGroupMembershipPage,TResult Function( MarmotKitError_InvalidCachedIdentityPage value)?  invalidCachedIdentityPage,TResult Function( MarmotKitError_InvalidPublicEventReferences value)?  invalidPublicEventReferences,TResult Function( MarmotKitError_GroupHydrationPending value)?  groupHydrationPending,TResult Function( MarmotKitError_DirectConversationIndexNotReady value)?  directConversationIndexNotReady,TResult Function( MarmotKitError_ChatPresentationNotReady value)?  chatPresentationNotReady,TResult Function( MarmotKitError_InvalidChatPin value)?  invalidChatPin,TResult Function( MarmotKitError_InvalidMessageDraft value)?  invalidMessageDraft,TResult Function( MarmotKitError_InvalidMediaReference value)?  invalidMediaReference,TResult Function( MarmotKitError_MediaReferenceStaleEpoch value)?  mediaReferenceStaleEpoch,TResult Function( MarmotKitError_MediaReferenceEpochUnsettled value)?  mediaReferenceEpochUnsettled,TResult Function( MarmotKitError_MediaAttachmentRejected value)?  mediaAttachmentRejected,TResult Function( MarmotKitError_MediaUnfetchable value)?  mediaUnfetchable,TResult Function( MarmotKitError_MediaDownloadFailed value)?  mediaDownloadFailed,TResult Function( MarmotKitError_InvalidHex value)?  invalidHex,TResult Function( MarmotKitError_InvalidIdentity value)?  invalidIdentity,TResult Function( MarmotKitError_InvalidKeyPackageEvent value)?  invalidKeyPackageEvent,TResult Function( MarmotKitError_MissingKeyPackage value)?  missingKeyPackage,TResult Function( MarmotKitError_MissingMemberInboxRoute value)?  missingMemberInboxRoute,TResult Function( MarmotKitError_DirectoryLookupIncomplete value)?  directoryLookupIncomplete,TResult Function( MarmotKitError_Publish value)?  publish,TResult Function( MarmotKitError_EventTooLarge value)?  eventTooLarge,TResult Function( MarmotKitError_NoUsableRelay value)?  noUsableRelay,TResult Function( MarmotKitError_FollowListUnavailable value)?  followListUnavailable,TResult Function( MarmotKitError_FollowListTooLarge value)?  followListTooLarge,TResult Function( MarmotKitError_TransportClosed value)?  transportClosed,TResult Function( MarmotKitError_RuntimeBusy value)?  runtimeBusy,TResult Function( MarmotKitError_AccountSessionBusy value)?  accountSessionBusy,TResult Function( MarmotKitError_AccountSetupRecoveryRequired value)?  accountSetupRecoveryRequired,TResult Function( MarmotKitError_AccountSetupRetryRequired value)?  accountSetupRetryRequired,TResult Function( MarmotKitError_OnboardingActionUnavailable value)?  onboardingActionUnavailable,TResult Function( MarmotKitError_OnboardingRequired value)?  onboardingRequired,TResult Function( MarmotKitError_AccountSetupResetNotApplicable value)?  accountSetupResetNotApplicable,TResult Function( MarmotKitError_AccountSetupKeyPackageRecoveryAvailable value)?  accountSetupKeyPackageRecoveryAvailable,TResult Function( MarmotKitError_RuntimeStopping value)?  runtimeStopping,TResult Function( MarmotKitError_AttachmentModeRequired value)?  attachmentModeRequired,TResult Function( MarmotKitError_AttachmentAccountSignedOut value)?  attachmentAccountSignedOut,TResult Function( MarmotKitError_AccountCatchUp value)?  accountCatchUp,TResult Function( MarmotKitError_NotGroupAdmin value)?  notGroupAdmin,TResult Function( MarmotKitError_AdminCannotSelfRemove value)?  adminCannotSelfRemove,TResult Function( MarmotKitError_LeaveAlreadyRequested value)?  leaveAlreadyRequested,TResult Function( MarmotKitError_LeaveNotBlocked value)?  leaveNotBlocked,TResult Function( MarmotKitError_WouldRemoveLastAdmin value)?  wouldRemoveLastAdmin,TResult Function( MarmotKitError_DisbandingUnsupportedMembers value)?  disbandingUnsupportedMembers,TResult Function( MarmotKitError_DisbandingNotEnabled value)?  disbandingNotEnabled,TResult Function( MarmotKitError_AccountDevicesActivationRefused value)?  accountDevicesActivationRefused,TResult Function( MarmotKitError_GroupDisbanding value)?  groupDisbanding,TResult Function( MarmotKitError_GroupRemoved value)?  groupRemoved,TResult Function( MarmotKitError_GroupCatchingUp value)?  groupCatchingUp,TResult Function( MarmotKitError_GroupCommitUndelivered value)?  groupCommitUndelivered,TResult Function( MarmotKitError_GroupCommitPending value)?  groupCommitPending,TResult Function( MarmotKitError_MemberNotInGroup value)?  memberNotInGroup,TResult Function( MarmotKitError_AlreadyAdmin value)?  alreadyAdmin,TResult Function( MarmotKitError_NotAdmin value)?  notAdmin,TResult Function( MarmotKitError_StorageBusy value)?  storageBusy,TResult Function( MarmotKitError_StorageClosed value)?  storageClosed,TResult Function( MarmotKitError_StorageFull value)?  storageFull,TResult Function( MarmotKitError_SecretNotFound value)?  secretNotFound,TResult Function( MarmotKitError_KeystoreUnavailable value)?  keystoreUnavailable,TResult Function( MarmotKitError_EmptyPassphrase value)?  emptyPassphrase,TResult Function( MarmotKitError_EncryptionFailed value)?  encryptionFailed,TResult Function( MarmotKitError_Io value)?  io,TResult Function( MarmotKitError_ExternalSignerUnavailable value)?  externalSignerUnavailable,TResult Function( MarmotKitError_ExternalSignerMismatch value)?  externalSignerMismatch,TResult Function( MarmotKitError_Nip46 value)?  nip46,TResult Function( MarmotKitError_ExternalSignerRejected value)?  externalSignerRejected,TResult Function( MarmotKitError_GroupSendQueueFull value)?  groupSendQueueFull,TResult Function( MarmotKitError_GroupUnrecoverableRepairRequired value)?  groupUnrecoverableRepairRequired,TResult Function( MarmotKitError_InvalidSticker value)?  invalidSticker,TResult Function( MarmotKitError_StickerNotFound value)?  stickerNotFound,TResult Function( MarmotKitError_StickerNetwork value)?  stickerNetwork,TResult Function( MarmotKitError_StickerImport value)?  stickerImport,TResult Function( MarmotKitError_StickerImportUnsupported value)?  stickerImportUnsupported,TResult Function( MarmotKitError_InvalidEmojiSet value)?  invalidEmojiSet,TResult Function( MarmotKitError_EmojiSetNotFound value)?  emojiSetNotFound,TResult Function( MarmotKitError_EmojiSetNetwork value)?  emojiSetNetwork,TResult Function( MarmotKitError_EmojiImageTooLarge value)?  emojiImageTooLarge,TResult Function( MarmotKitError_EmojiImageUnsupported value)?  emojiImageUnsupported,TResult Function( MarmotKitError_EmojiSetLimit value)?  emojiSetLimit,TResult Function( MarmotKitError_EmojiSetChanged value)?  emojiSetChanged,TResult Function( MarmotKitError_EmojiSetInstallCancelled value)?  emojiSetInstallCancelled,TResult Function( MarmotKitError_AccountUnlinked value)?  accountUnlinked,TResult Function( MarmotKitError_GroupRecoveryUnsettled value)?  groupRecoveryUnsettled,TResult Function( MarmotKitError_GroupRecoverySourceMismatch value)?  groupRecoverySourceMismatch,TResult Function( MarmotKitError_Runtime value)?  runtime,TResult Function( MarmotKitError_AccountWorkerBusy value)?  accountWorkerBusy,TResult Function( MarmotKitError_AccountWorkerResponseTimedOut value)?  accountWorkerResponseTimedOut,TResult Function( MarmotKitError_ChatWindowInvalidLimit value)?  chatWindowInvalidLimit,TResult Function( MarmotKitError_ChatWindowStale value)?  chatWindowStale,TResult Function( MarmotKitError_ChatWindowAnchorOutside value)?  chatWindowAnchorOutside,TResult Function( MarmotKitError_ChatWindowClosed value)?  chatWindowClosed,TResult Function( MarmotKitError_ChatWindowQuery value)?  chatWindowQuery,TResult Function( MarmotKitError_InvalidChatListQuery value)?  invalidChatListQuery,TResult Function( MarmotKitError_ConversationWindowInvalidLimit value)?  conversationWindowInvalidLimit,TResult Function( MarmotKitError_MessageDraftRevisionConflict value)?  messageDraftRevisionConflict,TResult Function( MarmotKitError_ConversationWindowStale value)?  conversationWindowStale,TResult Function( MarmotKitError_ConversationWindowWrongGeneration value)?  conversationWindowWrongGeneration,TResult Function( MarmotKitError_ConversationWindowAnchorOutside value)?  conversationWindowAnchorOutside,TResult Function( MarmotKitError_ConversationWindowClosed value)?  conversationWindowClosed,TResult Function( MarmotKitError_ConversationWindowNotReady value)?  conversationWindowNotReady,TResult Function( MarmotKitError_ConversationWindowTimedOut value)?  conversationWindowTimedOut,TResult Function( MarmotKitError_ConversationWindowInvalidTarget value)?  conversationWindowInvalidTarget,TResult Function( MarmotKitError_ConversationWindowQuery value)?  conversationWindowQuery,TResult Function( MarmotKitError_ConversationWindowPresentation value)?  conversationWindowPresentation,TResult Function( MarmotKitError_ConversationWindowMessageNotRetained value)?  conversationWindowMessageNotRetained,TResult Function( MarmotKitError_InvalidAppComponent value)?  invalidAppComponent,TResult Function( MarmotKitError_ReactionNotFound value)?  reactionNotFound,TResult Function( MarmotKitError_IncompatibleKeyPackage value)?  incompatibleKeyPackage,TResult Function( MarmotKitError_RelayCheckRunning value)?  relayCheckRunning,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarmotKitError_UserBlocked() when userBlocked != null:
return userBlocked(_that);case MarmotKitError_BlockListUnavailable() when blockListUnavailable != null:
return blockListUnavailable(_that);case MarmotKitError_BlockPublicationUncertain() when blockPublicationUncertain != null:
return blockPublicationUncertain(_that);case MarmotKitError_ModerationReportingNotConfigured() when moderationReportingNotConfigured != null:
return moderationReportingNotConfigured(_that);case MarmotKitError_InvalidModerationReportConfig() when invalidModerationReportConfig != null:
return invalidModerationReportConfig(_that);case MarmotKitError_InvalidReportedPublicKey() when invalidReportedPublicKey != null:
return invalidReportedPublicKey(_that);case MarmotKitError_CannotReportSelf() when cannotReportSelf != null:
return cannotReportSelf(_that);case MarmotKitError_ModerationReportRateLimited() when moderationReportRateLimited != null:
return moderationReportRateLimited(_that);case MarmotKitError_InvalidEditTarget() when invalidEditTarget != null:
return invalidEditTarget(_that);case MarmotKitError_ConsentRequired() when consentRequired != null:
return consentRequired(_that);case MarmotKitError_InvalidProductAnalyticsConfiguration() when invalidProductAnalyticsConfiguration != null:
return invalidProductAnalyticsConfiguration(_that);case MarmotKitError_InvalidProductObservation() when invalidProductObservation != null:
return invalidProductObservation(_that);case MarmotKitError_DuplicateIdentity() when duplicateIdentity != null:
return duplicateIdentity(_that);case MarmotKitError_UnknownAccount() when unknownAccount != null:
return unknownAccount(_that);case MarmotKitError_UnknownGroup() when unknownGroup != null:
return unknownGroup(_that);case MarmotKitError_GroupInviteNotPending() when groupInviteNotPending != null:
return groupInviteNotPending(_that);case MarmotKitError_CreatedGroupProjectionUnavailable() when createdGroupProjectionUnavailable != null:
return createdGroupProjectionUnavailable(_that);case MarmotKitError_CreatedGroupMemberReportUnavailable() when createdGroupMemberReportUnavailable != null:
return createdGroupMemberReportUnavailable(_that);case MarmotKitError_InvalidGroupMembershipPage() when invalidGroupMembershipPage != null:
return invalidGroupMembershipPage(_that);case MarmotKitError_InvalidCachedIdentityPage() when invalidCachedIdentityPage != null:
return invalidCachedIdentityPage(_that);case MarmotKitError_InvalidPublicEventReferences() when invalidPublicEventReferences != null:
return invalidPublicEventReferences(_that);case MarmotKitError_GroupHydrationPending() when groupHydrationPending != null:
return groupHydrationPending(_that);case MarmotKitError_DirectConversationIndexNotReady() when directConversationIndexNotReady != null:
return directConversationIndexNotReady(_that);case MarmotKitError_ChatPresentationNotReady() when chatPresentationNotReady != null:
return chatPresentationNotReady(_that);case MarmotKitError_InvalidChatPin() when invalidChatPin != null:
return invalidChatPin(_that);case MarmotKitError_InvalidMessageDraft() when invalidMessageDraft != null:
return invalidMessageDraft(_that);case MarmotKitError_InvalidMediaReference() when invalidMediaReference != null:
return invalidMediaReference(_that);case MarmotKitError_MediaReferenceStaleEpoch() when mediaReferenceStaleEpoch != null:
return mediaReferenceStaleEpoch(_that);case MarmotKitError_MediaReferenceEpochUnsettled() when mediaReferenceEpochUnsettled != null:
return mediaReferenceEpochUnsettled(_that);case MarmotKitError_MediaAttachmentRejected() when mediaAttachmentRejected != null:
return mediaAttachmentRejected(_that);case MarmotKitError_MediaUnfetchable() when mediaUnfetchable != null:
return mediaUnfetchable(_that);case MarmotKitError_MediaDownloadFailed() when mediaDownloadFailed != null:
return mediaDownloadFailed(_that);case MarmotKitError_InvalidHex() when invalidHex != null:
return invalidHex(_that);case MarmotKitError_InvalidIdentity() when invalidIdentity != null:
return invalidIdentity(_that);case MarmotKitError_InvalidKeyPackageEvent() when invalidKeyPackageEvent != null:
return invalidKeyPackageEvent(_that);case MarmotKitError_MissingKeyPackage() when missingKeyPackage != null:
return missingKeyPackage(_that);case MarmotKitError_MissingMemberInboxRoute() when missingMemberInboxRoute != null:
return missingMemberInboxRoute(_that);case MarmotKitError_DirectoryLookupIncomplete() when directoryLookupIncomplete != null:
return directoryLookupIncomplete(_that);case MarmotKitError_Publish() when publish != null:
return publish(_that);case MarmotKitError_EventTooLarge() when eventTooLarge != null:
return eventTooLarge(_that);case MarmotKitError_NoUsableRelay() when noUsableRelay != null:
return noUsableRelay(_that);case MarmotKitError_FollowListUnavailable() when followListUnavailable != null:
return followListUnavailable(_that);case MarmotKitError_FollowListTooLarge() when followListTooLarge != null:
return followListTooLarge(_that);case MarmotKitError_TransportClosed() when transportClosed != null:
return transportClosed(_that);case MarmotKitError_RuntimeBusy() when runtimeBusy != null:
return runtimeBusy(_that);case MarmotKitError_AccountSessionBusy() when accountSessionBusy != null:
return accountSessionBusy(_that);case MarmotKitError_AccountSetupRecoveryRequired() when accountSetupRecoveryRequired != null:
return accountSetupRecoveryRequired(_that);case MarmotKitError_AccountSetupRetryRequired() when accountSetupRetryRequired != null:
return accountSetupRetryRequired(_that);case MarmotKitError_OnboardingActionUnavailable() when onboardingActionUnavailable != null:
return onboardingActionUnavailable(_that);case MarmotKitError_OnboardingRequired() when onboardingRequired != null:
return onboardingRequired(_that);case MarmotKitError_AccountSetupResetNotApplicable() when accountSetupResetNotApplicable != null:
return accountSetupResetNotApplicable(_that);case MarmotKitError_AccountSetupKeyPackageRecoveryAvailable() when accountSetupKeyPackageRecoveryAvailable != null:
return accountSetupKeyPackageRecoveryAvailable(_that);case MarmotKitError_RuntimeStopping() when runtimeStopping != null:
return runtimeStopping(_that);case MarmotKitError_AttachmentModeRequired() when attachmentModeRequired != null:
return attachmentModeRequired(_that);case MarmotKitError_AttachmentAccountSignedOut() when attachmentAccountSignedOut != null:
return attachmentAccountSignedOut(_that);case MarmotKitError_AccountCatchUp() when accountCatchUp != null:
return accountCatchUp(_that);case MarmotKitError_NotGroupAdmin() when notGroupAdmin != null:
return notGroupAdmin(_that);case MarmotKitError_AdminCannotSelfRemove() when adminCannotSelfRemove != null:
return adminCannotSelfRemove(_that);case MarmotKitError_LeaveAlreadyRequested() when leaveAlreadyRequested != null:
return leaveAlreadyRequested(_that);case MarmotKitError_LeaveNotBlocked() when leaveNotBlocked != null:
return leaveNotBlocked(_that);case MarmotKitError_WouldRemoveLastAdmin() when wouldRemoveLastAdmin != null:
return wouldRemoveLastAdmin(_that);case MarmotKitError_DisbandingUnsupportedMembers() when disbandingUnsupportedMembers != null:
return disbandingUnsupportedMembers(_that);case MarmotKitError_DisbandingNotEnabled() when disbandingNotEnabled != null:
return disbandingNotEnabled(_that);case MarmotKitError_AccountDevicesActivationRefused() when accountDevicesActivationRefused != null:
return accountDevicesActivationRefused(_that);case MarmotKitError_GroupDisbanding() when groupDisbanding != null:
return groupDisbanding(_that);case MarmotKitError_GroupRemoved() when groupRemoved != null:
return groupRemoved(_that);case MarmotKitError_GroupCatchingUp() when groupCatchingUp != null:
return groupCatchingUp(_that);case MarmotKitError_GroupCommitUndelivered() when groupCommitUndelivered != null:
return groupCommitUndelivered(_that);case MarmotKitError_GroupCommitPending() when groupCommitPending != null:
return groupCommitPending(_that);case MarmotKitError_MemberNotInGroup() when memberNotInGroup != null:
return memberNotInGroup(_that);case MarmotKitError_AlreadyAdmin() when alreadyAdmin != null:
return alreadyAdmin(_that);case MarmotKitError_NotAdmin() when notAdmin != null:
return notAdmin(_that);case MarmotKitError_StorageBusy() when storageBusy != null:
return storageBusy(_that);case MarmotKitError_StorageClosed() when storageClosed != null:
return storageClosed(_that);case MarmotKitError_StorageFull() when storageFull != null:
return storageFull(_that);case MarmotKitError_SecretNotFound() when secretNotFound != null:
return secretNotFound(_that);case MarmotKitError_KeystoreUnavailable() when keystoreUnavailable != null:
return keystoreUnavailable(_that);case MarmotKitError_EmptyPassphrase() when emptyPassphrase != null:
return emptyPassphrase(_that);case MarmotKitError_EncryptionFailed() when encryptionFailed != null:
return encryptionFailed(_that);case MarmotKitError_Io() when io != null:
return io(_that);case MarmotKitError_ExternalSignerUnavailable() when externalSignerUnavailable != null:
return externalSignerUnavailable(_that);case MarmotKitError_ExternalSignerMismatch() when externalSignerMismatch != null:
return externalSignerMismatch(_that);case MarmotKitError_Nip46() when nip46 != null:
return nip46(_that);case MarmotKitError_ExternalSignerRejected() when externalSignerRejected != null:
return externalSignerRejected(_that);case MarmotKitError_GroupSendQueueFull() when groupSendQueueFull != null:
return groupSendQueueFull(_that);case MarmotKitError_GroupUnrecoverableRepairRequired() when groupUnrecoverableRepairRequired != null:
return groupUnrecoverableRepairRequired(_that);case MarmotKitError_InvalidSticker() when invalidSticker != null:
return invalidSticker(_that);case MarmotKitError_StickerNotFound() when stickerNotFound != null:
return stickerNotFound(_that);case MarmotKitError_StickerNetwork() when stickerNetwork != null:
return stickerNetwork(_that);case MarmotKitError_StickerImport() when stickerImport != null:
return stickerImport(_that);case MarmotKitError_StickerImportUnsupported() when stickerImportUnsupported != null:
return stickerImportUnsupported(_that);case MarmotKitError_InvalidEmojiSet() when invalidEmojiSet != null:
return invalidEmojiSet(_that);case MarmotKitError_EmojiSetNotFound() when emojiSetNotFound != null:
return emojiSetNotFound(_that);case MarmotKitError_EmojiSetNetwork() when emojiSetNetwork != null:
return emojiSetNetwork(_that);case MarmotKitError_EmojiImageTooLarge() when emojiImageTooLarge != null:
return emojiImageTooLarge(_that);case MarmotKitError_EmojiImageUnsupported() when emojiImageUnsupported != null:
return emojiImageUnsupported(_that);case MarmotKitError_EmojiSetLimit() when emojiSetLimit != null:
return emojiSetLimit(_that);case MarmotKitError_EmojiSetChanged() when emojiSetChanged != null:
return emojiSetChanged(_that);case MarmotKitError_EmojiSetInstallCancelled() when emojiSetInstallCancelled != null:
return emojiSetInstallCancelled(_that);case MarmotKitError_AccountUnlinked() when accountUnlinked != null:
return accountUnlinked(_that);case MarmotKitError_GroupRecoveryUnsettled() when groupRecoveryUnsettled != null:
return groupRecoveryUnsettled(_that);case MarmotKitError_GroupRecoverySourceMismatch() when groupRecoverySourceMismatch != null:
return groupRecoverySourceMismatch(_that);case MarmotKitError_Runtime() when runtime != null:
return runtime(_that);case MarmotKitError_AccountWorkerBusy() when accountWorkerBusy != null:
return accountWorkerBusy(_that);case MarmotKitError_AccountWorkerResponseTimedOut() when accountWorkerResponseTimedOut != null:
return accountWorkerResponseTimedOut(_that);case MarmotKitError_ChatWindowInvalidLimit() when chatWindowInvalidLimit != null:
return chatWindowInvalidLimit(_that);case MarmotKitError_ChatWindowStale() when chatWindowStale != null:
return chatWindowStale(_that);case MarmotKitError_ChatWindowAnchorOutside() when chatWindowAnchorOutside != null:
return chatWindowAnchorOutside(_that);case MarmotKitError_ChatWindowClosed() when chatWindowClosed != null:
return chatWindowClosed(_that);case MarmotKitError_ChatWindowQuery() when chatWindowQuery != null:
return chatWindowQuery(_that);case MarmotKitError_InvalidChatListQuery() when invalidChatListQuery != null:
return invalidChatListQuery(_that);case MarmotKitError_ConversationWindowInvalidLimit() when conversationWindowInvalidLimit != null:
return conversationWindowInvalidLimit(_that);case MarmotKitError_MessageDraftRevisionConflict() when messageDraftRevisionConflict != null:
return messageDraftRevisionConflict(_that);case MarmotKitError_ConversationWindowStale() when conversationWindowStale != null:
return conversationWindowStale(_that);case MarmotKitError_ConversationWindowWrongGeneration() when conversationWindowWrongGeneration != null:
return conversationWindowWrongGeneration(_that);case MarmotKitError_ConversationWindowAnchorOutside() when conversationWindowAnchorOutside != null:
return conversationWindowAnchorOutside(_that);case MarmotKitError_ConversationWindowClosed() when conversationWindowClosed != null:
return conversationWindowClosed(_that);case MarmotKitError_ConversationWindowNotReady() when conversationWindowNotReady != null:
return conversationWindowNotReady(_that);case MarmotKitError_ConversationWindowTimedOut() when conversationWindowTimedOut != null:
return conversationWindowTimedOut(_that);case MarmotKitError_ConversationWindowInvalidTarget() when conversationWindowInvalidTarget != null:
return conversationWindowInvalidTarget(_that);case MarmotKitError_ConversationWindowQuery() when conversationWindowQuery != null:
return conversationWindowQuery(_that);case MarmotKitError_ConversationWindowPresentation() when conversationWindowPresentation != null:
return conversationWindowPresentation(_that);case MarmotKitError_ConversationWindowMessageNotRetained() when conversationWindowMessageNotRetained != null:
return conversationWindowMessageNotRetained(_that);case MarmotKitError_InvalidAppComponent() when invalidAppComponent != null:
return invalidAppComponent(_that);case MarmotKitError_ReactionNotFound() when reactionNotFound != null:
return reactionNotFound(_that);case MarmotKitError_IncompatibleKeyPackage() when incompatibleKeyPackage != null:
return incompatibleKeyPackage(_that);case MarmotKitError_RelayCheckRunning() when relayCheckRunning != null:
return relayCheckRunning(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarmotKitError_UserBlocked value)  userBlocked,required TResult Function( MarmotKitError_BlockListUnavailable value)  blockListUnavailable,required TResult Function( MarmotKitError_BlockPublicationUncertain value)  blockPublicationUncertain,required TResult Function( MarmotKitError_ModerationReportingNotConfigured value)  moderationReportingNotConfigured,required TResult Function( MarmotKitError_InvalidModerationReportConfig value)  invalidModerationReportConfig,required TResult Function( MarmotKitError_InvalidReportedPublicKey value)  invalidReportedPublicKey,required TResult Function( MarmotKitError_CannotReportSelf value)  cannotReportSelf,required TResult Function( MarmotKitError_ModerationReportRateLimited value)  moderationReportRateLimited,required TResult Function( MarmotKitError_InvalidEditTarget value)  invalidEditTarget,required TResult Function( MarmotKitError_ConsentRequired value)  consentRequired,required TResult Function( MarmotKitError_InvalidProductAnalyticsConfiguration value)  invalidProductAnalyticsConfiguration,required TResult Function( MarmotKitError_InvalidProductObservation value)  invalidProductObservation,required TResult Function( MarmotKitError_DuplicateIdentity value)  duplicateIdentity,required TResult Function( MarmotKitError_UnknownAccount value)  unknownAccount,required TResult Function( MarmotKitError_UnknownGroup value)  unknownGroup,required TResult Function( MarmotKitError_GroupInviteNotPending value)  groupInviteNotPending,required TResult Function( MarmotKitError_CreatedGroupProjectionUnavailable value)  createdGroupProjectionUnavailable,required TResult Function( MarmotKitError_CreatedGroupMemberReportUnavailable value)  createdGroupMemberReportUnavailable,required TResult Function( MarmotKitError_InvalidGroupMembershipPage value)  invalidGroupMembershipPage,required TResult Function( MarmotKitError_InvalidCachedIdentityPage value)  invalidCachedIdentityPage,required TResult Function( MarmotKitError_InvalidPublicEventReferences value)  invalidPublicEventReferences,required TResult Function( MarmotKitError_GroupHydrationPending value)  groupHydrationPending,required TResult Function( MarmotKitError_DirectConversationIndexNotReady value)  directConversationIndexNotReady,required TResult Function( MarmotKitError_ChatPresentationNotReady value)  chatPresentationNotReady,required TResult Function( MarmotKitError_InvalidChatPin value)  invalidChatPin,required TResult Function( MarmotKitError_InvalidMessageDraft value)  invalidMessageDraft,required TResult Function( MarmotKitError_InvalidMediaReference value)  invalidMediaReference,required TResult Function( MarmotKitError_MediaReferenceStaleEpoch value)  mediaReferenceStaleEpoch,required TResult Function( MarmotKitError_MediaReferenceEpochUnsettled value)  mediaReferenceEpochUnsettled,required TResult Function( MarmotKitError_MediaAttachmentRejected value)  mediaAttachmentRejected,required TResult Function( MarmotKitError_MediaUnfetchable value)  mediaUnfetchable,required TResult Function( MarmotKitError_MediaDownloadFailed value)  mediaDownloadFailed,required TResult Function( MarmotKitError_InvalidHex value)  invalidHex,required TResult Function( MarmotKitError_InvalidIdentity value)  invalidIdentity,required TResult Function( MarmotKitError_InvalidKeyPackageEvent value)  invalidKeyPackageEvent,required TResult Function( MarmotKitError_MissingKeyPackage value)  missingKeyPackage,required TResult Function( MarmotKitError_MissingMemberInboxRoute value)  missingMemberInboxRoute,required TResult Function( MarmotKitError_DirectoryLookupIncomplete value)  directoryLookupIncomplete,required TResult Function( MarmotKitError_Publish value)  publish,required TResult Function( MarmotKitError_EventTooLarge value)  eventTooLarge,required TResult Function( MarmotKitError_NoUsableRelay value)  noUsableRelay,required TResult Function( MarmotKitError_FollowListUnavailable value)  followListUnavailable,required TResult Function( MarmotKitError_FollowListTooLarge value)  followListTooLarge,required TResult Function( MarmotKitError_TransportClosed value)  transportClosed,required TResult Function( MarmotKitError_RuntimeBusy value)  runtimeBusy,required TResult Function( MarmotKitError_AccountSessionBusy value)  accountSessionBusy,required TResult Function( MarmotKitError_AccountSetupRecoveryRequired value)  accountSetupRecoveryRequired,required TResult Function( MarmotKitError_AccountSetupRetryRequired value)  accountSetupRetryRequired,required TResult Function( MarmotKitError_OnboardingActionUnavailable value)  onboardingActionUnavailable,required TResult Function( MarmotKitError_OnboardingRequired value)  onboardingRequired,required TResult Function( MarmotKitError_AccountSetupResetNotApplicable value)  accountSetupResetNotApplicable,required TResult Function( MarmotKitError_AccountSetupKeyPackageRecoveryAvailable value)  accountSetupKeyPackageRecoveryAvailable,required TResult Function( MarmotKitError_RuntimeStopping value)  runtimeStopping,required TResult Function( MarmotKitError_AttachmentModeRequired value)  attachmentModeRequired,required TResult Function( MarmotKitError_AttachmentAccountSignedOut value)  attachmentAccountSignedOut,required TResult Function( MarmotKitError_AccountCatchUp value)  accountCatchUp,required TResult Function( MarmotKitError_NotGroupAdmin value)  notGroupAdmin,required TResult Function( MarmotKitError_AdminCannotSelfRemove value)  adminCannotSelfRemove,required TResult Function( MarmotKitError_LeaveAlreadyRequested value)  leaveAlreadyRequested,required TResult Function( MarmotKitError_LeaveNotBlocked value)  leaveNotBlocked,required TResult Function( MarmotKitError_WouldRemoveLastAdmin value)  wouldRemoveLastAdmin,required TResult Function( MarmotKitError_DisbandingUnsupportedMembers value)  disbandingUnsupportedMembers,required TResult Function( MarmotKitError_DisbandingNotEnabled value)  disbandingNotEnabled,required TResult Function( MarmotKitError_AccountDevicesActivationRefused value)  accountDevicesActivationRefused,required TResult Function( MarmotKitError_GroupDisbanding value)  groupDisbanding,required TResult Function( MarmotKitError_GroupRemoved value)  groupRemoved,required TResult Function( MarmotKitError_GroupCatchingUp value)  groupCatchingUp,required TResult Function( MarmotKitError_GroupCommitUndelivered value)  groupCommitUndelivered,required TResult Function( MarmotKitError_GroupCommitPending value)  groupCommitPending,required TResult Function( MarmotKitError_MemberNotInGroup value)  memberNotInGroup,required TResult Function( MarmotKitError_AlreadyAdmin value)  alreadyAdmin,required TResult Function( MarmotKitError_NotAdmin value)  notAdmin,required TResult Function( MarmotKitError_StorageBusy value)  storageBusy,required TResult Function( MarmotKitError_StorageClosed value)  storageClosed,required TResult Function( MarmotKitError_StorageFull value)  storageFull,required TResult Function( MarmotKitError_SecretNotFound value)  secretNotFound,required TResult Function( MarmotKitError_KeystoreUnavailable value)  keystoreUnavailable,required TResult Function( MarmotKitError_EmptyPassphrase value)  emptyPassphrase,required TResult Function( MarmotKitError_EncryptionFailed value)  encryptionFailed,required TResult Function( MarmotKitError_Io value)  io,required TResult Function( MarmotKitError_ExternalSignerUnavailable value)  externalSignerUnavailable,required TResult Function( MarmotKitError_ExternalSignerMismatch value)  externalSignerMismatch,required TResult Function( MarmotKitError_Nip46 value)  nip46,required TResult Function( MarmotKitError_ExternalSignerRejected value)  externalSignerRejected,required TResult Function( MarmotKitError_GroupSendQueueFull value)  groupSendQueueFull,required TResult Function( MarmotKitError_GroupUnrecoverableRepairRequired value)  groupUnrecoverableRepairRequired,required TResult Function( MarmotKitError_InvalidSticker value)  invalidSticker,required TResult Function( MarmotKitError_StickerNotFound value)  stickerNotFound,required TResult Function( MarmotKitError_StickerNetwork value)  stickerNetwork,required TResult Function( MarmotKitError_StickerImport value)  stickerImport,required TResult Function( MarmotKitError_StickerImportUnsupported value)  stickerImportUnsupported,required TResult Function( MarmotKitError_InvalidEmojiSet value)  invalidEmojiSet,required TResult Function( MarmotKitError_EmojiSetNotFound value)  emojiSetNotFound,required TResult Function( MarmotKitError_EmojiSetNetwork value)  emojiSetNetwork,required TResult Function( MarmotKitError_EmojiImageTooLarge value)  emojiImageTooLarge,required TResult Function( MarmotKitError_EmojiImageUnsupported value)  emojiImageUnsupported,required TResult Function( MarmotKitError_EmojiSetLimit value)  emojiSetLimit,required TResult Function( MarmotKitError_EmojiSetChanged value)  emojiSetChanged,required TResult Function( MarmotKitError_EmojiSetInstallCancelled value)  emojiSetInstallCancelled,required TResult Function( MarmotKitError_AccountUnlinked value)  accountUnlinked,required TResult Function( MarmotKitError_GroupRecoveryUnsettled value)  groupRecoveryUnsettled,required TResult Function( MarmotKitError_GroupRecoverySourceMismatch value)  groupRecoverySourceMismatch,required TResult Function( MarmotKitError_Runtime value)  runtime,required TResult Function( MarmotKitError_AccountWorkerBusy value)  accountWorkerBusy,required TResult Function( MarmotKitError_AccountWorkerResponseTimedOut value)  accountWorkerResponseTimedOut,required TResult Function( MarmotKitError_ChatWindowInvalidLimit value)  chatWindowInvalidLimit,required TResult Function( MarmotKitError_ChatWindowStale value)  chatWindowStale,required TResult Function( MarmotKitError_ChatWindowAnchorOutside value)  chatWindowAnchorOutside,required TResult Function( MarmotKitError_ChatWindowClosed value)  chatWindowClosed,required TResult Function( MarmotKitError_ChatWindowQuery value)  chatWindowQuery,required TResult Function( MarmotKitError_InvalidChatListQuery value)  invalidChatListQuery,required TResult Function( MarmotKitError_ConversationWindowInvalidLimit value)  conversationWindowInvalidLimit,required TResult Function( MarmotKitError_MessageDraftRevisionConflict value)  messageDraftRevisionConflict,required TResult Function( MarmotKitError_ConversationWindowStale value)  conversationWindowStale,required TResult Function( MarmotKitError_ConversationWindowWrongGeneration value)  conversationWindowWrongGeneration,required TResult Function( MarmotKitError_ConversationWindowAnchorOutside value)  conversationWindowAnchorOutside,required TResult Function( MarmotKitError_ConversationWindowClosed value)  conversationWindowClosed,required TResult Function( MarmotKitError_ConversationWindowNotReady value)  conversationWindowNotReady,required TResult Function( MarmotKitError_ConversationWindowTimedOut value)  conversationWindowTimedOut,required TResult Function( MarmotKitError_ConversationWindowInvalidTarget value)  conversationWindowInvalidTarget,required TResult Function( MarmotKitError_ConversationWindowQuery value)  conversationWindowQuery,required TResult Function( MarmotKitError_ConversationWindowPresentation value)  conversationWindowPresentation,required TResult Function( MarmotKitError_ConversationWindowMessageNotRetained value)  conversationWindowMessageNotRetained,required TResult Function( MarmotKitError_InvalidAppComponent value)  invalidAppComponent,required TResult Function( MarmotKitError_ReactionNotFound value)  reactionNotFound,required TResult Function( MarmotKitError_IncompatibleKeyPackage value)  incompatibleKeyPackage,required TResult Function( MarmotKitError_RelayCheckRunning value)  relayCheckRunning,}){
final _that = this;
switch (_that) {
case MarmotKitError_UserBlocked():
return userBlocked(_that);case MarmotKitError_BlockListUnavailable():
return blockListUnavailable(_that);case MarmotKitError_BlockPublicationUncertain():
return blockPublicationUncertain(_that);case MarmotKitError_ModerationReportingNotConfigured():
return moderationReportingNotConfigured(_that);case MarmotKitError_InvalidModerationReportConfig():
return invalidModerationReportConfig(_that);case MarmotKitError_InvalidReportedPublicKey():
return invalidReportedPublicKey(_that);case MarmotKitError_CannotReportSelf():
return cannotReportSelf(_that);case MarmotKitError_ModerationReportRateLimited():
return moderationReportRateLimited(_that);case MarmotKitError_InvalidEditTarget():
return invalidEditTarget(_that);case MarmotKitError_ConsentRequired():
return consentRequired(_that);case MarmotKitError_InvalidProductAnalyticsConfiguration():
return invalidProductAnalyticsConfiguration(_that);case MarmotKitError_InvalidProductObservation():
return invalidProductObservation(_that);case MarmotKitError_DuplicateIdentity():
return duplicateIdentity(_that);case MarmotKitError_UnknownAccount():
return unknownAccount(_that);case MarmotKitError_UnknownGroup():
return unknownGroup(_that);case MarmotKitError_GroupInviteNotPending():
return groupInviteNotPending(_that);case MarmotKitError_CreatedGroupProjectionUnavailable():
return createdGroupProjectionUnavailable(_that);case MarmotKitError_CreatedGroupMemberReportUnavailable():
return createdGroupMemberReportUnavailable(_that);case MarmotKitError_InvalidGroupMembershipPage():
return invalidGroupMembershipPage(_that);case MarmotKitError_InvalidCachedIdentityPage():
return invalidCachedIdentityPage(_that);case MarmotKitError_InvalidPublicEventReferences():
return invalidPublicEventReferences(_that);case MarmotKitError_GroupHydrationPending():
return groupHydrationPending(_that);case MarmotKitError_DirectConversationIndexNotReady():
return directConversationIndexNotReady(_that);case MarmotKitError_ChatPresentationNotReady():
return chatPresentationNotReady(_that);case MarmotKitError_InvalidChatPin():
return invalidChatPin(_that);case MarmotKitError_InvalidMessageDraft():
return invalidMessageDraft(_that);case MarmotKitError_InvalidMediaReference():
return invalidMediaReference(_that);case MarmotKitError_MediaReferenceStaleEpoch():
return mediaReferenceStaleEpoch(_that);case MarmotKitError_MediaReferenceEpochUnsettled():
return mediaReferenceEpochUnsettled(_that);case MarmotKitError_MediaAttachmentRejected():
return mediaAttachmentRejected(_that);case MarmotKitError_MediaUnfetchable():
return mediaUnfetchable(_that);case MarmotKitError_MediaDownloadFailed():
return mediaDownloadFailed(_that);case MarmotKitError_InvalidHex():
return invalidHex(_that);case MarmotKitError_InvalidIdentity():
return invalidIdentity(_that);case MarmotKitError_InvalidKeyPackageEvent():
return invalidKeyPackageEvent(_that);case MarmotKitError_MissingKeyPackage():
return missingKeyPackage(_that);case MarmotKitError_MissingMemberInboxRoute():
return missingMemberInboxRoute(_that);case MarmotKitError_DirectoryLookupIncomplete():
return directoryLookupIncomplete(_that);case MarmotKitError_Publish():
return publish(_that);case MarmotKitError_EventTooLarge():
return eventTooLarge(_that);case MarmotKitError_NoUsableRelay():
return noUsableRelay(_that);case MarmotKitError_FollowListUnavailable():
return followListUnavailable(_that);case MarmotKitError_FollowListTooLarge():
return followListTooLarge(_that);case MarmotKitError_TransportClosed():
return transportClosed(_that);case MarmotKitError_RuntimeBusy():
return runtimeBusy(_that);case MarmotKitError_AccountSessionBusy():
return accountSessionBusy(_that);case MarmotKitError_AccountSetupRecoveryRequired():
return accountSetupRecoveryRequired(_that);case MarmotKitError_AccountSetupRetryRequired():
return accountSetupRetryRequired(_that);case MarmotKitError_OnboardingActionUnavailable():
return onboardingActionUnavailable(_that);case MarmotKitError_OnboardingRequired():
return onboardingRequired(_that);case MarmotKitError_AccountSetupResetNotApplicable():
return accountSetupResetNotApplicable(_that);case MarmotKitError_AccountSetupKeyPackageRecoveryAvailable():
return accountSetupKeyPackageRecoveryAvailable(_that);case MarmotKitError_RuntimeStopping():
return runtimeStopping(_that);case MarmotKitError_AttachmentModeRequired():
return attachmentModeRequired(_that);case MarmotKitError_AttachmentAccountSignedOut():
return attachmentAccountSignedOut(_that);case MarmotKitError_AccountCatchUp():
return accountCatchUp(_that);case MarmotKitError_NotGroupAdmin():
return notGroupAdmin(_that);case MarmotKitError_AdminCannotSelfRemove():
return adminCannotSelfRemove(_that);case MarmotKitError_LeaveAlreadyRequested():
return leaveAlreadyRequested(_that);case MarmotKitError_LeaveNotBlocked():
return leaveNotBlocked(_that);case MarmotKitError_WouldRemoveLastAdmin():
return wouldRemoveLastAdmin(_that);case MarmotKitError_DisbandingUnsupportedMembers():
return disbandingUnsupportedMembers(_that);case MarmotKitError_DisbandingNotEnabled():
return disbandingNotEnabled(_that);case MarmotKitError_AccountDevicesActivationRefused():
return accountDevicesActivationRefused(_that);case MarmotKitError_GroupDisbanding():
return groupDisbanding(_that);case MarmotKitError_GroupRemoved():
return groupRemoved(_that);case MarmotKitError_GroupCatchingUp():
return groupCatchingUp(_that);case MarmotKitError_GroupCommitUndelivered():
return groupCommitUndelivered(_that);case MarmotKitError_GroupCommitPending():
return groupCommitPending(_that);case MarmotKitError_MemberNotInGroup():
return memberNotInGroup(_that);case MarmotKitError_AlreadyAdmin():
return alreadyAdmin(_that);case MarmotKitError_NotAdmin():
return notAdmin(_that);case MarmotKitError_StorageBusy():
return storageBusy(_that);case MarmotKitError_StorageClosed():
return storageClosed(_that);case MarmotKitError_StorageFull():
return storageFull(_that);case MarmotKitError_SecretNotFound():
return secretNotFound(_that);case MarmotKitError_KeystoreUnavailable():
return keystoreUnavailable(_that);case MarmotKitError_EmptyPassphrase():
return emptyPassphrase(_that);case MarmotKitError_EncryptionFailed():
return encryptionFailed(_that);case MarmotKitError_Io():
return io(_that);case MarmotKitError_ExternalSignerUnavailable():
return externalSignerUnavailable(_that);case MarmotKitError_ExternalSignerMismatch():
return externalSignerMismatch(_that);case MarmotKitError_Nip46():
return nip46(_that);case MarmotKitError_ExternalSignerRejected():
return externalSignerRejected(_that);case MarmotKitError_GroupSendQueueFull():
return groupSendQueueFull(_that);case MarmotKitError_GroupUnrecoverableRepairRequired():
return groupUnrecoverableRepairRequired(_that);case MarmotKitError_InvalidSticker():
return invalidSticker(_that);case MarmotKitError_StickerNotFound():
return stickerNotFound(_that);case MarmotKitError_StickerNetwork():
return stickerNetwork(_that);case MarmotKitError_StickerImport():
return stickerImport(_that);case MarmotKitError_StickerImportUnsupported():
return stickerImportUnsupported(_that);case MarmotKitError_InvalidEmojiSet():
return invalidEmojiSet(_that);case MarmotKitError_EmojiSetNotFound():
return emojiSetNotFound(_that);case MarmotKitError_EmojiSetNetwork():
return emojiSetNetwork(_that);case MarmotKitError_EmojiImageTooLarge():
return emojiImageTooLarge(_that);case MarmotKitError_EmojiImageUnsupported():
return emojiImageUnsupported(_that);case MarmotKitError_EmojiSetLimit():
return emojiSetLimit(_that);case MarmotKitError_EmojiSetChanged():
return emojiSetChanged(_that);case MarmotKitError_EmojiSetInstallCancelled():
return emojiSetInstallCancelled(_that);case MarmotKitError_AccountUnlinked():
return accountUnlinked(_that);case MarmotKitError_GroupRecoveryUnsettled():
return groupRecoveryUnsettled(_that);case MarmotKitError_GroupRecoverySourceMismatch():
return groupRecoverySourceMismatch(_that);case MarmotKitError_Runtime():
return runtime(_that);case MarmotKitError_AccountWorkerBusy():
return accountWorkerBusy(_that);case MarmotKitError_AccountWorkerResponseTimedOut():
return accountWorkerResponseTimedOut(_that);case MarmotKitError_ChatWindowInvalidLimit():
return chatWindowInvalidLimit(_that);case MarmotKitError_ChatWindowStale():
return chatWindowStale(_that);case MarmotKitError_ChatWindowAnchorOutside():
return chatWindowAnchorOutside(_that);case MarmotKitError_ChatWindowClosed():
return chatWindowClosed(_that);case MarmotKitError_ChatWindowQuery():
return chatWindowQuery(_that);case MarmotKitError_InvalidChatListQuery():
return invalidChatListQuery(_that);case MarmotKitError_ConversationWindowInvalidLimit():
return conversationWindowInvalidLimit(_that);case MarmotKitError_MessageDraftRevisionConflict():
return messageDraftRevisionConflict(_that);case MarmotKitError_ConversationWindowStale():
return conversationWindowStale(_that);case MarmotKitError_ConversationWindowWrongGeneration():
return conversationWindowWrongGeneration(_that);case MarmotKitError_ConversationWindowAnchorOutside():
return conversationWindowAnchorOutside(_that);case MarmotKitError_ConversationWindowClosed():
return conversationWindowClosed(_that);case MarmotKitError_ConversationWindowNotReady():
return conversationWindowNotReady(_that);case MarmotKitError_ConversationWindowTimedOut():
return conversationWindowTimedOut(_that);case MarmotKitError_ConversationWindowInvalidTarget():
return conversationWindowInvalidTarget(_that);case MarmotKitError_ConversationWindowQuery():
return conversationWindowQuery(_that);case MarmotKitError_ConversationWindowPresentation():
return conversationWindowPresentation(_that);case MarmotKitError_ConversationWindowMessageNotRetained():
return conversationWindowMessageNotRetained(_that);case MarmotKitError_InvalidAppComponent():
return invalidAppComponent(_that);case MarmotKitError_ReactionNotFound():
return reactionNotFound(_that);case MarmotKitError_IncompatibleKeyPackage():
return incompatibleKeyPackage(_that);case MarmotKitError_RelayCheckRunning():
return relayCheckRunning(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarmotKitError_UserBlocked value)?  userBlocked,TResult? Function( MarmotKitError_BlockListUnavailable value)?  blockListUnavailable,TResult? Function( MarmotKitError_BlockPublicationUncertain value)?  blockPublicationUncertain,TResult? Function( MarmotKitError_ModerationReportingNotConfigured value)?  moderationReportingNotConfigured,TResult? Function( MarmotKitError_InvalidModerationReportConfig value)?  invalidModerationReportConfig,TResult? Function( MarmotKitError_InvalidReportedPublicKey value)?  invalidReportedPublicKey,TResult? Function( MarmotKitError_CannotReportSelf value)?  cannotReportSelf,TResult? Function( MarmotKitError_ModerationReportRateLimited value)?  moderationReportRateLimited,TResult? Function( MarmotKitError_InvalidEditTarget value)?  invalidEditTarget,TResult? Function( MarmotKitError_ConsentRequired value)?  consentRequired,TResult? Function( MarmotKitError_InvalidProductAnalyticsConfiguration value)?  invalidProductAnalyticsConfiguration,TResult? Function( MarmotKitError_InvalidProductObservation value)?  invalidProductObservation,TResult? Function( MarmotKitError_DuplicateIdentity value)?  duplicateIdentity,TResult? Function( MarmotKitError_UnknownAccount value)?  unknownAccount,TResult? Function( MarmotKitError_UnknownGroup value)?  unknownGroup,TResult? Function( MarmotKitError_GroupInviteNotPending value)?  groupInviteNotPending,TResult? Function( MarmotKitError_CreatedGroupProjectionUnavailable value)?  createdGroupProjectionUnavailable,TResult? Function( MarmotKitError_CreatedGroupMemberReportUnavailable value)?  createdGroupMemberReportUnavailable,TResult? Function( MarmotKitError_InvalidGroupMembershipPage value)?  invalidGroupMembershipPage,TResult? Function( MarmotKitError_InvalidCachedIdentityPage value)?  invalidCachedIdentityPage,TResult? Function( MarmotKitError_InvalidPublicEventReferences value)?  invalidPublicEventReferences,TResult? Function( MarmotKitError_GroupHydrationPending value)?  groupHydrationPending,TResult? Function( MarmotKitError_DirectConversationIndexNotReady value)?  directConversationIndexNotReady,TResult? Function( MarmotKitError_ChatPresentationNotReady value)?  chatPresentationNotReady,TResult? Function( MarmotKitError_InvalidChatPin value)?  invalidChatPin,TResult? Function( MarmotKitError_InvalidMessageDraft value)?  invalidMessageDraft,TResult? Function( MarmotKitError_InvalidMediaReference value)?  invalidMediaReference,TResult? Function( MarmotKitError_MediaReferenceStaleEpoch value)?  mediaReferenceStaleEpoch,TResult? Function( MarmotKitError_MediaReferenceEpochUnsettled value)?  mediaReferenceEpochUnsettled,TResult? Function( MarmotKitError_MediaAttachmentRejected value)?  mediaAttachmentRejected,TResult? Function( MarmotKitError_MediaUnfetchable value)?  mediaUnfetchable,TResult? Function( MarmotKitError_MediaDownloadFailed value)?  mediaDownloadFailed,TResult? Function( MarmotKitError_InvalidHex value)?  invalidHex,TResult? Function( MarmotKitError_InvalidIdentity value)?  invalidIdentity,TResult? Function( MarmotKitError_InvalidKeyPackageEvent value)?  invalidKeyPackageEvent,TResult? Function( MarmotKitError_MissingKeyPackage value)?  missingKeyPackage,TResult? Function( MarmotKitError_MissingMemberInboxRoute value)?  missingMemberInboxRoute,TResult? Function( MarmotKitError_DirectoryLookupIncomplete value)?  directoryLookupIncomplete,TResult? Function( MarmotKitError_Publish value)?  publish,TResult? Function( MarmotKitError_EventTooLarge value)?  eventTooLarge,TResult? Function( MarmotKitError_NoUsableRelay value)?  noUsableRelay,TResult? Function( MarmotKitError_FollowListUnavailable value)?  followListUnavailable,TResult? Function( MarmotKitError_FollowListTooLarge value)?  followListTooLarge,TResult? Function( MarmotKitError_TransportClosed value)?  transportClosed,TResult? Function( MarmotKitError_RuntimeBusy value)?  runtimeBusy,TResult? Function( MarmotKitError_AccountSessionBusy value)?  accountSessionBusy,TResult? Function( MarmotKitError_AccountSetupRecoveryRequired value)?  accountSetupRecoveryRequired,TResult? Function( MarmotKitError_AccountSetupRetryRequired value)?  accountSetupRetryRequired,TResult? Function( MarmotKitError_OnboardingActionUnavailable value)?  onboardingActionUnavailable,TResult? Function( MarmotKitError_OnboardingRequired value)?  onboardingRequired,TResult? Function( MarmotKitError_AccountSetupResetNotApplicable value)?  accountSetupResetNotApplicable,TResult? Function( MarmotKitError_AccountSetupKeyPackageRecoveryAvailable value)?  accountSetupKeyPackageRecoveryAvailable,TResult? Function( MarmotKitError_RuntimeStopping value)?  runtimeStopping,TResult? Function( MarmotKitError_AttachmentModeRequired value)?  attachmentModeRequired,TResult? Function( MarmotKitError_AttachmentAccountSignedOut value)?  attachmentAccountSignedOut,TResult? Function( MarmotKitError_AccountCatchUp value)?  accountCatchUp,TResult? Function( MarmotKitError_NotGroupAdmin value)?  notGroupAdmin,TResult? Function( MarmotKitError_AdminCannotSelfRemove value)?  adminCannotSelfRemove,TResult? Function( MarmotKitError_LeaveAlreadyRequested value)?  leaveAlreadyRequested,TResult? Function( MarmotKitError_LeaveNotBlocked value)?  leaveNotBlocked,TResult? Function( MarmotKitError_WouldRemoveLastAdmin value)?  wouldRemoveLastAdmin,TResult? Function( MarmotKitError_DisbandingUnsupportedMembers value)?  disbandingUnsupportedMembers,TResult? Function( MarmotKitError_DisbandingNotEnabled value)?  disbandingNotEnabled,TResult? Function( MarmotKitError_AccountDevicesActivationRefused value)?  accountDevicesActivationRefused,TResult? Function( MarmotKitError_GroupDisbanding value)?  groupDisbanding,TResult? Function( MarmotKitError_GroupRemoved value)?  groupRemoved,TResult? Function( MarmotKitError_GroupCatchingUp value)?  groupCatchingUp,TResult? Function( MarmotKitError_GroupCommitUndelivered value)?  groupCommitUndelivered,TResult? Function( MarmotKitError_GroupCommitPending value)?  groupCommitPending,TResult? Function( MarmotKitError_MemberNotInGroup value)?  memberNotInGroup,TResult? Function( MarmotKitError_AlreadyAdmin value)?  alreadyAdmin,TResult? Function( MarmotKitError_NotAdmin value)?  notAdmin,TResult? Function( MarmotKitError_StorageBusy value)?  storageBusy,TResult? Function( MarmotKitError_StorageClosed value)?  storageClosed,TResult? Function( MarmotKitError_StorageFull value)?  storageFull,TResult? Function( MarmotKitError_SecretNotFound value)?  secretNotFound,TResult? Function( MarmotKitError_KeystoreUnavailable value)?  keystoreUnavailable,TResult? Function( MarmotKitError_EmptyPassphrase value)?  emptyPassphrase,TResult? Function( MarmotKitError_EncryptionFailed value)?  encryptionFailed,TResult? Function( MarmotKitError_Io value)?  io,TResult? Function( MarmotKitError_ExternalSignerUnavailable value)?  externalSignerUnavailable,TResult? Function( MarmotKitError_ExternalSignerMismatch value)?  externalSignerMismatch,TResult? Function( MarmotKitError_Nip46 value)?  nip46,TResult? Function( MarmotKitError_ExternalSignerRejected value)?  externalSignerRejected,TResult? Function( MarmotKitError_GroupSendQueueFull value)?  groupSendQueueFull,TResult? Function( MarmotKitError_GroupUnrecoverableRepairRequired value)?  groupUnrecoverableRepairRequired,TResult? Function( MarmotKitError_InvalidSticker value)?  invalidSticker,TResult? Function( MarmotKitError_StickerNotFound value)?  stickerNotFound,TResult? Function( MarmotKitError_StickerNetwork value)?  stickerNetwork,TResult? Function( MarmotKitError_StickerImport value)?  stickerImport,TResult? Function( MarmotKitError_StickerImportUnsupported value)?  stickerImportUnsupported,TResult? Function( MarmotKitError_InvalidEmojiSet value)?  invalidEmojiSet,TResult? Function( MarmotKitError_EmojiSetNotFound value)?  emojiSetNotFound,TResult? Function( MarmotKitError_EmojiSetNetwork value)?  emojiSetNetwork,TResult? Function( MarmotKitError_EmojiImageTooLarge value)?  emojiImageTooLarge,TResult? Function( MarmotKitError_EmojiImageUnsupported value)?  emojiImageUnsupported,TResult? Function( MarmotKitError_EmojiSetLimit value)?  emojiSetLimit,TResult? Function( MarmotKitError_EmojiSetChanged value)?  emojiSetChanged,TResult? Function( MarmotKitError_EmojiSetInstallCancelled value)?  emojiSetInstallCancelled,TResult? Function( MarmotKitError_AccountUnlinked value)?  accountUnlinked,TResult? Function( MarmotKitError_GroupRecoveryUnsettled value)?  groupRecoveryUnsettled,TResult? Function( MarmotKitError_GroupRecoverySourceMismatch value)?  groupRecoverySourceMismatch,TResult? Function( MarmotKitError_Runtime value)?  runtime,TResult? Function( MarmotKitError_AccountWorkerBusy value)?  accountWorkerBusy,TResult? Function( MarmotKitError_AccountWorkerResponseTimedOut value)?  accountWorkerResponseTimedOut,TResult? Function( MarmotKitError_ChatWindowInvalidLimit value)?  chatWindowInvalidLimit,TResult? Function( MarmotKitError_ChatWindowStale value)?  chatWindowStale,TResult? Function( MarmotKitError_ChatWindowAnchorOutside value)?  chatWindowAnchorOutside,TResult? Function( MarmotKitError_ChatWindowClosed value)?  chatWindowClosed,TResult? Function( MarmotKitError_ChatWindowQuery value)?  chatWindowQuery,TResult? Function( MarmotKitError_InvalidChatListQuery value)?  invalidChatListQuery,TResult? Function( MarmotKitError_ConversationWindowInvalidLimit value)?  conversationWindowInvalidLimit,TResult? Function( MarmotKitError_MessageDraftRevisionConflict value)?  messageDraftRevisionConflict,TResult? Function( MarmotKitError_ConversationWindowStale value)?  conversationWindowStale,TResult? Function( MarmotKitError_ConversationWindowWrongGeneration value)?  conversationWindowWrongGeneration,TResult? Function( MarmotKitError_ConversationWindowAnchorOutside value)?  conversationWindowAnchorOutside,TResult? Function( MarmotKitError_ConversationWindowClosed value)?  conversationWindowClosed,TResult? Function( MarmotKitError_ConversationWindowNotReady value)?  conversationWindowNotReady,TResult? Function( MarmotKitError_ConversationWindowTimedOut value)?  conversationWindowTimedOut,TResult? Function( MarmotKitError_ConversationWindowInvalidTarget value)?  conversationWindowInvalidTarget,TResult? Function( MarmotKitError_ConversationWindowQuery value)?  conversationWindowQuery,TResult? Function( MarmotKitError_ConversationWindowPresentation value)?  conversationWindowPresentation,TResult? Function( MarmotKitError_ConversationWindowMessageNotRetained value)?  conversationWindowMessageNotRetained,TResult? Function( MarmotKitError_InvalidAppComponent value)?  invalidAppComponent,TResult? Function( MarmotKitError_ReactionNotFound value)?  reactionNotFound,TResult? Function( MarmotKitError_IncompatibleKeyPackage value)?  incompatibleKeyPackage,TResult? Function( MarmotKitError_RelayCheckRunning value)?  relayCheckRunning,}){
final _that = this;
switch (_that) {
case MarmotKitError_UserBlocked() when userBlocked != null:
return userBlocked(_that);case MarmotKitError_BlockListUnavailable() when blockListUnavailable != null:
return blockListUnavailable(_that);case MarmotKitError_BlockPublicationUncertain() when blockPublicationUncertain != null:
return blockPublicationUncertain(_that);case MarmotKitError_ModerationReportingNotConfigured() when moderationReportingNotConfigured != null:
return moderationReportingNotConfigured(_that);case MarmotKitError_InvalidModerationReportConfig() when invalidModerationReportConfig != null:
return invalidModerationReportConfig(_that);case MarmotKitError_InvalidReportedPublicKey() when invalidReportedPublicKey != null:
return invalidReportedPublicKey(_that);case MarmotKitError_CannotReportSelf() when cannotReportSelf != null:
return cannotReportSelf(_that);case MarmotKitError_ModerationReportRateLimited() when moderationReportRateLimited != null:
return moderationReportRateLimited(_that);case MarmotKitError_InvalidEditTarget() when invalidEditTarget != null:
return invalidEditTarget(_that);case MarmotKitError_ConsentRequired() when consentRequired != null:
return consentRequired(_that);case MarmotKitError_InvalidProductAnalyticsConfiguration() when invalidProductAnalyticsConfiguration != null:
return invalidProductAnalyticsConfiguration(_that);case MarmotKitError_InvalidProductObservation() when invalidProductObservation != null:
return invalidProductObservation(_that);case MarmotKitError_DuplicateIdentity() when duplicateIdentity != null:
return duplicateIdentity(_that);case MarmotKitError_UnknownAccount() when unknownAccount != null:
return unknownAccount(_that);case MarmotKitError_UnknownGroup() when unknownGroup != null:
return unknownGroup(_that);case MarmotKitError_GroupInviteNotPending() when groupInviteNotPending != null:
return groupInviteNotPending(_that);case MarmotKitError_CreatedGroupProjectionUnavailable() when createdGroupProjectionUnavailable != null:
return createdGroupProjectionUnavailable(_that);case MarmotKitError_CreatedGroupMemberReportUnavailable() when createdGroupMemberReportUnavailable != null:
return createdGroupMemberReportUnavailable(_that);case MarmotKitError_InvalidGroupMembershipPage() when invalidGroupMembershipPage != null:
return invalidGroupMembershipPage(_that);case MarmotKitError_InvalidCachedIdentityPage() when invalidCachedIdentityPage != null:
return invalidCachedIdentityPage(_that);case MarmotKitError_InvalidPublicEventReferences() when invalidPublicEventReferences != null:
return invalidPublicEventReferences(_that);case MarmotKitError_GroupHydrationPending() when groupHydrationPending != null:
return groupHydrationPending(_that);case MarmotKitError_DirectConversationIndexNotReady() when directConversationIndexNotReady != null:
return directConversationIndexNotReady(_that);case MarmotKitError_ChatPresentationNotReady() when chatPresentationNotReady != null:
return chatPresentationNotReady(_that);case MarmotKitError_InvalidChatPin() when invalidChatPin != null:
return invalidChatPin(_that);case MarmotKitError_InvalidMessageDraft() when invalidMessageDraft != null:
return invalidMessageDraft(_that);case MarmotKitError_InvalidMediaReference() when invalidMediaReference != null:
return invalidMediaReference(_that);case MarmotKitError_MediaReferenceStaleEpoch() when mediaReferenceStaleEpoch != null:
return mediaReferenceStaleEpoch(_that);case MarmotKitError_MediaReferenceEpochUnsettled() when mediaReferenceEpochUnsettled != null:
return mediaReferenceEpochUnsettled(_that);case MarmotKitError_MediaAttachmentRejected() when mediaAttachmentRejected != null:
return mediaAttachmentRejected(_that);case MarmotKitError_MediaUnfetchable() when mediaUnfetchable != null:
return mediaUnfetchable(_that);case MarmotKitError_MediaDownloadFailed() when mediaDownloadFailed != null:
return mediaDownloadFailed(_that);case MarmotKitError_InvalidHex() when invalidHex != null:
return invalidHex(_that);case MarmotKitError_InvalidIdentity() when invalidIdentity != null:
return invalidIdentity(_that);case MarmotKitError_InvalidKeyPackageEvent() when invalidKeyPackageEvent != null:
return invalidKeyPackageEvent(_that);case MarmotKitError_MissingKeyPackage() when missingKeyPackage != null:
return missingKeyPackage(_that);case MarmotKitError_MissingMemberInboxRoute() when missingMemberInboxRoute != null:
return missingMemberInboxRoute(_that);case MarmotKitError_DirectoryLookupIncomplete() when directoryLookupIncomplete != null:
return directoryLookupIncomplete(_that);case MarmotKitError_Publish() when publish != null:
return publish(_that);case MarmotKitError_EventTooLarge() when eventTooLarge != null:
return eventTooLarge(_that);case MarmotKitError_NoUsableRelay() when noUsableRelay != null:
return noUsableRelay(_that);case MarmotKitError_FollowListUnavailable() when followListUnavailable != null:
return followListUnavailable(_that);case MarmotKitError_FollowListTooLarge() when followListTooLarge != null:
return followListTooLarge(_that);case MarmotKitError_TransportClosed() when transportClosed != null:
return transportClosed(_that);case MarmotKitError_RuntimeBusy() when runtimeBusy != null:
return runtimeBusy(_that);case MarmotKitError_AccountSessionBusy() when accountSessionBusy != null:
return accountSessionBusy(_that);case MarmotKitError_AccountSetupRecoveryRequired() when accountSetupRecoveryRequired != null:
return accountSetupRecoveryRequired(_that);case MarmotKitError_AccountSetupRetryRequired() when accountSetupRetryRequired != null:
return accountSetupRetryRequired(_that);case MarmotKitError_OnboardingActionUnavailable() when onboardingActionUnavailable != null:
return onboardingActionUnavailable(_that);case MarmotKitError_OnboardingRequired() when onboardingRequired != null:
return onboardingRequired(_that);case MarmotKitError_AccountSetupResetNotApplicable() when accountSetupResetNotApplicable != null:
return accountSetupResetNotApplicable(_that);case MarmotKitError_AccountSetupKeyPackageRecoveryAvailable() when accountSetupKeyPackageRecoveryAvailable != null:
return accountSetupKeyPackageRecoveryAvailable(_that);case MarmotKitError_RuntimeStopping() when runtimeStopping != null:
return runtimeStopping(_that);case MarmotKitError_AttachmentModeRequired() when attachmentModeRequired != null:
return attachmentModeRequired(_that);case MarmotKitError_AttachmentAccountSignedOut() when attachmentAccountSignedOut != null:
return attachmentAccountSignedOut(_that);case MarmotKitError_AccountCatchUp() when accountCatchUp != null:
return accountCatchUp(_that);case MarmotKitError_NotGroupAdmin() when notGroupAdmin != null:
return notGroupAdmin(_that);case MarmotKitError_AdminCannotSelfRemove() when adminCannotSelfRemove != null:
return adminCannotSelfRemove(_that);case MarmotKitError_LeaveAlreadyRequested() when leaveAlreadyRequested != null:
return leaveAlreadyRequested(_that);case MarmotKitError_LeaveNotBlocked() when leaveNotBlocked != null:
return leaveNotBlocked(_that);case MarmotKitError_WouldRemoveLastAdmin() when wouldRemoveLastAdmin != null:
return wouldRemoveLastAdmin(_that);case MarmotKitError_DisbandingUnsupportedMembers() when disbandingUnsupportedMembers != null:
return disbandingUnsupportedMembers(_that);case MarmotKitError_DisbandingNotEnabled() when disbandingNotEnabled != null:
return disbandingNotEnabled(_that);case MarmotKitError_AccountDevicesActivationRefused() when accountDevicesActivationRefused != null:
return accountDevicesActivationRefused(_that);case MarmotKitError_GroupDisbanding() when groupDisbanding != null:
return groupDisbanding(_that);case MarmotKitError_GroupRemoved() when groupRemoved != null:
return groupRemoved(_that);case MarmotKitError_GroupCatchingUp() when groupCatchingUp != null:
return groupCatchingUp(_that);case MarmotKitError_GroupCommitUndelivered() when groupCommitUndelivered != null:
return groupCommitUndelivered(_that);case MarmotKitError_GroupCommitPending() when groupCommitPending != null:
return groupCommitPending(_that);case MarmotKitError_MemberNotInGroup() when memberNotInGroup != null:
return memberNotInGroup(_that);case MarmotKitError_AlreadyAdmin() when alreadyAdmin != null:
return alreadyAdmin(_that);case MarmotKitError_NotAdmin() when notAdmin != null:
return notAdmin(_that);case MarmotKitError_StorageBusy() when storageBusy != null:
return storageBusy(_that);case MarmotKitError_StorageClosed() when storageClosed != null:
return storageClosed(_that);case MarmotKitError_StorageFull() when storageFull != null:
return storageFull(_that);case MarmotKitError_SecretNotFound() when secretNotFound != null:
return secretNotFound(_that);case MarmotKitError_KeystoreUnavailable() when keystoreUnavailable != null:
return keystoreUnavailable(_that);case MarmotKitError_EmptyPassphrase() when emptyPassphrase != null:
return emptyPassphrase(_that);case MarmotKitError_EncryptionFailed() when encryptionFailed != null:
return encryptionFailed(_that);case MarmotKitError_Io() when io != null:
return io(_that);case MarmotKitError_ExternalSignerUnavailable() when externalSignerUnavailable != null:
return externalSignerUnavailable(_that);case MarmotKitError_ExternalSignerMismatch() when externalSignerMismatch != null:
return externalSignerMismatch(_that);case MarmotKitError_Nip46() when nip46 != null:
return nip46(_that);case MarmotKitError_ExternalSignerRejected() when externalSignerRejected != null:
return externalSignerRejected(_that);case MarmotKitError_GroupSendQueueFull() when groupSendQueueFull != null:
return groupSendQueueFull(_that);case MarmotKitError_GroupUnrecoverableRepairRequired() when groupUnrecoverableRepairRequired != null:
return groupUnrecoverableRepairRequired(_that);case MarmotKitError_InvalidSticker() when invalidSticker != null:
return invalidSticker(_that);case MarmotKitError_StickerNotFound() when stickerNotFound != null:
return stickerNotFound(_that);case MarmotKitError_StickerNetwork() when stickerNetwork != null:
return stickerNetwork(_that);case MarmotKitError_StickerImport() when stickerImport != null:
return stickerImport(_that);case MarmotKitError_StickerImportUnsupported() when stickerImportUnsupported != null:
return stickerImportUnsupported(_that);case MarmotKitError_InvalidEmojiSet() when invalidEmojiSet != null:
return invalidEmojiSet(_that);case MarmotKitError_EmojiSetNotFound() when emojiSetNotFound != null:
return emojiSetNotFound(_that);case MarmotKitError_EmojiSetNetwork() when emojiSetNetwork != null:
return emojiSetNetwork(_that);case MarmotKitError_EmojiImageTooLarge() when emojiImageTooLarge != null:
return emojiImageTooLarge(_that);case MarmotKitError_EmojiImageUnsupported() when emojiImageUnsupported != null:
return emojiImageUnsupported(_that);case MarmotKitError_EmojiSetLimit() when emojiSetLimit != null:
return emojiSetLimit(_that);case MarmotKitError_EmojiSetChanged() when emojiSetChanged != null:
return emojiSetChanged(_that);case MarmotKitError_EmojiSetInstallCancelled() when emojiSetInstallCancelled != null:
return emojiSetInstallCancelled(_that);case MarmotKitError_AccountUnlinked() when accountUnlinked != null:
return accountUnlinked(_that);case MarmotKitError_GroupRecoveryUnsettled() when groupRecoveryUnsettled != null:
return groupRecoveryUnsettled(_that);case MarmotKitError_GroupRecoverySourceMismatch() when groupRecoverySourceMismatch != null:
return groupRecoverySourceMismatch(_that);case MarmotKitError_Runtime() when runtime != null:
return runtime(_that);case MarmotKitError_AccountWorkerBusy() when accountWorkerBusy != null:
return accountWorkerBusy(_that);case MarmotKitError_AccountWorkerResponseTimedOut() when accountWorkerResponseTimedOut != null:
return accountWorkerResponseTimedOut(_that);case MarmotKitError_ChatWindowInvalidLimit() when chatWindowInvalidLimit != null:
return chatWindowInvalidLimit(_that);case MarmotKitError_ChatWindowStale() when chatWindowStale != null:
return chatWindowStale(_that);case MarmotKitError_ChatWindowAnchorOutside() when chatWindowAnchorOutside != null:
return chatWindowAnchorOutside(_that);case MarmotKitError_ChatWindowClosed() when chatWindowClosed != null:
return chatWindowClosed(_that);case MarmotKitError_ChatWindowQuery() when chatWindowQuery != null:
return chatWindowQuery(_that);case MarmotKitError_InvalidChatListQuery() when invalidChatListQuery != null:
return invalidChatListQuery(_that);case MarmotKitError_ConversationWindowInvalidLimit() when conversationWindowInvalidLimit != null:
return conversationWindowInvalidLimit(_that);case MarmotKitError_MessageDraftRevisionConflict() when messageDraftRevisionConflict != null:
return messageDraftRevisionConflict(_that);case MarmotKitError_ConversationWindowStale() when conversationWindowStale != null:
return conversationWindowStale(_that);case MarmotKitError_ConversationWindowWrongGeneration() when conversationWindowWrongGeneration != null:
return conversationWindowWrongGeneration(_that);case MarmotKitError_ConversationWindowAnchorOutside() when conversationWindowAnchorOutside != null:
return conversationWindowAnchorOutside(_that);case MarmotKitError_ConversationWindowClosed() when conversationWindowClosed != null:
return conversationWindowClosed(_that);case MarmotKitError_ConversationWindowNotReady() when conversationWindowNotReady != null:
return conversationWindowNotReady(_that);case MarmotKitError_ConversationWindowTimedOut() when conversationWindowTimedOut != null:
return conversationWindowTimedOut(_that);case MarmotKitError_ConversationWindowInvalidTarget() when conversationWindowInvalidTarget != null:
return conversationWindowInvalidTarget(_that);case MarmotKitError_ConversationWindowQuery() when conversationWindowQuery != null:
return conversationWindowQuery(_that);case MarmotKitError_ConversationWindowPresentation() when conversationWindowPresentation != null:
return conversationWindowPresentation(_that);case MarmotKitError_ConversationWindowMessageNotRetained() when conversationWindowMessageNotRetained != null:
return conversationWindowMessageNotRetained(_that);case MarmotKitError_InvalidAppComponent() when invalidAppComponent != null:
return invalidAppComponent(_that);case MarmotKitError_ReactionNotFound() when reactionNotFound != null:
return reactionNotFound(_that);case MarmotKitError_IncompatibleKeyPackage() when incompatibleKeyPackage != null:
return incompatibleKeyPackage(_that);case MarmotKitError_RelayCheckRunning() when relayCheckRunning != null:
return relayCheckRunning(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  userBlocked,TResult Function()?  blockListUnavailable,TResult Function()?  blockPublicationUncertain,TResult Function()?  moderationReportingNotConfigured,TResult Function( String details)?  invalidModerationReportConfig,TResult Function()?  invalidReportedPublicKey,TResult Function()?  cannotReportSelf,TResult Function()?  moderationReportRateLimited,TResult Function()?  invalidEditTarget,TResult Function()?  consentRequired,TResult Function()?  invalidProductAnalyticsConfiguration,TResult Function()?  invalidProductObservation,TResult Function( String account)?  duplicateIdentity,TResult Function( String accountRef)?  unknownAccount,TResult Function( String groupIdHex)?  unknownGroup,TResult Function()?  groupInviteNotPending,TResult Function( String groupIdHex)?  createdGroupProjectionUnavailable,TResult Function( String groupIdHex)?  createdGroupMemberReportUnavailable,TResult Function( BigInt maxGroups)?  invalidGroupMembershipPage,TResult Function( BigInt maxAccounts)?  invalidCachedIdentityPage,TResult Function( BigInt maxReferences)?  invalidPublicEventReferences,TResult Function( String groupIdHex)?  groupHydrationPending,TResult Function()?  directConversationIndexNotReady,TResult Function()?  chatPresentationNotReady,TResult Function( String details)?  invalidChatPin,TResult Function( String details)?  invalidMessageDraft,TResult Function( String details)?  invalidMediaReference,TResult Function( BigInt sourceEpoch,  BigInt currentEpoch)?  mediaReferenceStaleEpoch,TResult Function( BigInt sourceEpoch)?  mediaReferenceEpochUnsettled,TResult Function( MediaAttachmentRejectionKindFfi kind,  String details)?  mediaAttachmentRejected,TResult Function( String details)?  mediaUnfetchable,TResult Function( String details)?  mediaDownloadFailed,TResult Function( String details)?  invalidHex,TResult Function( String details)?  invalidIdentity,TResult Function( String details)?  invalidKeyPackageEvent,TResult Function( String account,  MissingKeyPackageReasonFfi reason)?  missingKeyPackage,TResult Function( String account)?  missingMemberInboxRoute,TResult Function( String account)?  directoryLookupIncomplete,TResult Function( String details)?  publish,TResult Function( OversizedArtifactFfi artifact,  EventSizeClassFfi sizeClass)?  eventTooLarge,TResult Function()?  noUsableRelay,TResult Function()?  followListUnavailable,TResult Function()?  followListTooLarge,TResult Function()?  transportClosed,TResult Function()?  runtimeBusy,TResult Function()?  accountSessionBusy,TResult Function()?  accountSetupRecoveryRequired,TResult Function()?  accountSetupRetryRequired,TResult Function()?  onboardingActionUnavailable,TResult Function()?  onboardingRequired,TResult Function()?  accountSetupResetNotApplicable,TResult Function()?  accountSetupKeyPackageRecoveryAvailable,TResult Function()?  runtimeStopping,TResult Function()?  attachmentModeRequired,TResult Function()?  attachmentAccountSignedOut,TResult Function( String details)?  accountCatchUp,TResult Function( String groupIdHex)?  notGroupAdmin,TResult Function( String groupIdHex)?  adminCannotSelfRemove,TResult Function( String groupIdHex)?  leaveAlreadyRequested,TResult Function( String groupIdHex)?  leaveNotBlocked,TResult Function( String groupIdHex)?  wouldRemoveLastAdmin,TResult Function( String groupIdHex,  List<String> memberIdsHex)?  disbandingUnsupportedMembers,TResult Function( String groupIdHex)?  disbandingNotEnabled,TResult Function( String groupIdHex,  AccountDevicesActivationFfi reason)?  accountDevicesActivationRefused,TResult Function( String groupIdHex)?  groupDisbanding,TResult Function( String groupIdHex)?  groupRemoved,TResult Function( String groupIdHex)?  groupCatchingUp,TResult Function( String groupIdHex)?  groupCommitUndelivered,TResult Function( String groupIdHex)?  groupCommitPending,TResult Function( String groupIdHex,  String memberIdHex)?  memberNotInGroup,TResult Function( String groupIdHex,  String memberIdHex)?  alreadyAdmin,TResult Function( String groupIdHex,  String memberIdHex)?  notAdmin,TResult Function( String details)?  storageBusy,TResult Function( String details)?  storageClosed,TResult Function( String details)?  storageFull,TResult Function( String details)?  secretNotFound,TResult Function( String details)?  keystoreUnavailable,TResult Function()?  emptyPassphrase,TResult Function( String details)?  encryptionFailed,TResult Function( String details)?  io,TResult Function( String account)?  externalSignerUnavailable,TResult Function()?  externalSignerMismatch,TResult Function( Nip46ErrorFfi reason)?  nip46,TResult Function()?  externalSignerRejected,TResult Function( String groupIdHex)?  groupSendQueueFull,TResult Function( String groupIdHex)?  groupUnrecoverableRepairRequired,TResult Function( String details)?  invalidSticker,TResult Function()?  stickerNotFound,TResult Function( String details)?  stickerNetwork,TResult Function( String details)?  stickerImport,TResult Function()?  stickerImportUnsupported,TResult Function( String details)?  invalidEmojiSet,TResult Function()?  emojiSetNotFound,TResult Function( String details)?  emojiSetNetwork,TResult Function( String details)?  emojiImageTooLarge,TResult Function( String details)?  emojiImageUnsupported,TResult Function( String details)?  emojiSetLimit,TResult Function( String currentEventIdHex)?  emojiSetChanged,TResult Function()?  emojiSetInstallCancelled,TResult Function( String accountRef)?  accountUnlinked,TResult Function( String groupIdHex)?  groupRecoveryUnsettled,TResult Function( String groupIdHex)?  groupRecoverySourceMismatch,TResult Function( String details)?  runtime,TResult Function()?  accountWorkerBusy,TResult Function()?  accountWorkerResponseTimedOut,TResult Function()?  chatWindowInvalidLimit,TResult Function()?  chatWindowStale,TResult Function()?  chatWindowAnchorOutside,TResult Function()?  chatWindowClosed,TResult Function( String details)?  chatWindowQuery,TResult Function( ChatListQueryErrorFfi reason)?  invalidChatListQuery,TResult Function()?  conversationWindowInvalidLimit,TResult Function()?  messageDraftRevisionConflict,TResult Function()?  conversationWindowStale,TResult Function()?  conversationWindowWrongGeneration,TResult Function()?  conversationWindowAnchorOutside,TResult Function()?  conversationWindowClosed,TResult Function()?  conversationWindowNotReady,TResult Function()?  conversationWindowTimedOut,TResult Function()?  conversationWindowInvalidTarget,TResult Function( String details)?  conversationWindowQuery,TResult Function( String details)?  conversationWindowPresentation,TResult Function()?  conversationWindowMessageNotRetained,TResult Function( String details)?  invalidAppComponent,TResult Function()?  reactionNotFound,TResult Function()?  incompatibleKeyPackage,TResult Function()?  relayCheckRunning,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarmotKitError_UserBlocked() when userBlocked != null:
return userBlocked();case MarmotKitError_BlockListUnavailable() when blockListUnavailable != null:
return blockListUnavailable();case MarmotKitError_BlockPublicationUncertain() when blockPublicationUncertain != null:
return blockPublicationUncertain();case MarmotKitError_ModerationReportingNotConfigured() when moderationReportingNotConfigured != null:
return moderationReportingNotConfigured();case MarmotKitError_InvalidModerationReportConfig() when invalidModerationReportConfig != null:
return invalidModerationReportConfig(_that.details);case MarmotKitError_InvalidReportedPublicKey() when invalidReportedPublicKey != null:
return invalidReportedPublicKey();case MarmotKitError_CannotReportSelf() when cannotReportSelf != null:
return cannotReportSelf();case MarmotKitError_ModerationReportRateLimited() when moderationReportRateLimited != null:
return moderationReportRateLimited();case MarmotKitError_InvalidEditTarget() when invalidEditTarget != null:
return invalidEditTarget();case MarmotKitError_ConsentRequired() when consentRequired != null:
return consentRequired();case MarmotKitError_InvalidProductAnalyticsConfiguration() when invalidProductAnalyticsConfiguration != null:
return invalidProductAnalyticsConfiguration();case MarmotKitError_InvalidProductObservation() when invalidProductObservation != null:
return invalidProductObservation();case MarmotKitError_DuplicateIdentity() when duplicateIdentity != null:
return duplicateIdentity(_that.account);case MarmotKitError_UnknownAccount() when unknownAccount != null:
return unknownAccount(_that.accountRef);case MarmotKitError_UnknownGroup() when unknownGroup != null:
return unknownGroup(_that.groupIdHex);case MarmotKitError_GroupInviteNotPending() when groupInviteNotPending != null:
return groupInviteNotPending();case MarmotKitError_CreatedGroupProjectionUnavailable() when createdGroupProjectionUnavailable != null:
return createdGroupProjectionUnavailable(_that.groupIdHex);case MarmotKitError_CreatedGroupMemberReportUnavailable() when createdGroupMemberReportUnavailable != null:
return createdGroupMemberReportUnavailable(_that.groupIdHex);case MarmotKitError_InvalidGroupMembershipPage() when invalidGroupMembershipPage != null:
return invalidGroupMembershipPage(_that.maxGroups);case MarmotKitError_InvalidCachedIdentityPage() when invalidCachedIdentityPage != null:
return invalidCachedIdentityPage(_that.maxAccounts);case MarmotKitError_InvalidPublicEventReferences() when invalidPublicEventReferences != null:
return invalidPublicEventReferences(_that.maxReferences);case MarmotKitError_GroupHydrationPending() when groupHydrationPending != null:
return groupHydrationPending(_that.groupIdHex);case MarmotKitError_DirectConversationIndexNotReady() when directConversationIndexNotReady != null:
return directConversationIndexNotReady();case MarmotKitError_ChatPresentationNotReady() when chatPresentationNotReady != null:
return chatPresentationNotReady();case MarmotKitError_InvalidChatPin() when invalidChatPin != null:
return invalidChatPin(_that.details);case MarmotKitError_InvalidMessageDraft() when invalidMessageDraft != null:
return invalidMessageDraft(_that.details);case MarmotKitError_InvalidMediaReference() when invalidMediaReference != null:
return invalidMediaReference(_that.details);case MarmotKitError_MediaReferenceStaleEpoch() when mediaReferenceStaleEpoch != null:
return mediaReferenceStaleEpoch(_that.sourceEpoch,_that.currentEpoch);case MarmotKitError_MediaReferenceEpochUnsettled() when mediaReferenceEpochUnsettled != null:
return mediaReferenceEpochUnsettled(_that.sourceEpoch);case MarmotKitError_MediaAttachmentRejected() when mediaAttachmentRejected != null:
return mediaAttachmentRejected(_that.kind,_that.details);case MarmotKitError_MediaUnfetchable() when mediaUnfetchable != null:
return mediaUnfetchable(_that.details);case MarmotKitError_MediaDownloadFailed() when mediaDownloadFailed != null:
return mediaDownloadFailed(_that.details);case MarmotKitError_InvalidHex() when invalidHex != null:
return invalidHex(_that.details);case MarmotKitError_InvalidIdentity() when invalidIdentity != null:
return invalidIdentity(_that.details);case MarmotKitError_InvalidKeyPackageEvent() when invalidKeyPackageEvent != null:
return invalidKeyPackageEvent(_that.details);case MarmotKitError_MissingKeyPackage() when missingKeyPackage != null:
return missingKeyPackage(_that.account,_that.reason);case MarmotKitError_MissingMemberInboxRoute() when missingMemberInboxRoute != null:
return missingMemberInboxRoute(_that.account);case MarmotKitError_DirectoryLookupIncomplete() when directoryLookupIncomplete != null:
return directoryLookupIncomplete(_that.account);case MarmotKitError_Publish() when publish != null:
return publish(_that.details);case MarmotKitError_EventTooLarge() when eventTooLarge != null:
return eventTooLarge(_that.artifact,_that.sizeClass);case MarmotKitError_NoUsableRelay() when noUsableRelay != null:
return noUsableRelay();case MarmotKitError_FollowListUnavailable() when followListUnavailable != null:
return followListUnavailable();case MarmotKitError_FollowListTooLarge() when followListTooLarge != null:
return followListTooLarge();case MarmotKitError_TransportClosed() when transportClosed != null:
return transportClosed();case MarmotKitError_RuntimeBusy() when runtimeBusy != null:
return runtimeBusy();case MarmotKitError_AccountSessionBusy() when accountSessionBusy != null:
return accountSessionBusy();case MarmotKitError_AccountSetupRecoveryRequired() when accountSetupRecoveryRequired != null:
return accountSetupRecoveryRequired();case MarmotKitError_AccountSetupRetryRequired() when accountSetupRetryRequired != null:
return accountSetupRetryRequired();case MarmotKitError_OnboardingActionUnavailable() when onboardingActionUnavailable != null:
return onboardingActionUnavailable();case MarmotKitError_OnboardingRequired() when onboardingRequired != null:
return onboardingRequired();case MarmotKitError_AccountSetupResetNotApplicable() when accountSetupResetNotApplicable != null:
return accountSetupResetNotApplicable();case MarmotKitError_AccountSetupKeyPackageRecoveryAvailable() when accountSetupKeyPackageRecoveryAvailable != null:
return accountSetupKeyPackageRecoveryAvailable();case MarmotKitError_RuntimeStopping() when runtimeStopping != null:
return runtimeStopping();case MarmotKitError_AttachmentModeRequired() when attachmentModeRequired != null:
return attachmentModeRequired();case MarmotKitError_AttachmentAccountSignedOut() when attachmentAccountSignedOut != null:
return attachmentAccountSignedOut();case MarmotKitError_AccountCatchUp() when accountCatchUp != null:
return accountCatchUp(_that.details);case MarmotKitError_NotGroupAdmin() when notGroupAdmin != null:
return notGroupAdmin(_that.groupIdHex);case MarmotKitError_AdminCannotSelfRemove() when adminCannotSelfRemove != null:
return adminCannotSelfRemove(_that.groupIdHex);case MarmotKitError_LeaveAlreadyRequested() when leaveAlreadyRequested != null:
return leaveAlreadyRequested(_that.groupIdHex);case MarmotKitError_LeaveNotBlocked() when leaveNotBlocked != null:
return leaveNotBlocked(_that.groupIdHex);case MarmotKitError_WouldRemoveLastAdmin() when wouldRemoveLastAdmin != null:
return wouldRemoveLastAdmin(_that.groupIdHex);case MarmotKitError_DisbandingUnsupportedMembers() when disbandingUnsupportedMembers != null:
return disbandingUnsupportedMembers(_that.groupIdHex,_that.memberIdsHex);case MarmotKitError_DisbandingNotEnabled() when disbandingNotEnabled != null:
return disbandingNotEnabled(_that.groupIdHex);case MarmotKitError_AccountDevicesActivationRefused() when accountDevicesActivationRefused != null:
return accountDevicesActivationRefused(_that.groupIdHex,_that.reason);case MarmotKitError_GroupDisbanding() when groupDisbanding != null:
return groupDisbanding(_that.groupIdHex);case MarmotKitError_GroupRemoved() when groupRemoved != null:
return groupRemoved(_that.groupIdHex);case MarmotKitError_GroupCatchingUp() when groupCatchingUp != null:
return groupCatchingUp(_that.groupIdHex);case MarmotKitError_GroupCommitUndelivered() when groupCommitUndelivered != null:
return groupCommitUndelivered(_that.groupIdHex);case MarmotKitError_GroupCommitPending() when groupCommitPending != null:
return groupCommitPending(_that.groupIdHex);case MarmotKitError_MemberNotInGroup() when memberNotInGroup != null:
return memberNotInGroup(_that.groupIdHex,_that.memberIdHex);case MarmotKitError_AlreadyAdmin() when alreadyAdmin != null:
return alreadyAdmin(_that.groupIdHex,_that.memberIdHex);case MarmotKitError_NotAdmin() when notAdmin != null:
return notAdmin(_that.groupIdHex,_that.memberIdHex);case MarmotKitError_StorageBusy() when storageBusy != null:
return storageBusy(_that.details);case MarmotKitError_StorageClosed() when storageClosed != null:
return storageClosed(_that.details);case MarmotKitError_StorageFull() when storageFull != null:
return storageFull(_that.details);case MarmotKitError_SecretNotFound() when secretNotFound != null:
return secretNotFound(_that.details);case MarmotKitError_KeystoreUnavailable() when keystoreUnavailable != null:
return keystoreUnavailable(_that.details);case MarmotKitError_EmptyPassphrase() when emptyPassphrase != null:
return emptyPassphrase();case MarmotKitError_EncryptionFailed() when encryptionFailed != null:
return encryptionFailed(_that.details);case MarmotKitError_Io() when io != null:
return io(_that.details);case MarmotKitError_ExternalSignerUnavailable() when externalSignerUnavailable != null:
return externalSignerUnavailable(_that.account);case MarmotKitError_ExternalSignerMismatch() when externalSignerMismatch != null:
return externalSignerMismatch();case MarmotKitError_Nip46() when nip46 != null:
return nip46(_that.reason);case MarmotKitError_ExternalSignerRejected() when externalSignerRejected != null:
return externalSignerRejected();case MarmotKitError_GroupSendQueueFull() when groupSendQueueFull != null:
return groupSendQueueFull(_that.groupIdHex);case MarmotKitError_GroupUnrecoverableRepairRequired() when groupUnrecoverableRepairRequired != null:
return groupUnrecoverableRepairRequired(_that.groupIdHex);case MarmotKitError_InvalidSticker() when invalidSticker != null:
return invalidSticker(_that.details);case MarmotKitError_StickerNotFound() when stickerNotFound != null:
return stickerNotFound();case MarmotKitError_StickerNetwork() when stickerNetwork != null:
return stickerNetwork(_that.details);case MarmotKitError_StickerImport() when stickerImport != null:
return stickerImport(_that.details);case MarmotKitError_StickerImportUnsupported() when stickerImportUnsupported != null:
return stickerImportUnsupported();case MarmotKitError_InvalidEmojiSet() when invalidEmojiSet != null:
return invalidEmojiSet(_that.details);case MarmotKitError_EmojiSetNotFound() when emojiSetNotFound != null:
return emojiSetNotFound();case MarmotKitError_EmojiSetNetwork() when emojiSetNetwork != null:
return emojiSetNetwork(_that.details);case MarmotKitError_EmojiImageTooLarge() when emojiImageTooLarge != null:
return emojiImageTooLarge(_that.details);case MarmotKitError_EmojiImageUnsupported() when emojiImageUnsupported != null:
return emojiImageUnsupported(_that.details);case MarmotKitError_EmojiSetLimit() when emojiSetLimit != null:
return emojiSetLimit(_that.details);case MarmotKitError_EmojiSetChanged() when emojiSetChanged != null:
return emojiSetChanged(_that.currentEventIdHex);case MarmotKitError_EmojiSetInstallCancelled() when emojiSetInstallCancelled != null:
return emojiSetInstallCancelled();case MarmotKitError_AccountUnlinked() when accountUnlinked != null:
return accountUnlinked(_that.accountRef);case MarmotKitError_GroupRecoveryUnsettled() when groupRecoveryUnsettled != null:
return groupRecoveryUnsettled(_that.groupIdHex);case MarmotKitError_GroupRecoverySourceMismatch() when groupRecoverySourceMismatch != null:
return groupRecoverySourceMismatch(_that.groupIdHex);case MarmotKitError_Runtime() when runtime != null:
return runtime(_that.details);case MarmotKitError_AccountWorkerBusy() when accountWorkerBusy != null:
return accountWorkerBusy();case MarmotKitError_AccountWorkerResponseTimedOut() when accountWorkerResponseTimedOut != null:
return accountWorkerResponseTimedOut();case MarmotKitError_ChatWindowInvalidLimit() when chatWindowInvalidLimit != null:
return chatWindowInvalidLimit();case MarmotKitError_ChatWindowStale() when chatWindowStale != null:
return chatWindowStale();case MarmotKitError_ChatWindowAnchorOutside() when chatWindowAnchorOutside != null:
return chatWindowAnchorOutside();case MarmotKitError_ChatWindowClosed() when chatWindowClosed != null:
return chatWindowClosed();case MarmotKitError_ChatWindowQuery() when chatWindowQuery != null:
return chatWindowQuery(_that.details);case MarmotKitError_InvalidChatListQuery() when invalidChatListQuery != null:
return invalidChatListQuery(_that.reason);case MarmotKitError_ConversationWindowInvalidLimit() when conversationWindowInvalidLimit != null:
return conversationWindowInvalidLimit();case MarmotKitError_MessageDraftRevisionConflict() when messageDraftRevisionConflict != null:
return messageDraftRevisionConflict();case MarmotKitError_ConversationWindowStale() when conversationWindowStale != null:
return conversationWindowStale();case MarmotKitError_ConversationWindowWrongGeneration() when conversationWindowWrongGeneration != null:
return conversationWindowWrongGeneration();case MarmotKitError_ConversationWindowAnchorOutside() when conversationWindowAnchorOutside != null:
return conversationWindowAnchorOutside();case MarmotKitError_ConversationWindowClosed() when conversationWindowClosed != null:
return conversationWindowClosed();case MarmotKitError_ConversationWindowNotReady() when conversationWindowNotReady != null:
return conversationWindowNotReady();case MarmotKitError_ConversationWindowTimedOut() when conversationWindowTimedOut != null:
return conversationWindowTimedOut();case MarmotKitError_ConversationWindowInvalidTarget() when conversationWindowInvalidTarget != null:
return conversationWindowInvalidTarget();case MarmotKitError_ConversationWindowQuery() when conversationWindowQuery != null:
return conversationWindowQuery(_that.details);case MarmotKitError_ConversationWindowPresentation() when conversationWindowPresentation != null:
return conversationWindowPresentation(_that.details);case MarmotKitError_ConversationWindowMessageNotRetained() when conversationWindowMessageNotRetained != null:
return conversationWindowMessageNotRetained();case MarmotKitError_InvalidAppComponent() when invalidAppComponent != null:
return invalidAppComponent(_that.details);case MarmotKitError_ReactionNotFound() when reactionNotFound != null:
return reactionNotFound();case MarmotKitError_IncompatibleKeyPackage() when incompatibleKeyPackage != null:
return incompatibleKeyPackage();case MarmotKitError_RelayCheckRunning() when relayCheckRunning != null:
return relayCheckRunning();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  userBlocked,required TResult Function()  blockListUnavailable,required TResult Function()  blockPublicationUncertain,required TResult Function()  moderationReportingNotConfigured,required TResult Function( String details)  invalidModerationReportConfig,required TResult Function()  invalidReportedPublicKey,required TResult Function()  cannotReportSelf,required TResult Function()  moderationReportRateLimited,required TResult Function()  invalidEditTarget,required TResult Function()  consentRequired,required TResult Function()  invalidProductAnalyticsConfiguration,required TResult Function()  invalidProductObservation,required TResult Function( String account)  duplicateIdentity,required TResult Function( String accountRef)  unknownAccount,required TResult Function( String groupIdHex)  unknownGroup,required TResult Function()  groupInviteNotPending,required TResult Function( String groupIdHex)  createdGroupProjectionUnavailable,required TResult Function( String groupIdHex)  createdGroupMemberReportUnavailable,required TResult Function( BigInt maxGroups)  invalidGroupMembershipPage,required TResult Function( BigInt maxAccounts)  invalidCachedIdentityPage,required TResult Function( BigInt maxReferences)  invalidPublicEventReferences,required TResult Function( String groupIdHex)  groupHydrationPending,required TResult Function()  directConversationIndexNotReady,required TResult Function()  chatPresentationNotReady,required TResult Function( String details)  invalidChatPin,required TResult Function( String details)  invalidMessageDraft,required TResult Function( String details)  invalidMediaReference,required TResult Function( BigInt sourceEpoch,  BigInt currentEpoch)  mediaReferenceStaleEpoch,required TResult Function( BigInt sourceEpoch)  mediaReferenceEpochUnsettled,required TResult Function( MediaAttachmentRejectionKindFfi kind,  String details)  mediaAttachmentRejected,required TResult Function( String details)  mediaUnfetchable,required TResult Function( String details)  mediaDownloadFailed,required TResult Function( String details)  invalidHex,required TResult Function( String details)  invalidIdentity,required TResult Function( String details)  invalidKeyPackageEvent,required TResult Function( String account,  MissingKeyPackageReasonFfi reason)  missingKeyPackage,required TResult Function( String account)  missingMemberInboxRoute,required TResult Function( String account)  directoryLookupIncomplete,required TResult Function( String details)  publish,required TResult Function( OversizedArtifactFfi artifact,  EventSizeClassFfi sizeClass)  eventTooLarge,required TResult Function()  noUsableRelay,required TResult Function()  followListUnavailable,required TResult Function()  followListTooLarge,required TResult Function()  transportClosed,required TResult Function()  runtimeBusy,required TResult Function()  accountSessionBusy,required TResult Function()  accountSetupRecoveryRequired,required TResult Function()  accountSetupRetryRequired,required TResult Function()  onboardingActionUnavailable,required TResult Function()  onboardingRequired,required TResult Function()  accountSetupResetNotApplicable,required TResult Function()  accountSetupKeyPackageRecoveryAvailable,required TResult Function()  runtimeStopping,required TResult Function()  attachmentModeRequired,required TResult Function()  attachmentAccountSignedOut,required TResult Function( String details)  accountCatchUp,required TResult Function( String groupIdHex)  notGroupAdmin,required TResult Function( String groupIdHex)  adminCannotSelfRemove,required TResult Function( String groupIdHex)  leaveAlreadyRequested,required TResult Function( String groupIdHex)  leaveNotBlocked,required TResult Function( String groupIdHex)  wouldRemoveLastAdmin,required TResult Function( String groupIdHex,  List<String> memberIdsHex)  disbandingUnsupportedMembers,required TResult Function( String groupIdHex)  disbandingNotEnabled,required TResult Function( String groupIdHex,  AccountDevicesActivationFfi reason)  accountDevicesActivationRefused,required TResult Function( String groupIdHex)  groupDisbanding,required TResult Function( String groupIdHex)  groupRemoved,required TResult Function( String groupIdHex)  groupCatchingUp,required TResult Function( String groupIdHex)  groupCommitUndelivered,required TResult Function( String groupIdHex)  groupCommitPending,required TResult Function( String groupIdHex,  String memberIdHex)  memberNotInGroup,required TResult Function( String groupIdHex,  String memberIdHex)  alreadyAdmin,required TResult Function( String groupIdHex,  String memberIdHex)  notAdmin,required TResult Function( String details)  storageBusy,required TResult Function( String details)  storageClosed,required TResult Function( String details)  storageFull,required TResult Function( String details)  secretNotFound,required TResult Function( String details)  keystoreUnavailable,required TResult Function()  emptyPassphrase,required TResult Function( String details)  encryptionFailed,required TResult Function( String details)  io,required TResult Function( String account)  externalSignerUnavailable,required TResult Function()  externalSignerMismatch,required TResult Function( Nip46ErrorFfi reason)  nip46,required TResult Function()  externalSignerRejected,required TResult Function( String groupIdHex)  groupSendQueueFull,required TResult Function( String groupIdHex)  groupUnrecoverableRepairRequired,required TResult Function( String details)  invalidSticker,required TResult Function()  stickerNotFound,required TResult Function( String details)  stickerNetwork,required TResult Function( String details)  stickerImport,required TResult Function()  stickerImportUnsupported,required TResult Function( String details)  invalidEmojiSet,required TResult Function()  emojiSetNotFound,required TResult Function( String details)  emojiSetNetwork,required TResult Function( String details)  emojiImageTooLarge,required TResult Function( String details)  emojiImageUnsupported,required TResult Function( String details)  emojiSetLimit,required TResult Function( String currentEventIdHex)  emojiSetChanged,required TResult Function()  emojiSetInstallCancelled,required TResult Function( String accountRef)  accountUnlinked,required TResult Function( String groupIdHex)  groupRecoveryUnsettled,required TResult Function( String groupIdHex)  groupRecoverySourceMismatch,required TResult Function( String details)  runtime,required TResult Function()  accountWorkerBusy,required TResult Function()  accountWorkerResponseTimedOut,required TResult Function()  chatWindowInvalidLimit,required TResult Function()  chatWindowStale,required TResult Function()  chatWindowAnchorOutside,required TResult Function()  chatWindowClosed,required TResult Function( String details)  chatWindowQuery,required TResult Function( ChatListQueryErrorFfi reason)  invalidChatListQuery,required TResult Function()  conversationWindowInvalidLimit,required TResult Function()  messageDraftRevisionConflict,required TResult Function()  conversationWindowStale,required TResult Function()  conversationWindowWrongGeneration,required TResult Function()  conversationWindowAnchorOutside,required TResult Function()  conversationWindowClosed,required TResult Function()  conversationWindowNotReady,required TResult Function()  conversationWindowTimedOut,required TResult Function()  conversationWindowInvalidTarget,required TResult Function( String details)  conversationWindowQuery,required TResult Function( String details)  conversationWindowPresentation,required TResult Function()  conversationWindowMessageNotRetained,required TResult Function( String details)  invalidAppComponent,required TResult Function()  reactionNotFound,required TResult Function()  incompatibleKeyPackage,required TResult Function()  relayCheckRunning,}) {final _that = this;
switch (_that) {
case MarmotKitError_UserBlocked():
return userBlocked();case MarmotKitError_BlockListUnavailable():
return blockListUnavailable();case MarmotKitError_BlockPublicationUncertain():
return blockPublicationUncertain();case MarmotKitError_ModerationReportingNotConfigured():
return moderationReportingNotConfigured();case MarmotKitError_InvalidModerationReportConfig():
return invalidModerationReportConfig(_that.details);case MarmotKitError_InvalidReportedPublicKey():
return invalidReportedPublicKey();case MarmotKitError_CannotReportSelf():
return cannotReportSelf();case MarmotKitError_ModerationReportRateLimited():
return moderationReportRateLimited();case MarmotKitError_InvalidEditTarget():
return invalidEditTarget();case MarmotKitError_ConsentRequired():
return consentRequired();case MarmotKitError_InvalidProductAnalyticsConfiguration():
return invalidProductAnalyticsConfiguration();case MarmotKitError_InvalidProductObservation():
return invalidProductObservation();case MarmotKitError_DuplicateIdentity():
return duplicateIdentity(_that.account);case MarmotKitError_UnknownAccount():
return unknownAccount(_that.accountRef);case MarmotKitError_UnknownGroup():
return unknownGroup(_that.groupIdHex);case MarmotKitError_GroupInviteNotPending():
return groupInviteNotPending();case MarmotKitError_CreatedGroupProjectionUnavailable():
return createdGroupProjectionUnavailable(_that.groupIdHex);case MarmotKitError_CreatedGroupMemberReportUnavailable():
return createdGroupMemberReportUnavailable(_that.groupIdHex);case MarmotKitError_InvalidGroupMembershipPage():
return invalidGroupMembershipPage(_that.maxGroups);case MarmotKitError_InvalidCachedIdentityPage():
return invalidCachedIdentityPage(_that.maxAccounts);case MarmotKitError_InvalidPublicEventReferences():
return invalidPublicEventReferences(_that.maxReferences);case MarmotKitError_GroupHydrationPending():
return groupHydrationPending(_that.groupIdHex);case MarmotKitError_DirectConversationIndexNotReady():
return directConversationIndexNotReady();case MarmotKitError_ChatPresentationNotReady():
return chatPresentationNotReady();case MarmotKitError_InvalidChatPin():
return invalidChatPin(_that.details);case MarmotKitError_InvalidMessageDraft():
return invalidMessageDraft(_that.details);case MarmotKitError_InvalidMediaReference():
return invalidMediaReference(_that.details);case MarmotKitError_MediaReferenceStaleEpoch():
return mediaReferenceStaleEpoch(_that.sourceEpoch,_that.currentEpoch);case MarmotKitError_MediaReferenceEpochUnsettled():
return mediaReferenceEpochUnsettled(_that.sourceEpoch);case MarmotKitError_MediaAttachmentRejected():
return mediaAttachmentRejected(_that.kind,_that.details);case MarmotKitError_MediaUnfetchable():
return mediaUnfetchable(_that.details);case MarmotKitError_MediaDownloadFailed():
return mediaDownloadFailed(_that.details);case MarmotKitError_InvalidHex():
return invalidHex(_that.details);case MarmotKitError_InvalidIdentity():
return invalidIdentity(_that.details);case MarmotKitError_InvalidKeyPackageEvent():
return invalidKeyPackageEvent(_that.details);case MarmotKitError_MissingKeyPackage():
return missingKeyPackage(_that.account,_that.reason);case MarmotKitError_MissingMemberInboxRoute():
return missingMemberInboxRoute(_that.account);case MarmotKitError_DirectoryLookupIncomplete():
return directoryLookupIncomplete(_that.account);case MarmotKitError_Publish():
return publish(_that.details);case MarmotKitError_EventTooLarge():
return eventTooLarge(_that.artifact,_that.sizeClass);case MarmotKitError_NoUsableRelay():
return noUsableRelay();case MarmotKitError_FollowListUnavailable():
return followListUnavailable();case MarmotKitError_FollowListTooLarge():
return followListTooLarge();case MarmotKitError_TransportClosed():
return transportClosed();case MarmotKitError_RuntimeBusy():
return runtimeBusy();case MarmotKitError_AccountSessionBusy():
return accountSessionBusy();case MarmotKitError_AccountSetupRecoveryRequired():
return accountSetupRecoveryRequired();case MarmotKitError_AccountSetupRetryRequired():
return accountSetupRetryRequired();case MarmotKitError_OnboardingActionUnavailable():
return onboardingActionUnavailable();case MarmotKitError_OnboardingRequired():
return onboardingRequired();case MarmotKitError_AccountSetupResetNotApplicable():
return accountSetupResetNotApplicable();case MarmotKitError_AccountSetupKeyPackageRecoveryAvailable():
return accountSetupKeyPackageRecoveryAvailable();case MarmotKitError_RuntimeStopping():
return runtimeStopping();case MarmotKitError_AttachmentModeRequired():
return attachmentModeRequired();case MarmotKitError_AttachmentAccountSignedOut():
return attachmentAccountSignedOut();case MarmotKitError_AccountCatchUp():
return accountCatchUp(_that.details);case MarmotKitError_NotGroupAdmin():
return notGroupAdmin(_that.groupIdHex);case MarmotKitError_AdminCannotSelfRemove():
return adminCannotSelfRemove(_that.groupIdHex);case MarmotKitError_LeaveAlreadyRequested():
return leaveAlreadyRequested(_that.groupIdHex);case MarmotKitError_LeaveNotBlocked():
return leaveNotBlocked(_that.groupIdHex);case MarmotKitError_WouldRemoveLastAdmin():
return wouldRemoveLastAdmin(_that.groupIdHex);case MarmotKitError_DisbandingUnsupportedMembers():
return disbandingUnsupportedMembers(_that.groupIdHex,_that.memberIdsHex);case MarmotKitError_DisbandingNotEnabled():
return disbandingNotEnabled(_that.groupIdHex);case MarmotKitError_AccountDevicesActivationRefused():
return accountDevicesActivationRefused(_that.groupIdHex,_that.reason);case MarmotKitError_GroupDisbanding():
return groupDisbanding(_that.groupIdHex);case MarmotKitError_GroupRemoved():
return groupRemoved(_that.groupIdHex);case MarmotKitError_GroupCatchingUp():
return groupCatchingUp(_that.groupIdHex);case MarmotKitError_GroupCommitUndelivered():
return groupCommitUndelivered(_that.groupIdHex);case MarmotKitError_GroupCommitPending():
return groupCommitPending(_that.groupIdHex);case MarmotKitError_MemberNotInGroup():
return memberNotInGroup(_that.groupIdHex,_that.memberIdHex);case MarmotKitError_AlreadyAdmin():
return alreadyAdmin(_that.groupIdHex,_that.memberIdHex);case MarmotKitError_NotAdmin():
return notAdmin(_that.groupIdHex,_that.memberIdHex);case MarmotKitError_StorageBusy():
return storageBusy(_that.details);case MarmotKitError_StorageClosed():
return storageClosed(_that.details);case MarmotKitError_StorageFull():
return storageFull(_that.details);case MarmotKitError_SecretNotFound():
return secretNotFound(_that.details);case MarmotKitError_KeystoreUnavailable():
return keystoreUnavailable(_that.details);case MarmotKitError_EmptyPassphrase():
return emptyPassphrase();case MarmotKitError_EncryptionFailed():
return encryptionFailed(_that.details);case MarmotKitError_Io():
return io(_that.details);case MarmotKitError_ExternalSignerUnavailable():
return externalSignerUnavailable(_that.account);case MarmotKitError_ExternalSignerMismatch():
return externalSignerMismatch();case MarmotKitError_Nip46():
return nip46(_that.reason);case MarmotKitError_ExternalSignerRejected():
return externalSignerRejected();case MarmotKitError_GroupSendQueueFull():
return groupSendQueueFull(_that.groupIdHex);case MarmotKitError_GroupUnrecoverableRepairRequired():
return groupUnrecoverableRepairRequired(_that.groupIdHex);case MarmotKitError_InvalidSticker():
return invalidSticker(_that.details);case MarmotKitError_StickerNotFound():
return stickerNotFound();case MarmotKitError_StickerNetwork():
return stickerNetwork(_that.details);case MarmotKitError_StickerImport():
return stickerImport(_that.details);case MarmotKitError_StickerImportUnsupported():
return stickerImportUnsupported();case MarmotKitError_InvalidEmojiSet():
return invalidEmojiSet(_that.details);case MarmotKitError_EmojiSetNotFound():
return emojiSetNotFound();case MarmotKitError_EmojiSetNetwork():
return emojiSetNetwork(_that.details);case MarmotKitError_EmojiImageTooLarge():
return emojiImageTooLarge(_that.details);case MarmotKitError_EmojiImageUnsupported():
return emojiImageUnsupported(_that.details);case MarmotKitError_EmojiSetLimit():
return emojiSetLimit(_that.details);case MarmotKitError_EmojiSetChanged():
return emojiSetChanged(_that.currentEventIdHex);case MarmotKitError_EmojiSetInstallCancelled():
return emojiSetInstallCancelled();case MarmotKitError_AccountUnlinked():
return accountUnlinked(_that.accountRef);case MarmotKitError_GroupRecoveryUnsettled():
return groupRecoveryUnsettled(_that.groupIdHex);case MarmotKitError_GroupRecoverySourceMismatch():
return groupRecoverySourceMismatch(_that.groupIdHex);case MarmotKitError_Runtime():
return runtime(_that.details);case MarmotKitError_AccountWorkerBusy():
return accountWorkerBusy();case MarmotKitError_AccountWorkerResponseTimedOut():
return accountWorkerResponseTimedOut();case MarmotKitError_ChatWindowInvalidLimit():
return chatWindowInvalidLimit();case MarmotKitError_ChatWindowStale():
return chatWindowStale();case MarmotKitError_ChatWindowAnchorOutside():
return chatWindowAnchorOutside();case MarmotKitError_ChatWindowClosed():
return chatWindowClosed();case MarmotKitError_ChatWindowQuery():
return chatWindowQuery(_that.details);case MarmotKitError_InvalidChatListQuery():
return invalidChatListQuery(_that.reason);case MarmotKitError_ConversationWindowInvalidLimit():
return conversationWindowInvalidLimit();case MarmotKitError_MessageDraftRevisionConflict():
return messageDraftRevisionConflict();case MarmotKitError_ConversationWindowStale():
return conversationWindowStale();case MarmotKitError_ConversationWindowWrongGeneration():
return conversationWindowWrongGeneration();case MarmotKitError_ConversationWindowAnchorOutside():
return conversationWindowAnchorOutside();case MarmotKitError_ConversationWindowClosed():
return conversationWindowClosed();case MarmotKitError_ConversationWindowNotReady():
return conversationWindowNotReady();case MarmotKitError_ConversationWindowTimedOut():
return conversationWindowTimedOut();case MarmotKitError_ConversationWindowInvalidTarget():
return conversationWindowInvalidTarget();case MarmotKitError_ConversationWindowQuery():
return conversationWindowQuery(_that.details);case MarmotKitError_ConversationWindowPresentation():
return conversationWindowPresentation(_that.details);case MarmotKitError_ConversationWindowMessageNotRetained():
return conversationWindowMessageNotRetained();case MarmotKitError_InvalidAppComponent():
return invalidAppComponent(_that.details);case MarmotKitError_ReactionNotFound():
return reactionNotFound();case MarmotKitError_IncompatibleKeyPackage():
return incompatibleKeyPackage();case MarmotKitError_RelayCheckRunning():
return relayCheckRunning();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  userBlocked,TResult? Function()?  blockListUnavailable,TResult? Function()?  blockPublicationUncertain,TResult? Function()?  moderationReportingNotConfigured,TResult? Function( String details)?  invalidModerationReportConfig,TResult? Function()?  invalidReportedPublicKey,TResult? Function()?  cannotReportSelf,TResult? Function()?  moderationReportRateLimited,TResult? Function()?  invalidEditTarget,TResult? Function()?  consentRequired,TResult? Function()?  invalidProductAnalyticsConfiguration,TResult? Function()?  invalidProductObservation,TResult? Function( String account)?  duplicateIdentity,TResult? Function( String accountRef)?  unknownAccount,TResult? Function( String groupIdHex)?  unknownGroup,TResult? Function()?  groupInviteNotPending,TResult? Function( String groupIdHex)?  createdGroupProjectionUnavailable,TResult? Function( String groupIdHex)?  createdGroupMemberReportUnavailable,TResult? Function( BigInt maxGroups)?  invalidGroupMembershipPage,TResult? Function( BigInt maxAccounts)?  invalidCachedIdentityPage,TResult? Function( BigInt maxReferences)?  invalidPublicEventReferences,TResult? Function( String groupIdHex)?  groupHydrationPending,TResult? Function()?  directConversationIndexNotReady,TResult? Function()?  chatPresentationNotReady,TResult? Function( String details)?  invalidChatPin,TResult? Function( String details)?  invalidMessageDraft,TResult? Function( String details)?  invalidMediaReference,TResult? Function( BigInt sourceEpoch,  BigInt currentEpoch)?  mediaReferenceStaleEpoch,TResult? Function( BigInt sourceEpoch)?  mediaReferenceEpochUnsettled,TResult? Function( MediaAttachmentRejectionKindFfi kind,  String details)?  mediaAttachmentRejected,TResult? Function( String details)?  mediaUnfetchable,TResult? Function( String details)?  mediaDownloadFailed,TResult? Function( String details)?  invalidHex,TResult? Function( String details)?  invalidIdentity,TResult? Function( String details)?  invalidKeyPackageEvent,TResult? Function( String account,  MissingKeyPackageReasonFfi reason)?  missingKeyPackage,TResult? Function( String account)?  missingMemberInboxRoute,TResult? Function( String account)?  directoryLookupIncomplete,TResult? Function( String details)?  publish,TResult? Function( OversizedArtifactFfi artifact,  EventSizeClassFfi sizeClass)?  eventTooLarge,TResult? Function()?  noUsableRelay,TResult? Function()?  followListUnavailable,TResult? Function()?  followListTooLarge,TResult? Function()?  transportClosed,TResult? Function()?  runtimeBusy,TResult? Function()?  accountSessionBusy,TResult? Function()?  accountSetupRecoveryRequired,TResult? Function()?  accountSetupRetryRequired,TResult? Function()?  onboardingActionUnavailable,TResult? Function()?  onboardingRequired,TResult? Function()?  accountSetupResetNotApplicable,TResult? Function()?  accountSetupKeyPackageRecoveryAvailable,TResult? Function()?  runtimeStopping,TResult? Function()?  attachmentModeRequired,TResult? Function()?  attachmentAccountSignedOut,TResult? Function( String details)?  accountCatchUp,TResult? Function( String groupIdHex)?  notGroupAdmin,TResult? Function( String groupIdHex)?  adminCannotSelfRemove,TResult? Function( String groupIdHex)?  leaveAlreadyRequested,TResult? Function( String groupIdHex)?  leaveNotBlocked,TResult? Function( String groupIdHex)?  wouldRemoveLastAdmin,TResult? Function( String groupIdHex,  List<String> memberIdsHex)?  disbandingUnsupportedMembers,TResult? Function( String groupIdHex)?  disbandingNotEnabled,TResult? Function( String groupIdHex,  AccountDevicesActivationFfi reason)?  accountDevicesActivationRefused,TResult? Function( String groupIdHex)?  groupDisbanding,TResult? Function( String groupIdHex)?  groupRemoved,TResult? Function( String groupIdHex)?  groupCatchingUp,TResult? Function( String groupIdHex)?  groupCommitUndelivered,TResult? Function( String groupIdHex)?  groupCommitPending,TResult? Function( String groupIdHex,  String memberIdHex)?  memberNotInGroup,TResult? Function( String groupIdHex,  String memberIdHex)?  alreadyAdmin,TResult? Function( String groupIdHex,  String memberIdHex)?  notAdmin,TResult? Function( String details)?  storageBusy,TResult? Function( String details)?  storageClosed,TResult? Function( String details)?  storageFull,TResult? Function( String details)?  secretNotFound,TResult? Function( String details)?  keystoreUnavailable,TResult? Function()?  emptyPassphrase,TResult? Function( String details)?  encryptionFailed,TResult? Function( String details)?  io,TResult? Function( String account)?  externalSignerUnavailable,TResult? Function()?  externalSignerMismatch,TResult? Function( Nip46ErrorFfi reason)?  nip46,TResult? Function()?  externalSignerRejected,TResult? Function( String groupIdHex)?  groupSendQueueFull,TResult? Function( String groupIdHex)?  groupUnrecoverableRepairRequired,TResult? Function( String details)?  invalidSticker,TResult? Function()?  stickerNotFound,TResult? Function( String details)?  stickerNetwork,TResult? Function( String details)?  stickerImport,TResult? Function()?  stickerImportUnsupported,TResult? Function( String details)?  invalidEmojiSet,TResult? Function()?  emojiSetNotFound,TResult? Function( String details)?  emojiSetNetwork,TResult? Function( String details)?  emojiImageTooLarge,TResult? Function( String details)?  emojiImageUnsupported,TResult? Function( String details)?  emojiSetLimit,TResult? Function( String currentEventIdHex)?  emojiSetChanged,TResult? Function()?  emojiSetInstallCancelled,TResult? Function( String accountRef)?  accountUnlinked,TResult? Function( String groupIdHex)?  groupRecoveryUnsettled,TResult? Function( String groupIdHex)?  groupRecoverySourceMismatch,TResult? Function( String details)?  runtime,TResult? Function()?  accountWorkerBusy,TResult? Function()?  accountWorkerResponseTimedOut,TResult? Function()?  chatWindowInvalidLimit,TResult? Function()?  chatWindowStale,TResult? Function()?  chatWindowAnchorOutside,TResult? Function()?  chatWindowClosed,TResult? Function( String details)?  chatWindowQuery,TResult? Function( ChatListQueryErrorFfi reason)?  invalidChatListQuery,TResult? Function()?  conversationWindowInvalidLimit,TResult? Function()?  messageDraftRevisionConflict,TResult? Function()?  conversationWindowStale,TResult? Function()?  conversationWindowWrongGeneration,TResult? Function()?  conversationWindowAnchorOutside,TResult? Function()?  conversationWindowClosed,TResult? Function()?  conversationWindowNotReady,TResult? Function()?  conversationWindowTimedOut,TResult? Function()?  conversationWindowInvalidTarget,TResult? Function( String details)?  conversationWindowQuery,TResult? Function( String details)?  conversationWindowPresentation,TResult? Function()?  conversationWindowMessageNotRetained,TResult? Function( String details)?  invalidAppComponent,TResult? Function()?  reactionNotFound,TResult? Function()?  incompatibleKeyPackage,TResult? Function()?  relayCheckRunning,}) {final _that = this;
switch (_that) {
case MarmotKitError_UserBlocked() when userBlocked != null:
return userBlocked();case MarmotKitError_BlockListUnavailable() when blockListUnavailable != null:
return blockListUnavailable();case MarmotKitError_BlockPublicationUncertain() when blockPublicationUncertain != null:
return blockPublicationUncertain();case MarmotKitError_ModerationReportingNotConfigured() when moderationReportingNotConfigured != null:
return moderationReportingNotConfigured();case MarmotKitError_InvalidModerationReportConfig() when invalidModerationReportConfig != null:
return invalidModerationReportConfig(_that.details);case MarmotKitError_InvalidReportedPublicKey() when invalidReportedPublicKey != null:
return invalidReportedPublicKey();case MarmotKitError_CannotReportSelf() when cannotReportSelf != null:
return cannotReportSelf();case MarmotKitError_ModerationReportRateLimited() when moderationReportRateLimited != null:
return moderationReportRateLimited();case MarmotKitError_InvalidEditTarget() when invalidEditTarget != null:
return invalidEditTarget();case MarmotKitError_ConsentRequired() when consentRequired != null:
return consentRequired();case MarmotKitError_InvalidProductAnalyticsConfiguration() when invalidProductAnalyticsConfiguration != null:
return invalidProductAnalyticsConfiguration();case MarmotKitError_InvalidProductObservation() when invalidProductObservation != null:
return invalidProductObservation();case MarmotKitError_DuplicateIdentity() when duplicateIdentity != null:
return duplicateIdentity(_that.account);case MarmotKitError_UnknownAccount() when unknownAccount != null:
return unknownAccount(_that.accountRef);case MarmotKitError_UnknownGroup() when unknownGroup != null:
return unknownGroup(_that.groupIdHex);case MarmotKitError_GroupInviteNotPending() when groupInviteNotPending != null:
return groupInviteNotPending();case MarmotKitError_CreatedGroupProjectionUnavailable() when createdGroupProjectionUnavailable != null:
return createdGroupProjectionUnavailable(_that.groupIdHex);case MarmotKitError_CreatedGroupMemberReportUnavailable() when createdGroupMemberReportUnavailable != null:
return createdGroupMemberReportUnavailable(_that.groupIdHex);case MarmotKitError_InvalidGroupMembershipPage() when invalidGroupMembershipPage != null:
return invalidGroupMembershipPage(_that.maxGroups);case MarmotKitError_InvalidCachedIdentityPage() when invalidCachedIdentityPage != null:
return invalidCachedIdentityPage(_that.maxAccounts);case MarmotKitError_InvalidPublicEventReferences() when invalidPublicEventReferences != null:
return invalidPublicEventReferences(_that.maxReferences);case MarmotKitError_GroupHydrationPending() when groupHydrationPending != null:
return groupHydrationPending(_that.groupIdHex);case MarmotKitError_DirectConversationIndexNotReady() when directConversationIndexNotReady != null:
return directConversationIndexNotReady();case MarmotKitError_ChatPresentationNotReady() when chatPresentationNotReady != null:
return chatPresentationNotReady();case MarmotKitError_InvalidChatPin() when invalidChatPin != null:
return invalidChatPin(_that.details);case MarmotKitError_InvalidMessageDraft() when invalidMessageDraft != null:
return invalidMessageDraft(_that.details);case MarmotKitError_InvalidMediaReference() when invalidMediaReference != null:
return invalidMediaReference(_that.details);case MarmotKitError_MediaReferenceStaleEpoch() when mediaReferenceStaleEpoch != null:
return mediaReferenceStaleEpoch(_that.sourceEpoch,_that.currentEpoch);case MarmotKitError_MediaReferenceEpochUnsettled() when mediaReferenceEpochUnsettled != null:
return mediaReferenceEpochUnsettled(_that.sourceEpoch);case MarmotKitError_MediaAttachmentRejected() when mediaAttachmentRejected != null:
return mediaAttachmentRejected(_that.kind,_that.details);case MarmotKitError_MediaUnfetchable() when mediaUnfetchable != null:
return mediaUnfetchable(_that.details);case MarmotKitError_MediaDownloadFailed() when mediaDownloadFailed != null:
return mediaDownloadFailed(_that.details);case MarmotKitError_InvalidHex() when invalidHex != null:
return invalidHex(_that.details);case MarmotKitError_InvalidIdentity() when invalidIdentity != null:
return invalidIdentity(_that.details);case MarmotKitError_InvalidKeyPackageEvent() when invalidKeyPackageEvent != null:
return invalidKeyPackageEvent(_that.details);case MarmotKitError_MissingKeyPackage() when missingKeyPackage != null:
return missingKeyPackage(_that.account,_that.reason);case MarmotKitError_MissingMemberInboxRoute() when missingMemberInboxRoute != null:
return missingMemberInboxRoute(_that.account);case MarmotKitError_DirectoryLookupIncomplete() when directoryLookupIncomplete != null:
return directoryLookupIncomplete(_that.account);case MarmotKitError_Publish() when publish != null:
return publish(_that.details);case MarmotKitError_EventTooLarge() when eventTooLarge != null:
return eventTooLarge(_that.artifact,_that.sizeClass);case MarmotKitError_NoUsableRelay() when noUsableRelay != null:
return noUsableRelay();case MarmotKitError_FollowListUnavailable() when followListUnavailable != null:
return followListUnavailable();case MarmotKitError_FollowListTooLarge() when followListTooLarge != null:
return followListTooLarge();case MarmotKitError_TransportClosed() when transportClosed != null:
return transportClosed();case MarmotKitError_RuntimeBusy() when runtimeBusy != null:
return runtimeBusy();case MarmotKitError_AccountSessionBusy() when accountSessionBusy != null:
return accountSessionBusy();case MarmotKitError_AccountSetupRecoveryRequired() when accountSetupRecoveryRequired != null:
return accountSetupRecoveryRequired();case MarmotKitError_AccountSetupRetryRequired() when accountSetupRetryRequired != null:
return accountSetupRetryRequired();case MarmotKitError_OnboardingActionUnavailable() when onboardingActionUnavailable != null:
return onboardingActionUnavailable();case MarmotKitError_OnboardingRequired() when onboardingRequired != null:
return onboardingRequired();case MarmotKitError_AccountSetupResetNotApplicable() when accountSetupResetNotApplicable != null:
return accountSetupResetNotApplicable();case MarmotKitError_AccountSetupKeyPackageRecoveryAvailable() when accountSetupKeyPackageRecoveryAvailable != null:
return accountSetupKeyPackageRecoveryAvailable();case MarmotKitError_RuntimeStopping() when runtimeStopping != null:
return runtimeStopping();case MarmotKitError_AttachmentModeRequired() when attachmentModeRequired != null:
return attachmentModeRequired();case MarmotKitError_AttachmentAccountSignedOut() when attachmentAccountSignedOut != null:
return attachmentAccountSignedOut();case MarmotKitError_AccountCatchUp() when accountCatchUp != null:
return accountCatchUp(_that.details);case MarmotKitError_NotGroupAdmin() when notGroupAdmin != null:
return notGroupAdmin(_that.groupIdHex);case MarmotKitError_AdminCannotSelfRemove() when adminCannotSelfRemove != null:
return adminCannotSelfRemove(_that.groupIdHex);case MarmotKitError_LeaveAlreadyRequested() when leaveAlreadyRequested != null:
return leaveAlreadyRequested(_that.groupIdHex);case MarmotKitError_LeaveNotBlocked() when leaveNotBlocked != null:
return leaveNotBlocked(_that.groupIdHex);case MarmotKitError_WouldRemoveLastAdmin() when wouldRemoveLastAdmin != null:
return wouldRemoveLastAdmin(_that.groupIdHex);case MarmotKitError_DisbandingUnsupportedMembers() when disbandingUnsupportedMembers != null:
return disbandingUnsupportedMembers(_that.groupIdHex,_that.memberIdsHex);case MarmotKitError_DisbandingNotEnabled() when disbandingNotEnabled != null:
return disbandingNotEnabled(_that.groupIdHex);case MarmotKitError_AccountDevicesActivationRefused() when accountDevicesActivationRefused != null:
return accountDevicesActivationRefused(_that.groupIdHex,_that.reason);case MarmotKitError_GroupDisbanding() when groupDisbanding != null:
return groupDisbanding(_that.groupIdHex);case MarmotKitError_GroupRemoved() when groupRemoved != null:
return groupRemoved(_that.groupIdHex);case MarmotKitError_GroupCatchingUp() when groupCatchingUp != null:
return groupCatchingUp(_that.groupIdHex);case MarmotKitError_GroupCommitUndelivered() when groupCommitUndelivered != null:
return groupCommitUndelivered(_that.groupIdHex);case MarmotKitError_GroupCommitPending() when groupCommitPending != null:
return groupCommitPending(_that.groupIdHex);case MarmotKitError_MemberNotInGroup() when memberNotInGroup != null:
return memberNotInGroup(_that.groupIdHex,_that.memberIdHex);case MarmotKitError_AlreadyAdmin() when alreadyAdmin != null:
return alreadyAdmin(_that.groupIdHex,_that.memberIdHex);case MarmotKitError_NotAdmin() when notAdmin != null:
return notAdmin(_that.groupIdHex,_that.memberIdHex);case MarmotKitError_StorageBusy() when storageBusy != null:
return storageBusy(_that.details);case MarmotKitError_StorageClosed() when storageClosed != null:
return storageClosed(_that.details);case MarmotKitError_StorageFull() when storageFull != null:
return storageFull(_that.details);case MarmotKitError_SecretNotFound() when secretNotFound != null:
return secretNotFound(_that.details);case MarmotKitError_KeystoreUnavailable() when keystoreUnavailable != null:
return keystoreUnavailable(_that.details);case MarmotKitError_EmptyPassphrase() when emptyPassphrase != null:
return emptyPassphrase();case MarmotKitError_EncryptionFailed() when encryptionFailed != null:
return encryptionFailed(_that.details);case MarmotKitError_Io() when io != null:
return io(_that.details);case MarmotKitError_ExternalSignerUnavailable() when externalSignerUnavailable != null:
return externalSignerUnavailable(_that.account);case MarmotKitError_ExternalSignerMismatch() when externalSignerMismatch != null:
return externalSignerMismatch();case MarmotKitError_Nip46() when nip46 != null:
return nip46(_that.reason);case MarmotKitError_ExternalSignerRejected() when externalSignerRejected != null:
return externalSignerRejected();case MarmotKitError_GroupSendQueueFull() when groupSendQueueFull != null:
return groupSendQueueFull(_that.groupIdHex);case MarmotKitError_GroupUnrecoverableRepairRequired() when groupUnrecoverableRepairRequired != null:
return groupUnrecoverableRepairRequired(_that.groupIdHex);case MarmotKitError_InvalidSticker() when invalidSticker != null:
return invalidSticker(_that.details);case MarmotKitError_StickerNotFound() when stickerNotFound != null:
return stickerNotFound();case MarmotKitError_StickerNetwork() when stickerNetwork != null:
return stickerNetwork(_that.details);case MarmotKitError_StickerImport() when stickerImport != null:
return stickerImport(_that.details);case MarmotKitError_StickerImportUnsupported() when stickerImportUnsupported != null:
return stickerImportUnsupported();case MarmotKitError_InvalidEmojiSet() when invalidEmojiSet != null:
return invalidEmojiSet(_that.details);case MarmotKitError_EmojiSetNotFound() when emojiSetNotFound != null:
return emojiSetNotFound();case MarmotKitError_EmojiSetNetwork() when emojiSetNetwork != null:
return emojiSetNetwork(_that.details);case MarmotKitError_EmojiImageTooLarge() when emojiImageTooLarge != null:
return emojiImageTooLarge(_that.details);case MarmotKitError_EmojiImageUnsupported() when emojiImageUnsupported != null:
return emojiImageUnsupported(_that.details);case MarmotKitError_EmojiSetLimit() when emojiSetLimit != null:
return emojiSetLimit(_that.details);case MarmotKitError_EmojiSetChanged() when emojiSetChanged != null:
return emojiSetChanged(_that.currentEventIdHex);case MarmotKitError_EmojiSetInstallCancelled() when emojiSetInstallCancelled != null:
return emojiSetInstallCancelled();case MarmotKitError_AccountUnlinked() when accountUnlinked != null:
return accountUnlinked(_that.accountRef);case MarmotKitError_GroupRecoveryUnsettled() when groupRecoveryUnsettled != null:
return groupRecoveryUnsettled(_that.groupIdHex);case MarmotKitError_GroupRecoverySourceMismatch() when groupRecoverySourceMismatch != null:
return groupRecoverySourceMismatch(_that.groupIdHex);case MarmotKitError_Runtime() when runtime != null:
return runtime(_that.details);case MarmotKitError_AccountWorkerBusy() when accountWorkerBusy != null:
return accountWorkerBusy();case MarmotKitError_AccountWorkerResponseTimedOut() when accountWorkerResponseTimedOut != null:
return accountWorkerResponseTimedOut();case MarmotKitError_ChatWindowInvalidLimit() when chatWindowInvalidLimit != null:
return chatWindowInvalidLimit();case MarmotKitError_ChatWindowStale() when chatWindowStale != null:
return chatWindowStale();case MarmotKitError_ChatWindowAnchorOutside() when chatWindowAnchorOutside != null:
return chatWindowAnchorOutside();case MarmotKitError_ChatWindowClosed() when chatWindowClosed != null:
return chatWindowClosed();case MarmotKitError_ChatWindowQuery() when chatWindowQuery != null:
return chatWindowQuery(_that.details);case MarmotKitError_InvalidChatListQuery() when invalidChatListQuery != null:
return invalidChatListQuery(_that.reason);case MarmotKitError_ConversationWindowInvalidLimit() when conversationWindowInvalidLimit != null:
return conversationWindowInvalidLimit();case MarmotKitError_MessageDraftRevisionConflict() when messageDraftRevisionConflict != null:
return messageDraftRevisionConflict();case MarmotKitError_ConversationWindowStale() when conversationWindowStale != null:
return conversationWindowStale();case MarmotKitError_ConversationWindowWrongGeneration() when conversationWindowWrongGeneration != null:
return conversationWindowWrongGeneration();case MarmotKitError_ConversationWindowAnchorOutside() when conversationWindowAnchorOutside != null:
return conversationWindowAnchorOutside();case MarmotKitError_ConversationWindowClosed() when conversationWindowClosed != null:
return conversationWindowClosed();case MarmotKitError_ConversationWindowNotReady() when conversationWindowNotReady != null:
return conversationWindowNotReady();case MarmotKitError_ConversationWindowTimedOut() when conversationWindowTimedOut != null:
return conversationWindowTimedOut();case MarmotKitError_ConversationWindowInvalidTarget() when conversationWindowInvalidTarget != null:
return conversationWindowInvalidTarget();case MarmotKitError_ConversationWindowQuery() when conversationWindowQuery != null:
return conversationWindowQuery(_that.details);case MarmotKitError_ConversationWindowPresentation() when conversationWindowPresentation != null:
return conversationWindowPresentation(_that.details);case MarmotKitError_ConversationWindowMessageNotRetained() when conversationWindowMessageNotRetained != null:
return conversationWindowMessageNotRetained();case MarmotKitError_InvalidAppComponent() when invalidAppComponent != null:
return invalidAppComponent(_that.details);case MarmotKitError_ReactionNotFound() when reactionNotFound != null:
return reactionNotFound();case MarmotKitError_IncompatibleKeyPackage() when incompatibleKeyPackage != null:
return incompatibleKeyPackage();case MarmotKitError_RelayCheckRunning() when relayCheckRunning != null:
return relayCheckRunning();case _:
  return null;

}
}

}

/// @nodoc


class MarmotKitError_UserBlocked extends MarmotKitError {
  const MarmotKitError_UserBlocked(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_UserBlocked);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.userBlocked()';
}


}




/// @nodoc


class MarmotKitError_BlockListUnavailable extends MarmotKitError {
  const MarmotKitError_BlockListUnavailable(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_BlockListUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.blockListUnavailable()';
}


}




/// @nodoc


class MarmotKitError_BlockPublicationUncertain extends MarmotKitError {
  const MarmotKitError_BlockPublicationUncertain(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_BlockPublicationUncertain);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.blockPublicationUncertain()';
}


}




/// @nodoc


class MarmotKitError_ModerationReportingNotConfigured extends MarmotKitError {
  const MarmotKitError_ModerationReportingNotConfigured(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ModerationReportingNotConfigured);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.moderationReportingNotConfigured()';
}


}




/// @nodoc


class MarmotKitError_InvalidModerationReportConfig extends MarmotKitError {
  const MarmotKitError_InvalidModerationReportConfig({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidModerationReportConfigCopyWith<MarmotKitError_InvalidModerationReportConfig> get copyWith => _$MarmotKitError_InvalidModerationReportConfigCopyWithImpl<MarmotKitError_InvalidModerationReportConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidModerationReportConfig&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.invalidModerationReportConfig(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidModerationReportConfigCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidModerationReportConfigCopyWith(MarmotKitError_InvalidModerationReportConfig value, $Res Function(MarmotKitError_InvalidModerationReportConfig) _then) = _$MarmotKitError_InvalidModerationReportConfigCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_InvalidModerationReportConfigCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidModerationReportConfigCopyWith<$Res> {
  _$MarmotKitError_InvalidModerationReportConfigCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidModerationReportConfig _self;
  final $Res Function(MarmotKitError_InvalidModerationReportConfig) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_InvalidModerationReportConfig(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidReportedPublicKey extends MarmotKitError {
  const MarmotKitError_InvalidReportedPublicKey(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidReportedPublicKey);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.invalidReportedPublicKey()';
}


}




/// @nodoc


class MarmotKitError_CannotReportSelf extends MarmotKitError {
  const MarmotKitError_CannotReportSelf(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_CannotReportSelf);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.cannotReportSelf()';
}


}




/// @nodoc


class MarmotKitError_ModerationReportRateLimited extends MarmotKitError {
  const MarmotKitError_ModerationReportRateLimited(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ModerationReportRateLimited);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.moderationReportRateLimited()';
}


}




/// @nodoc


class MarmotKitError_InvalidEditTarget extends MarmotKitError {
  const MarmotKitError_InvalidEditTarget(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidEditTarget);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.invalidEditTarget()';
}


}




/// @nodoc


class MarmotKitError_ConsentRequired extends MarmotKitError {
  const MarmotKitError_ConsentRequired(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConsentRequired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.consentRequired()';
}


}




/// @nodoc


class MarmotKitError_InvalidProductAnalyticsConfiguration extends MarmotKitError {
  const MarmotKitError_InvalidProductAnalyticsConfiguration(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidProductAnalyticsConfiguration);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.invalidProductAnalyticsConfiguration()';
}


}




/// @nodoc


class MarmotKitError_InvalidProductObservation extends MarmotKitError {
  const MarmotKitError_InvalidProductObservation(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidProductObservation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.invalidProductObservation()';
}


}




/// @nodoc


class MarmotKitError_DuplicateIdentity extends MarmotKitError {
  const MarmotKitError_DuplicateIdentity({required this.account}): super._();
  

 final  String account;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_DuplicateIdentityCopyWith<MarmotKitError_DuplicateIdentity> get copyWith => _$MarmotKitError_DuplicateIdentityCopyWithImpl<MarmotKitError_DuplicateIdentity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_DuplicateIdentity&&(identical(other.account, account) || other.account == account));
}


@override
int get hashCode => Object.hash(runtimeType,account);

@override
String toString() {
  return 'MarmotKitError.duplicateIdentity(account: $account)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_DuplicateIdentityCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_DuplicateIdentityCopyWith(MarmotKitError_DuplicateIdentity value, $Res Function(MarmotKitError_DuplicateIdentity) _then) = _$MarmotKitError_DuplicateIdentityCopyWithImpl;
@useResult
$Res call({
 String account
});




}
/// @nodoc
class _$MarmotKitError_DuplicateIdentityCopyWithImpl<$Res>
    implements $MarmotKitError_DuplicateIdentityCopyWith<$Res> {
  _$MarmotKitError_DuplicateIdentityCopyWithImpl(this._self, this._then);

  final MarmotKitError_DuplicateIdentity _self;
  final $Res Function(MarmotKitError_DuplicateIdentity) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? account = null,}) {
  return _then(MarmotKitError_DuplicateIdentity(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_UnknownAccount extends MarmotKitError {
  const MarmotKitError_UnknownAccount({required this.accountRef}): super._();
  

 final  String accountRef;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_UnknownAccountCopyWith<MarmotKitError_UnknownAccount> get copyWith => _$MarmotKitError_UnknownAccountCopyWithImpl<MarmotKitError_UnknownAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_UnknownAccount&&(identical(other.accountRef, accountRef) || other.accountRef == accountRef));
}


@override
int get hashCode => Object.hash(runtimeType,accountRef);

@override
String toString() {
  return 'MarmotKitError.unknownAccount(accountRef: $accountRef)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_UnknownAccountCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_UnknownAccountCopyWith(MarmotKitError_UnknownAccount value, $Res Function(MarmotKitError_UnknownAccount) _then) = _$MarmotKitError_UnknownAccountCopyWithImpl;
@useResult
$Res call({
 String accountRef
});




}
/// @nodoc
class _$MarmotKitError_UnknownAccountCopyWithImpl<$Res>
    implements $MarmotKitError_UnknownAccountCopyWith<$Res> {
  _$MarmotKitError_UnknownAccountCopyWithImpl(this._self, this._then);

  final MarmotKitError_UnknownAccount _self;
  final $Res Function(MarmotKitError_UnknownAccount) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountRef = null,}) {
  return _then(MarmotKitError_UnknownAccount(
accountRef: null == accountRef ? _self.accountRef : accountRef // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_UnknownGroup extends MarmotKitError {
  const MarmotKitError_UnknownGroup({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_UnknownGroupCopyWith<MarmotKitError_UnknownGroup> get copyWith => _$MarmotKitError_UnknownGroupCopyWithImpl<MarmotKitError_UnknownGroup>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_UnknownGroup&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.unknownGroup(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_UnknownGroupCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_UnknownGroupCopyWith(MarmotKitError_UnknownGroup value, $Res Function(MarmotKitError_UnknownGroup) _then) = _$MarmotKitError_UnknownGroupCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_UnknownGroupCopyWithImpl<$Res>
    implements $MarmotKitError_UnknownGroupCopyWith<$Res> {
  _$MarmotKitError_UnknownGroupCopyWithImpl(this._self, this._then);

  final MarmotKitError_UnknownGroup _self;
  final $Res Function(MarmotKitError_UnknownGroup) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_UnknownGroup(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_GroupInviteNotPending extends MarmotKitError {
  const MarmotKitError_GroupInviteNotPending(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupInviteNotPending);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.groupInviteNotPending()';
}


}




/// @nodoc


class MarmotKitError_CreatedGroupProjectionUnavailable extends MarmotKitError {
  const MarmotKitError_CreatedGroupProjectionUnavailable({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_CreatedGroupProjectionUnavailableCopyWith<MarmotKitError_CreatedGroupProjectionUnavailable> get copyWith => _$MarmotKitError_CreatedGroupProjectionUnavailableCopyWithImpl<MarmotKitError_CreatedGroupProjectionUnavailable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_CreatedGroupProjectionUnavailable&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.createdGroupProjectionUnavailable(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_CreatedGroupProjectionUnavailableCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_CreatedGroupProjectionUnavailableCopyWith(MarmotKitError_CreatedGroupProjectionUnavailable value, $Res Function(MarmotKitError_CreatedGroupProjectionUnavailable) _then) = _$MarmotKitError_CreatedGroupProjectionUnavailableCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_CreatedGroupProjectionUnavailableCopyWithImpl<$Res>
    implements $MarmotKitError_CreatedGroupProjectionUnavailableCopyWith<$Res> {
  _$MarmotKitError_CreatedGroupProjectionUnavailableCopyWithImpl(this._self, this._then);

  final MarmotKitError_CreatedGroupProjectionUnavailable _self;
  final $Res Function(MarmotKitError_CreatedGroupProjectionUnavailable) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_CreatedGroupProjectionUnavailable(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_CreatedGroupMemberReportUnavailable extends MarmotKitError {
  const MarmotKitError_CreatedGroupMemberReportUnavailable({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_CreatedGroupMemberReportUnavailableCopyWith<MarmotKitError_CreatedGroupMemberReportUnavailable> get copyWith => _$MarmotKitError_CreatedGroupMemberReportUnavailableCopyWithImpl<MarmotKitError_CreatedGroupMemberReportUnavailable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_CreatedGroupMemberReportUnavailable&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.createdGroupMemberReportUnavailable(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_CreatedGroupMemberReportUnavailableCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_CreatedGroupMemberReportUnavailableCopyWith(MarmotKitError_CreatedGroupMemberReportUnavailable value, $Res Function(MarmotKitError_CreatedGroupMemberReportUnavailable) _then) = _$MarmotKitError_CreatedGroupMemberReportUnavailableCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_CreatedGroupMemberReportUnavailableCopyWithImpl<$Res>
    implements $MarmotKitError_CreatedGroupMemberReportUnavailableCopyWith<$Res> {
  _$MarmotKitError_CreatedGroupMemberReportUnavailableCopyWithImpl(this._self, this._then);

  final MarmotKitError_CreatedGroupMemberReportUnavailable _self;
  final $Res Function(MarmotKitError_CreatedGroupMemberReportUnavailable) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_CreatedGroupMemberReportUnavailable(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidGroupMembershipPage extends MarmotKitError {
  const MarmotKitError_InvalidGroupMembershipPage({required this.maxGroups}): super._();
  

 final  BigInt maxGroups;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidGroupMembershipPageCopyWith<MarmotKitError_InvalidGroupMembershipPage> get copyWith => _$MarmotKitError_InvalidGroupMembershipPageCopyWithImpl<MarmotKitError_InvalidGroupMembershipPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidGroupMembershipPage&&(identical(other.maxGroups, maxGroups) || other.maxGroups == maxGroups));
}


@override
int get hashCode => Object.hash(runtimeType,maxGroups);

@override
String toString() {
  return 'MarmotKitError.invalidGroupMembershipPage(maxGroups: $maxGroups)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidGroupMembershipPageCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidGroupMembershipPageCopyWith(MarmotKitError_InvalidGroupMembershipPage value, $Res Function(MarmotKitError_InvalidGroupMembershipPage) _then) = _$MarmotKitError_InvalidGroupMembershipPageCopyWithImpl;
@useResult
$Res call({
 BigInt maxGroups
});




}
/// @nodoc
class _$MarmotKitError_InvalidGroupMembershipPageCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidGroupMembershipPageCopyWith<$Res> {
  _$MarmotKitError_InvalidGroupMembershipPageCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidGroupMembershipPage _self;
  final $Res Function(MarmotKitError_InvalidGroupMembershipPage) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxGroups = null,}) {
  return _then(MarmotKitError_InvalidGroupMembershipPage(
maxGroups: null == maxGroups ? _self.maxGroups : maxGroups // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidCachedIdentityPage extends MarmotKitError {
  const MarmotKitError_InvalidCachedIdentityPage({required this.maxAccounts}): super._();
  

 final  BigInt maxAccounts;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidCachedIdentityPageCopyWith<MarmotKitError_InvalidCachedIdentityPage> get copyWith => _$MarmotKitError_InvalidCachedIdentityPageCopyWithImpl<MarmotKitError_InvalidCachedIdentityPage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidCachedIdentityPage&&(identical(other.maxAccounts, maxAccounts) || other.maxAccounts == maxAccounts));
}


@override
int get hashCode => Object.hash(runtimeType,maxAccounts);

@override
String toString() {
  return 'MarmotKitError.invalidCachedIdentityPage(maxAccounts: $maxAccounts)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidCachedIdentityPageCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidCachedIdentityPageCopyWith(MarmotKitError_InvalidCachedIdentityPage value, $Res Function(MarmotKitError_InvalidCachedIdentityPage) _then) = _$MarmotKitError_InvalidCachedIdentityPageCopyWithImpl;
@useResult
$Res call({
 BigInt maxAccounts
});




}
/// @nodoc
class _$MarmotKitError_InvalidCachedIdentityPageCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidCachedIdentityPageCopyWith<$Res> {
  _$MarmotKitError_InvalidCachedIdentityPageCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidCachedIdentityPage _self;
  final $Res Function(MarmotKitError_InvalidCachedIdentityPage) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxAccounts = null,}) {
  return _then(MarmotKitError_InvalidCachedIdentityPage(
maxAccounts: null == maxAccounts ? _self.maxAccounts : maxAccounts // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidPublicEventReferences extends MarmotKitError {
  const MarmotKitError_InvalidPublicEventReferences({required this.maxReferences}): super._();
  

 final  BigInt maxReferences;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidPublicEventReferencesCopyWith<MarmotKitError_InvalidPublicEventReferences> get copyWith => _$MarmotKitError_InvalidPublicEventReferencesCopyWithImpl<MarmotKitError_InvalidPublicEventReferences>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidPublicEventReferences&&(identical(other.maxReferences, maxReferences) || other.maxReferences == maxReferences));
}


@override
int get hashCode => Object.hash(runtimeType,maxReferences);

@override
String toString() {
  return 'MarmotKitError.invalidPublicEventReferences(maxReferences: $maxReferences)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidPublicEventReferencesCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidPublicEventReferencesCopyWith(MarmotKitError_InvalidPublicEventReferences value, $Res Function(MarmotKitError_InvalidPublicEventReferences) _then) = _$MarmotKitError_InvalidPublicEventReferencesCopyWithImpl;
@useResult
$Res call({
 BigInt maxReferences
});




}
/// @nodoc
class _$MarmotKitError_InvalidPublicEventReferencesCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidPublicEventReferencesCopyWith<$Res> {
  _$MarmotKitError_InvalidPublicEventReferencesCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidPublicEventReferences _self;
  final $Res Function(MarmotKitError_InvalidPublicEventReferences) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxReferences = null,}) {
  return _then(MarmotKitError_InvalidPublicEventReferences(
maxReferences: null == maxReferences ? _self.maxReferences : maxReferences // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class MarmotKitError_GroupHydrationPending extends MarmotKitError {
  const MarmotKitError_GroupHydrationPending({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_GroupHydrationPendingCopyWith<MarmotKitError_GroupHydrationPending> get copyWith => _$MarmotKitError_GroupHydrationPendingCopyWithImpl<MarmotKitError_GroupHydrationPending>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupHydrationPending&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.groupHydrationPending(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_GroupHydrationPendingCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_GroupHydrationPendingCopyWith(MarmotKitError_GroupHydrationPending value, $Res Function(MarmotKitError_GroupHydrationPending) _then) = _$MarmotKitError_GroupHydrationPendingCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_GroupHydrationPendingCopyWithImpl<$Res>
    implements $MarmotKitError_GroupHydrationPendingCopyWith<$Res> {
  _$MarmotKitError_GroupHydrationPendingCopyWithImpl(this._self, this._then);

  final MarmotKitError_GroupHydrationPending _self;
  final $Res Function(MarmotKitError_GroupHydrationPending) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_GroupHydrationPending(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_DirectConversationIndexNotReady extends MarmotKitError {
  const MarmotKitError_DirectConversationIndexNotReady(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_DirectConversationIndexNotReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.directConversationIndexNotReady()';
}


}




/// @nodoc


class MarmotKitError_ChatPresentationNotReady extends MarmotKitError {
  const MarmotKitError_ChatPresentationNotReady(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ChatPresentationNotReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.chatPresentationNotReady()';
}


}




/// @nodoc


class MarmotKitError_InvalidChatPin extends MarmotKitError {
  const MarmotKitError_InvalidChatPin({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidChatPinCopyWith<MarmotKitError_InvalidChatPin> get copyWith => _$MarmotKitError_InvalidChatPinCopyWithImpl<MarmotKitError_InvalidChatPin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidChatPin&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.invalidChatPin(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidChatPinCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidChatPinCopyWith(MarmotKitError_InvalidChatPin value, $Res Function(MarmotKitError_InvalidChatPin) _then) = _$MarmotKitError_InvalidChatPinCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_InvalidChatPinCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidChatPinCopyWith<$Res> {
  _$MarmotKitError_InvalidChatPinCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidChatPin _self;
  final $Res Function(MarmotKitError_InvalidChatPin) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_InvalidChatPin(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidMessageDraft extends MarmotKitError {
  const MarmotKitError_InvalidMessageDraft({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidMessageDraftCopyWith<MarmotKitError_InvalidMessageDraft> get copyWith => _$MarmotKitError_InvalidMessageDraftCopyWithImpl<MarmotKitError_InvalidMessageDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidMessageDraft&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.invalidMessageDraft(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidMessageDraftCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidMessageDraftCopyWith(MarmotKitError_InvalidMessageDraft value, $Res Function(MarmotKitError_InvalidMessageDraft) _then) = _$MarmotKitError_InvalidMessageDraftCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_InvalidMessageDraftCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidMessageDraftCopyWith<$Res> {
  _$MarmotKitError_InvalidMessageDraftCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidMessageDraft _self;
  final $Res Function(MarmotKitError_InvalidMessageDraft) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_InvalidMessageDraft(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidMediaReference extends MarmotKitError {
  const MarmotKitError_InvalidMediaReference({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidMediaReferenceCopyWith<MarmotKitError_InvalidMediaReference> get copyWith => _$MarmotKitError_InvalidMediaReferenceCopyWithImpl<MarmotKitError_InvalidMediaReference>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidMediaReference&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.invalidMediaReference(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidMediaReferenceCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidMediaReferenceCopyWith(MarmotKitError_InvalidMediaReference value, $Res Function(MarmotKitError_InvalidMediaReference) _then) = _$MarmotKitError_InvalidMediaReferenceCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_InvalidMediaReferenceCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidMediaReferenceCopyWith<$Res> {
  _$MarmotKitError_InvalidMediaReferenceCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidMediaReference _self;
  final $Res Function(MarmotKitError_InvalidMediaReference) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_InvalidMediaReference(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_MediaReferenceStaleEpoch extends MarmotKitError {
  const MarmotKitError_MediaReferenceStaleEpoch({required this.sourceEpoch, required this.currentEpoch}): super._();
  

 final  BigInt sourceEpoch;
 final  BigInt currentEpoch;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_MediaReferenceStaleEpochCopyWith<MarmotKitError_MediaReferenceStaleEpoch> get copyWith => _$MarmotKitError_MediaReferenceStaleEpochCopyWithImpl<MarmotKitError_MediaReferenceStaleEpoch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_MediaReferenceStaleEpoch&&(identical(other.sourceEpoch, sourceEpoch) || other.sourceEpoch == sourceEpoch)&&(identical(other.currentEpoch, currentEpoch) || other.currentEpoch == currentEpoch));
}


@override
int get hashCode => Object.hash(runtimeType,sourceEpoch,currentEpoch);

@override
String toString() {
  return 'MarmotKitError.mediaReferenceStaleEpoch(sourceEpoch: $sourceEpoch, currentEpoch: $currentEpoch)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_MediaReferenceStaleEpochCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_MediaReferenceStaleEpochCopyWith(MarmotKitError_MediaReferenceStaleEpoch value, $Res Function(MarmotKitError_MediaReferenceStaleEpoch) _then) = _$MarmotKitError_MediaReferenceStaleEpochCopyWithImpl;
@useResult
$Res call({
 BigInt sourceEpoch, BigInt currentEpoch
});




}
/// @nodoc
class _$MarmotKitError_MediaReferenceStaleEpochCopyWithImpl<$Res>
    implements $MarmotKitError_MediaReferenceStaleEpochCopyWith<$Res> {
  _$MarmotKitError_MediaReferenceStaleEpochCopyWithImpl(this._self, this._then);

  final MarmotKitError_MediaReferenceStaleEpoch _self;
  final $Res Function(MarmotKitError_MediaReferenceStaleEpoch) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sourceEpoch = null,Object? currentEpoch = null,}) {
  return _then(MarmotKitError_MediaReferenceStaleEpoch(
sourceEpoch: null == sourceEpoch ? _self.sourceEpoch : sourceEpoch // ignore: cast_nullable_to_non_nullable
as BigInt,currentEpoch: null == currentEpoch ? _self.currentEpoch : currentEpoch // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class MarmotKitError_MediaReferenceEpochUnsettled extends MarmotKitError {
  const MarmotKitError_MediaReferenceEpochUnsettled({required this.sourceEpoch}): super._();
  

 final  BigInt sourceEpoch;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_MediaReferenceEpochUnsettledCopyWith<MarmotKitError_MediaReferenceEpochUnsettled> get copyWith => _$MarmotKitError_MediaReferenceEpochUnsettledCopyWithImpl<MarmotKitError_MediaReferenceEpochUnsettled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_MediaReferenceEpochUnsettled&&(identical(other.sourceEpoch, sourceEpoch) || other.sourceEpoch == sourceEpoch));
}


@override
int get hashCode => Object.hash(runtimeType,sourceEpoch);

@override
String toString() {
  return 'MarmotKitError.mediaReferenceEpochUnsettled(sourceEpoch: $sourceEpoch)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_MediaReferenceEpochUnsettledCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_MediaReferenceEpochUnsettledCopyWith(MarmotKitError_MediaReferenceEpochUnsettled value, $Res Function(MarmotKitError_MediaReferenceEpochUnsettled) _then) = _$MarmotKitError_MediaReferenceEpochUnsettledCopyWithImpl;
@useResult
$Res call({
 BigInt sourceEpoch
});




}
/// @nodoc
class _$MarmotKitError_MediaReferenceEpochUnsettledCopyWithImpl<$Res>
    implements $MarmotKitError_MediaReferenceEpochUnsettledCopyWith<$Res> {
  _$MarmotKitError_MediaReferenceEpochUnsettledCopyWithImpl(this._self, this._then);

  final MarmotKitError_MediaReferenceEpochUnsettled _self;
  final $Res Function(MarmotKitError_MediaReferenceEpochUnsettled) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sourceEpoch = null,}) {
  return _then(MarmotKitError_MediaReferenceEpochUnsettled(
sourceEpoch: null == sourceEpoch ? _self.sourceEpoch : sourceEpoch // ignore: cast_nullable_to_non_nullable
as BigInt,
  ));
}


}

/// @nodoc


class MarmotKitError_MediaAttachmentRejected extends MarmotKitError {
  const MarmotKitError_MediaAttachmentRejected({required this.kind, required this.details}): super._();
  

 final  MediaAttachmentRejectionKindFfi kind;
 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_MediaAttachmentRejectedCopyWith<MarmotKitError_MediaAttachmentRejected> get copyWith => _$MarmotKitError_MediaAttachmentRejectedCopyWithImpl<MarmotKitError_MediaAttachmentRejected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_MediaAttachmentRejected&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,kind,details);

@override
String toString() {
  return 'MarmotKitError.mediaAttachmentRejected(kind: $kind, details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_MediaAttachmentRejectedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_MediaAttachmentRejectedCopyWith(MarmotKitError_MediaAttachmentRejected value, $Res Function(MarmotKitError_MediaAttachmentRejected) _then) = _$MarmotKitError_MediaAttachmentRejectedCopyWithImpl;
@useResult
$Res call({
 MediaAttachmentRejectionKindFfi kind, String details
});




}
/// @nodoc
class _$MarmotKitError_MediaAttachmentRejectedCopyWithImpl<$Res>
    implements $MarmotKitError_MediaAttachmentRejectedCopyWith<$Res> {
  _$MarmotKitError_MediaAttachmentRejectedCopyWithImpl(this._self, this._then);

  final MarmotKitError_MediaAttachmentRejected _self;
  final $Res Function(MarmotKitError_MediaAttachmentRejected) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? details = null,}) {
  return _then(MarmotKitError_MediaAttachmentRejected(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MediaAttachmentRejectionKindFfi,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_MediaUnfetchable extends MarmotKitError {
  const MarmotKitError_MediaUnfetchable({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_MediaUnfetchableCopyWith<MarmotKitError_MediaUnfetchable> get copyWith => _$MarmotKitError_MediaUnfetchableCopyWithImpl<MarmotKitError_MediaUnfetchable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_MediaUnfetchable&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.mediaUnfetchable(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_MediaUnfetchableCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_MediaUnfetchableCopyWith(MarmotKitError_MediaUnfetchable value, $Res Function(MarmotKitError_MediaUnfetchable) _then) = _$MarmotKitError_MediaUnfetchableCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_MediaUnfetchableCopyWithImpl<$Res>
    implements $MarmotKitError_MediaUnfetchableCopyWith<$Res> {
  _$MarmotKitError_MediaUnfetchableCopyWithImpl(this._self, this._then);

  final MarmotKitError_MediaUnfetchable _self;
  final $Res Function(MarmotKitError_MediaUnfetchable) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_MediaUnfetchable(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_MediaDownloadFailed extends MarmotKitError {
  const MarmotKitError_MediaDownloadFailed({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_MediaDownloadFailedCopyWith<MarmotKitError_MediaDownloadFailed> get copyWith => _$MarmotKitError_MediaDownloadFailedCopyWithImpl<MarmotKitError_MediaDownloadFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_MediaDownloadFailed&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.mediaDownloadFailed(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_MediaDownloadFailedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_MediaDownloadFailedCopyWith(MarmotKitError_MediaDownloadFailed value, $Res Function(MarmotKitError_MediaDownloadFailed) _then) = _$MarmotKitError_MediaDownloadFailedCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_MediaDownloadFailedCopyWithImpl<$Res>
    implements $MarmotKitError_MediaDownloadFailedCopyWith<$Res> {
  _$MarmotKitError_MediaDownloadFailedCopyWithImpl(this._self, this._then);

  final MarmotKitError_MediaDownloadFailed _self;
  final $Res Function(MarmotKitError_MediaDownloadFailed) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_MediaDownloadFailed(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidHex extends MarmotKitError {
  const MarmotKitError_InvalidHex({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidHexCopyWith<MarmotKitError_InvalidHex> get copyWith => _$MarmotKitError_InvalidHexCopyWithImpl<MarmotKitError_InvalidHex>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidHex&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.invalidHex(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidHexCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidHexCopyWith(MarmotKitError_InvalidHex value, $Res Function(MarmotKitError_InvalidHex) _then) = _$MarmotKitError_InvalidHexCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_InvalidHexCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidHexCopyWith<$Res> {
  _$MarmotKitError_InvalidHexCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidHex _self;
  final $Res Function(MarmotKitError_InvalidHex) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_InvalidHex(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidIdentity extends MarmotKitError {
  const MarmotKitError_InvalidIdentity({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidIdentityCopyWith<MarmotKitError_InvalidIdentity> get copyWith => _$MarmotKitError_InvalidIdentityCopyWithImpl<MarmotKitError_InvalidIdentity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidIdentity&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.invalidIdentity(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidIdentityCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidIdentityCopyWith(MarmotKitError_InvalidIdentity value, $Res Function(MarmotKitError_InvalidIdentity) _then) = _$MarmotKitError_InvalidIdentityCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_InvalidIdentityCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidIdentityCopyWith<$Res> {
  _$MarmotKitError_InvalidIdentityCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidIdentity _self;
  final $Res Function(MarmotKitError_InvalidIdentity) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_InvalidIdentity(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidKeyPackageEvent extends MarmotKitError {
  const MarmotKitError_InvalidKeyPackageEvent({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidKeyPackageEventCopyWith<MarmotKitError_InvalidKeyPackageEvent> get copyWith => _$MarmotKitError_InvalidKeyPackageEventCopyWithImpl<MarmotKitError_InvalidKeyPackageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidKeyPackageEvent&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.invalidKeyPackageEvent(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidKeyPackageEventCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidKeyPackageEventCopyWith(MarmotKitError_InvalidKeyPackageEvent value, $Res Function(MarmotKitError_InvalidKeyPackageEvent) _then) = _$MarmotKitError_InvalidKeyPackageEventCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_InvalidKeyPackageEventCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidKeyPackageEventCopyWith<$Res> {
  _$MarmotKitError_InvalidKeyPackageEventCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidKeyPackageEvent _self;
  final $Res Function(MarmotKitError_InvalidKeyPackageEvent) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_InvalidKeyPackageEvent(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_MissingKeyPackage extends MarmotKitError {
  const MarmotKitError_MissingKeyPackage({required this.account, required this.reason}): super._();
  

 final  String account;
 final  MissingKeyPackageReasonFfi reason;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_MissingKeyPackageCopyWith<MarmotKitError_MissingKeyPackage> get copyWith => _$MarmotKitError_MissingKeyPackageCopyWithImpl<MarmotKitError_MissingKeyPackage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_MissingKeyPackage&&(identical(other.account, account) || other.account == account)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,account,reason);

@override
String toString() {
  return 'MarmotKitError.missingKeyPackage(account: $account, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_MissingKeyPackageCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_MissingKeyPackageCopyWith(MarmotKitError_MissingKeyPackage value, $Res Function(MarmotKitError_MissingKeyPackage) _then) = _$MarmotKitError_MissingKeyPackageCopyWithImpl;
@useResult
$Res call({
 String account, MissingKeyPackageReasonFfi reason
});




}
/// @nodoc
class _$MarmotKitError_MissingKeyPackageCopyWithImpl<$Res>
    implements $MarmotKitError_MissingKeyPackageCopyWith<$Res> {
  _$MarmotKitError_MissingKeyPackageCopyWithImpl(this._self, this._then);

  final MarmotKitError_MissingKeyPackage _self;
  final $Res Function(MarmotKitError_MissingKeyPackage) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? account = null,Object? reason = null,}) {
  return _then(MarmotKitError_MissingKeyPackage(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as MissingKeyPackageReasonFfi,
  ));
}


}

/// @nodoc


class MarmotKitError_MissingMemberInboxRoute extends MarmotKitError {
  const MarmotKitError_MissingMemberInboxRoute({required this.account}): super._();
  

 final  String account;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_MissingMemberInboxRouteCopyWith<MarmotKitError_MissingMemberInboxRoute> get copyWith => _$MarmotKitError_MissingMemberInboxRouteCopyWithImpl<MarmotKitError_MissingMemberInboxRoute>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_MissingMemberInboxRoute&&(identical(other.account, account) || other.account == account));
}


@override
int get hashCode => Object.hash(runtimeType,account);

@override
String toString() {
  return 'MarmotKitError.missingMemberInboxRoute(account: $account)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_MissingMemberInboxRouteCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_MissingMemberInboxRouteCopyWith(MarmotKitError_MissingMemberInboxRoute value, $Res Function(MarmotKitError_MissingMemberInboxRoute) _then) = _$MarmotKitError_MissingMemberInboxRouteCopyWithImpl;
@useResult
$Res call({
 String account
});




}
/// @nodoc
class _$MarmotKitError_MissingMemberInboxRouteCopyWithImpl<$Res>
    implements $MarmotKitError_MissingMemberInboxRouteCopyWith<$Res> {
  _$MarmotKitError_MissingMemberInboxRouteCopyWithImpl(this._self, this._then);

  final MarmotKitError_MissingMemberInboxRoute _self;
  final $Res Function(MarmotKitError_MissingMemberInboxRoute) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? account = null,}) {
  return _then(MarmotKitError_MissingMemberInboxRoute(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_DirectoryLookupIncomplete extends MarmotKitError {
  const MarmotKitError_DirectoryLookupIncomplete({required this.account}): super._();
  

 final  String account;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_DirectoryLookupIncompleteCopyWith<MarmotKitError_DirectoryLookupIncomplete> get copyWith => _$MarmotKitError_DirectoryLookupIncompleteCopyWithImpl<MarmotKitError_DirectoryLookupIncomplete>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_DirectoryLookupIncomplete&&(identical(other.account, account) || other.account == account));
}


@override
int get hashCode => Object.hash(runtimeType,account);

@override
String toString() {
  return 'MarmotKitError.directoryLookupIncomplete(account: $account)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_DirectoryLookupIncompleteCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_DirectoryLookupIncompleteCopyWith(MarmotKitError_DirectoryLookupIncomplete value, $Res Function(MarmotKitError_DirectoryLookupIncomplete) _then) = _$MarmotKitError_DirectoryLookupIncompleteCopyWithImpl;
@useResult
$Res call({
 String account
});




}
/// @nodoc
class _$MarmotKitError_DirectoryLookupIncompleteCopyWithImpl<$Res>
    implements $MarmotKitError_DirectoryLookupIncompleteCopyWith<$Res> {
  _$MarmotKitError_DirectoryLookupIncompleteCopyWithImpl(this._self, this._then);

  final MarmotKitError_DirectoryLookupIncomplete _self;
  final $Res Function(MarmotKitError_DirectoryLookupIncomplete) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? account = null,}) {
  return _then(MarmotKitError_DirectoryLookupIncomplete(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_Publish extends MarmotKitError {
  const MarmotKitError_Publish({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_PublishCopyWith<MarmotKitError_Publish> get copyWith => _$MarmotKitError_PublishCopyWithImpl<MarmotKitError_Publish>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_Publish&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.publish(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_PublishCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_PublishCopyWith(MarmotKitError_Publish value, $Res Function(MarmotKitError_Publish) _then) = _$MarmotKitError_PublishCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_PublishCopyWithImpl<$Res>
    implements $MarmotKitError_PublishCopyWith<$Res> {
  _$MarmotKitError_PublishCopyWithImpl(this._self, this._then);

  final MarmotKitError_Publish _self;
  final $Res Function(MarmotKitError_Publish) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_Publish(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_EventTooLarge extends MarmotKitError {
  const MarmotKitError_EventTooLarge({required this.artifact, required this.sizeClass}): super._();
  

 final  OversizedArtifactFfi artifact;
 final  EventSizeClassFfi sizeClass;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_EventTooLargeCopyWith<MarmotKitError_EventTooLarge> get copyWith => _$MarmotKitError_EventTooLargeCopyWithImpl<MarmotKitError_EventTooLarge>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_EventTooLarge&&(identical(other.artifact, artifact) || other.artifact == artifact)&&(identical(other.sizeClass, sizeClass) || other.sizeClass == sizeClass));
}


@override
int get hashCode => Object.hash(runtimeType,artifact,sizeClass);

@override
String toString() {
  return 'MarmotKitError.eventTooLarge(artifact: $artifact, sizeClass: $sizeClass)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_EventTooLargeCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_EventTooLargeCopyWith(MarmotKitError_EventTooLarge value, $Res Function(MarmotKitError_EventTooLarge) _then) = _$MarmotKitError_EventTooLargeCopyWithImpl;
@useResult
$Res call({
 OversizedArtifactFfi artifact, EventSizeClassFfi sizeClass
});




}
/// @nodoc
class _$MarmotKitError_EventTooLargeCopyWithImpl<$Res>
    implements $MarmotKitError_EventTooLargeCopyWith<$Res> {
  _$MarmotKitError_EventTooLargeCopyWithImpl(this._self, this._then);

  final MarmotKitError_EventTooLarge _self;
  final $Res Function(MarmotKitError_EventTooLarge) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? artifact = null,Object? sizeClass = null,}) {
  return _then(MarmotKitError_EventTooLarge(
artifact: null == artifact ? _self.artifact : artifact // ignore: cast_nullable_to_non_nullable
as OversizedArtifactFfi,sizeClass: null == sizeClass ? _self.sizeClass : sizeClass // ignore: cast_nullable_to_non_nullable
as EventSizeClassFfi,
  ));
}


}

/// @nodoc


class MarmotKitError_NoUsableRelay extends MarmotKitError {
  const MarmotKitError_NoUsableRelay(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_NoUsableRelay);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.noUsableRelay()';
}


}




/// @nodoc


class MarmotKitError_FollowListUnavailable extends MarmotKitError {
  const MarmotKitError_FollowListUnavailable(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_FollowListUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.followListUnavailable()';
}


}




/// @nodoc


class MarmotKitError_FollowListTooLarge extends MarmotKitError {
  const MarmotKitError_FollowListTooLarge(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_FollowListTooLarge);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.followListTooLarge()';
}


}




/// @nodoc


class MarmotKitError_TransportClosed extends MarmotKitError {
  const MarmotKitError_TransportClosed(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_TransportClosed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.transportClosed()';
}


}




/// @nodoc


class MarmotKitError_RuntimeBusy extends MarmotKitError {
  const MarmotKitError_RuntimeBusy(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_RuntimeBusy);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.runtimeBusy()';
}


}




/// @nodoc


class MarmotKitError_AccountSessionBusy extends MarmotKitError {
  const MarmotKitError_AccountSessionBusy(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AccountSessionBusy);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.accountSessionBusy()';
}


}




/// @nodoc


class MarmotKitError_AccountSetupRecoveryRequired extends MarmotKitError {
  const MarmotKitError_AccountSetupRecoveryRequired(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AccountSetupRecoveryRequired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.accountSetupRecoveryRequired()';
}


}




/// @nodoc


class MarmotKitError_AccountSetupRetryRequired extends MarmotKitError {
  const MarmotKitError_AccountSetupRetryRequired(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AccountSetupRetryRequired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.accountSetupRetryRequired()';
}


}




/// @nodoc


class MarmotKitError_OnboardingActionUnavailable extends MarmotKitError {
  const MarmotKitError_OnboardingActionUnavailable(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_OnboardingActionUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.onboardingActionUnavailable()';
}


}




/// @nodoc


class MarmotKitError_OnboardingRequired extends MarmotKitError {
  const MarmotKitError_OnboardingRequired(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_OnboardingRequired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.onboardingRequired()';
}


}




/// @nodoc


class MarmotKitError_AccountSetupResetNotApplicable extends MarmotKitError {
  const MarmotKitError_AccountSetupResetNotApplicable(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AccountSetupResetNotApplicable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.accountSetupResetNotApplicable()';
}


}




/// @nodoc


class MarmotKitError_AccountSetupKeyPackageRecoveryAvailable extends MarmotKitError {
  const MarmotKitError_AccountSetupKeyPackageRecoveryAvailable(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AccountSetupKeyPackageRecoveryAvailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.accountSetupKeyPackageRecoveryAvailable()';
}


}




/// @nodoc


class MarmotKitError_RuntimeStopping extends MarmotKitError {
  const MarmotKitError_RuntimeStopping(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_RuntimeStopping);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.runtimeStopping()';
}


}




/// @nodoc


class MarmotKitError_AttachmentModeRequired extends MarmotKitError {
  const MarmotKitError_AttachmentModeRequired(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AttachmentModeRequired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.attachmentModeRequired()';
}


}




/// @nodoc


class MarmotKitError_AttachmentAccountSignedOut extends MarmotKitError {
  const MarmotKitError_AttachmentAccountSignedOut(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AttachmentAccountSignedOut);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.attachmentAccountSignedOut()';
}


}




/// @nodoc


class MarmotKitError_AccountCatchUp extends MarmotKitError {
  const MarmotKitError_AccountCatchUp({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_AccountCatchUpCopyWith<MarmotKitError_AccountCatchUp> get copyWith => _$MarmotKitError_AccountCatchUpCopyWithImpl<MarmotKitError_AccountCatchUp>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AccountCatchUp&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.accountCatchUp(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_AccountCatchUpCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_AccountCatchUpCopyWith(MarmotKitError_AccountCatchUp value, $Res Function(MarmotKitError_AccountCatchUp) _then) = _$MarmotKitError_AccountCatchUpCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_AccountCatchUpCopyWithImpl<$Res>
    implements $MarmotKitError_AccountCatchUpCopyWith<$Res> {
  _$MarmotKitError_AccountCatchUpCopyWithImpl(this._self, this._then);

  final MarmotKitError_AccountCatchUp _self;
  final $Res Function(MarmotKitError_AccountCatchUp) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_AccountCatchUp(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_NotGroupAdmin extends MarmotKitError {
  const MarmotKitError_NotGroupAdmin({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_NotGroupAdminCopyWith<MarmotKitError_NotGroupAdmin> get copyWith => _$MarmotKitError_NotGroupAdminCopyWithImpl<MarmotKitError_NotGroupAdmin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_NotGroupAdmin&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.notGroupAdmin(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_NotGroupAdminCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_NotGroupAdminCopyWith(MarmotKitError_NotGroupAdmin value, $Res Function(MarmotKitError_NotGroupAdmin) _then) = _$MarmotKitError_NotGroupAdminCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_NotGroupAdminCopyWithImpl<$Res>
    implements $MarmotKitError_NotGroupAdminCopyWith<$Res> {
  _$MarmotKitError_NotGroupAdminCopyWithImpl(this._self, this._then);

  final MarmotKitError_NotGroupAdmin _self;
  final $Res Function(MarmotKitError_NotGroupAdmin) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_NotGroupAdmin(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_AdminCannotSelfRemove extends MarmotKitError {
  const MarmotKitError_AdminCannotSelfRemove({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_AdminCannotSelfRemoveCopyWith<MarmotKitError_AdminCannotSelfRemove> get copyWith => _$MarmotKitError_AdminCannotSelfRemoveCopyWithImpl<MarmotKitError_AdminCannotSelfRemove>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AdminCannotSelfRemove&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.adminCannotSelfRemove(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_AdminCannotSelfRemoveCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_AdminCannotSelfRemoveCopyWith(MarmotKitError_AdminCannotSelfRemove value, $Res Function(MarmotKitError_AdminCannotSelfRemove) _then) = _$MarmotKitError_AdminCannotSelfRemoveCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_AdminCannotSelfRemoveCopyWithImpl<$Res>
    implements $MarmotKitError_AdminCannotSelfRemoveCopyWith<$Res> {
  _$MarmotKitError_AdminCannotSelfRemoveCopyWithImpl(this._self, this._then);

  final MarmotKitError_AdminCannotSelfRemove _self;
  final $Res Function(MarmotKitError_AdminCannotSelfRemove) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_AdminCannotSelfRemove(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_LeaveAlreadyRequested extends MarmotKitError {
  const MarmotKitError_LeaveAlreadyRequested({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_LeaveAlreadyRequestedCopyWith<MarmotKitError_LeaveAlreadyRequested> get copyWith => _$MarmotKitError_LeaveAlreadyRequestedCopyWithImpl<MarmotKitError_LeaveAlreadyRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_LeaveAlreadyRequested&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.leaveAlreadyRequested(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_LeaveAlreadyRequestedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_LeaveAlreadyRequestedCopyWith(MarmotKitError_LeaveAlreadyRequested value, $Res Function(MarmotKitError_LeaveAlreadyRequested) _then) = _$MarmotKitError_LeaveAlreadyRequestedCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_LeaveAlreadyRequestedCopyWithImpl<$Res>
    implements $MarmotKitError_LeaveAlreadyRequestedCopyWith<$Res> {
  _$MarmotKitError_LeaveAlreadyRequestedCopyWithImpl(this._self, this._then);

  final MarmotKitError_LeaveAlreadyRequested _self;
  final $Res Function(MarmotKitError_LeaveAlreadyRequested) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_LeaveAlreadyRequested(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_LeaveNotBlocked extends MarmotKitError {
  const MarmotKitError_LeaveNotBlocked({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_LeaveNotBlockedCopyWith<MarmotKitError_LeaveNotBlocked> get copyWith => _$MarmotKitError_LeaveNotBlockedCopyWithImpl<MarmotKitError_LeaveNotBlocked>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_LeaveNotBlocked&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.leaveNotBlocked(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_LeaveNotBlockedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_LeaveNotBlockedCopyWith(MarmotKitError_LeaveNotBlocked value, $Res Function(MarmotKitError_LeaveNotBlocked) _then) = _$MarmotKitError_LeaveNotBlockedCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_LeaveNotBlockedCopyWithImpl<$Res>
    implements $MarmotKitError_LeaveNotBlockedCopyWith<$Res> {
  _$MarmotKitError_LeaveNotBlockedCopyWithImpl(this._self, this._then);

  final MarmotKitError_LeaveNotBlocked _self;
  final $Res Function(MarmotKitError_LeaveNotBlocked) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_LeaveNotBlocked(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_WouldRemoveLastAdmin extends MarmotKitError {
  const MarmotKitError_WouldRemoveLastAdmin({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_WouldRemoveLastAdminCopyWith<MarmotKitError_WouldRemoveLastAdmin> get copyWith => _$MarmotKitError_WouldRemoveLastAdminCopyWithImpl<MarmotKitError_WouldRemoveLastAdmin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_WouldRemoveLastAdmin&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.wouldRemoveLastAdmin(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_WouldRemoveLastAdminCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_WouldRemoveLastAdminCopyWith(MarmotKitError_WouldRemoveLastAdmin value, $Res Function(MarmotKitError_WouldRemoveLastAdmin) _then) = _$MarmotKitError_WouldRemoveLastAdminCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_WouldRemoveLastAdminCopyWithImpl<$Res>
    implements $MarmotKitError_WouldRemoveLastAdminCopyWith<$Res> {
  _$MarmotKitError_WouldRemoveLastAdminCopyWithImpl(this._self, this._then);

  final MarmotKitError_WouldRemoveLastAdmin _self;
  final $Res Function(MarmotKitError_WouldRemoveLastAdmin) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_WouldRemoveLastAdmin(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_DisbandingUnsupportedMembers extends MarmotKitError {
  const MarmotKitError_DisbandingUnsupportedMembers({required this.groupIdHex, required final  List<String> memberIdsHex}): _memberIdsHex = memberIdsHex,super._();
  

 final  String groupIdHex;
 final  List<String> _memberIdsHex;
 List<String> get memberIdsHex {
  if (_memberIdsHex is EqualUnmodifiableListView) return _memberIdsHex;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberIdsHex);
}


/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_DisbandingUnsupportedMembersCopyWith<MarmotKitError_DisbandingUnsupportedMembers> get copyWith => _$MarmotKitError_DisbandingUnsupportedMembersCopyWithImpl<MarmotKitError_DisbandingUnsupportedMembers>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_DisbandingUnsupportedMembers&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&const DeepCollectionEquality().equals(other._memberIdsHex, _memberIdsHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex,const DeepCollectionEquality().hash(_memberIdsHex));

@override
String toString() {
  return 'MarmotKitError.disbandingUnsupportedMembers(groupIdHex: $groupIdHex, memberIdsHex: $memberIdsHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_DisbandingUnsupportedMembersCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_DisbandingUnsupportedMembersCopyWith(MarmotKitError_DisbandingUnsupportedMembers value, $Res Function(MarmotKitError_DisbandingUnsupportedMembers) _then) = _$MarmotKitError_DisbandingUnsupportedMembersCopyWithImpl;
@useResult
$Res call({
 String groupIdHex, List<String> memberIdsHex
});




}
/// @nodoc
class _$MarmotKitError_DisbandingUnsupportedMembersCopyWithImpl<$Res>
    implements $MarmotKitError_DisbandingUnsupportedMembersCopyWith<$Res> {
  _$MarmotKitError_DisbandingUnsupportedMembersCopyWithImpl(this._self, this._then);

  final MarmotKitError_DisbandingUnsupportedMembers _self;
  final $Res Function(MarmotKitError_DisbandingUnsupportedMembers) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,Object? memberIdsHex = null,}) {
  return _then(MarmotKitError_DisbandingUnsupportedMembers(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,memberIdsHex: null == memberIdsHex ? _self._memberIdsHex : memberIdsHex // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class MarmotKitError_DisbandingNotEnabled extends MarmotKitError {
  const MarmotKitError_DisbandingNotEnabled({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_DisbandingNotEnabledCopyWith<MarmotKitError_DisbandingNotEnabled> get copyWith => _$MarmotKitError_DisbandingNotEnabledCopyWithImpl<MarmotKitError_DisbandingNotEnabled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_DisbandingNotEnabled&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.disbandingNotEnabled(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_DisbandingNotEnabledCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_DisbandingNotEnabledCopyWith(MarmotKitError_DisbandingNotEnabled value, $Res Function(MarmotKitError_DisbandingNotEnabled) _then) = _$MarmotKitError_DisbandingNotEnabledCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_DisbandingNotEnabledCopyWithImpl<$Res>
    implements $MarmotKitError_DisbandingNotEnabledCopyWith<$Res> {
  _$MarmotKitError_DisbandingNotEnabledCopyWithImpl(this._self, this._then);

  final MarmotKitError_DisbandingNotEnabled _self;
  final $Res Function(MarmotKitError_DisbandingNotEnabled) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_DisbandingNotEnabled(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_AccountDevicesActivationRefused extends MarmotKitError {
  const MarmotKitError_AccountDevicesActivationRefused({required this.groupIdHex, required this.reason}): super._();
  

 final  String groupIdHex;
 final  AccountDevicesActivationFfi reason;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_AccountDevicesActivationRefusedCopyWith<MarmotKitError_AccountDevicesActivationRefused> get copyWith => _$MarmotKitError_AccountDevicesActivationRefusedCopyWithImpl<MarmotKitError_AccountDevicesActivationRefused>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AccountDevicesActivationRefused&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex,reason);

@override
String toString() {
  return 'MarmotKitError.accountDevicesActivationRefused(groupIdHex: $groupIdHex, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_AccountDevicesActivationRefusedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_AccountDevicesActivationRefusedCopyWith(MarmotKitError_AccountDevicesActivationRefused value, $Res Function(MarmotKitError_AccountDevicesActivationRefused) _then) = _$MarmotKitError_AccountDevicesActivationRefusedCopyWithImpl;
@useResult
$Res call({
 String groupIdHex, AccountDevicesActivationFfi reason
});




}
/// @nodoc
class _$MarmotKitError_AccountDevicesActivationRefusedCopyWithImpl<$Res>
    implements $MarmotKitError_AccountDevicesActivationRefusedCopyWith<$Res> {
  _$MarmotKitError_AccountDevicesActivationRefusedCopyWithImpl(this._self, this._then);

  final MarmotKitError_AccountDevicesActivationRefused _self;
  final $Res Function(MarmotKitError_AccountDevicesActivationRefused) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,Object? reason = null,}) {
  return _then(MarmotKitError_AccountDevicesActivationRefused(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as AccountDevicesActivationFfi,
  ));
}


}

/// @nodoc


class MarmotKitError_GroupDisbanding extends MarmotKitError {
  const MarmotKitError_GroupDisbanding({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_GroupDisbandingCopyWith<MarmotKitError_GroupDisbanding> get copyWith => _$MarmotKitError_GroupDisbandingCopyWithImpl<MarmotKitError_GroupDisbanding>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupDisbanding&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.groupDisbanding(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_GroupDisbandingCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_GroupDisbandingCopyWith(MarmotKitError_GroupDisbanding value, $Res Function(MarmotKitError_GroupDisbanding) _then) = _$MarmotKitError_GroupDisbandingCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_GroupDisbandingCopyWithImpl<$Res>
    implements $MarmotKitError_GroupDisbandingCopyWith<$Res> {
  _$MarmotKitError_GroupDisbandingCopyWithImpl(this._self, this._then);

  final MarmotKitError_GroupDisbanding _self;
  final $Res Function(MarmotKitError_GroupDisbanding) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_GroupDisbanding(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_GroupRemoved extends MarmotKitError {
  const MarmotKitError_GroupRemoved({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_GroupRemovedCopyWith<MarmotKitError_GroupRemoved> get copyWith => _$MarmotKitError_GroupRemovedCopyWithImpl<MarmotKitError_GroupRemoved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupRemoved&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.groupRemoved(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_GroupRemovedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_GroupRemovedCopyWith(MarmotKitError_GroupRemoved value, $Res Function(MarmotKitError_GroupRemoved) _then) = _$MarmotKitError_GroupRemovedCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_GroupRemovedCopyWithImpl<$Res>
    implements $MarmotKitError_GroupRemovedCopyWith<$Res> {
  _$MarmotKitError_GroupRemovedCopyWithImpl(this._self, this._then);

  final MarmotKitError_GroupRemoved _self;
  final $Res Function(MarmotKitError_GroupRemoved) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_GroupRemoved(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_GroupCatchingUp extends MarmotKitError {
  const MarmotKitError_GroupCatchingUp({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_GroupCatchingUpCopyWith<MarmotKitError_GroupCatchingUp> get copyWith => _$MarmotKitError_GroupCatchingUpCopyWithImpl<MarmotKitError_GroupCatchingUp>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupCatchingUp&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.groupCatchingUp(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_GroupCatchingUpCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_GroupCatchingUpCopyWith(MarmotKitError_GroupCatchingUp value, $Res Function(MarmotKitError_GroupCatchingUp) _then) = _$MarmotKitError_GroupCatchingUpCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_GroupCatchingUpCopyWithImpl<$Res>
    implements $MarmotKitError_GroupCatchingUpCopyWith<$Res> {
  _$MarmotKitError_GroupCatchingUpCopyWithImpl(this._self, this._then);

  final MarmotKitError_GroupCatchingUp _self;
  final $Res Function(MarmotKitError_GroupCatchingUp) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_GroupCatchingUp(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_GroupCommitUndelivered extends MarmotKitError {
  const MarmotKitError_GroupCommitUndelivered({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_GroupCommitUndeliveredCopyWith<MarmotKitError_GroupCommitUndelivered> get copyWith => _$MarmotKitError_GroupCommitUndeliveredCopyWithImpl<MarmotKitError_GroupCommitUndelivered>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupCommitUndelivered&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.groupCommitUndelivered(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_GroupCommitUndeliveredCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_GroupCommitUndeliveredCopyWith(MarmotKitError_GroupCommitUndelivered value, $Res Function(MarmotKitError_GroupCommitUndelivered) _then) = _$MarmotKitError_GroupCommitUndeliveredCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_GroupCommitUndeliveredCopyWithImpl<$Res>
    implements $MarmotKitError_GroupCommitUndeliveredCopyWith<$Res> {
  _$MarmotKitError_GroupCommitUndeliveredCopyWithImpl(this._self, this._then);

  final MarmotKitError_GroupCommitUndelivered _self;
  final $Res Function(MarmotKitError_GroupCommitUndelivered) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_GroupCommitUndelivered(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_GroupCommitPending extends MarmotKitError {
  const MarmotKitError_GroupCommitPending({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_GroupCommitPendingCopyWith<MarmotKitError_GroupCommitPending> get copyWith => _$MarmotKitError_GroupCommitPendingCopyWithImpl<MarmotKitError_GroupCommitPending>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupCommitPending&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.groupCommitPending(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_GroupCommitPendingCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_GroupCommitPendingCopyWith(MarmotKitError_GroupCommitPending value, $Res Function(MarmotKitError_GroupCommitPending) _then) = _$MarmotKitError_GroupCommitPendingCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_GroupCommitPendingCopyWithImpl<$Res>
    implements $MarmotKitError_GroupCommitPendingCopyWith<$Res> {
  _$MarmotKitError_GroupCommitPendingCopyWithImpl(this._self, this._then);

  final MarmotKitError_GroupCommitPending _self;
  final $Res Function(MarmotKitError_GroupCommitPending) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_GroupCommitPending(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_MemberNotInGroup extends MarmotKitError {
  const MarmotKitError_MemberNotInGroup({required this.groupIdHex, required this.memberIdHex}): super._();
  

 final  String groupIdHex;
 final  String memberIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_MemberNotInGroupCopyWith<MarmotKitError_MemberNotInGroup> get copyWith => _$MarmotKitError_MemberNotInGroupCopyWithImpl<MarmotKitError_MemberNotInGroup>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_MemberNotInGroup&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&(identical(other.memberIdHex, memberIdHex) || other.memberIdHex == memberIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex,memberIdHex);

@override
String toString() {
  return 'MarmotKitError.memberNotInGroup(groupIdHex: $groupIdHex, memberIdHex: $memberIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_MemberNotInGroupCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_MemberNotInGroupCopyWith(MarmotKitError_MemberNotInGroup value, $Res Function(MarmotKitError_MemberNotInGroup) _then) = _$MarmotKitError_MemberNotInGroupCopyWithImpl;
@useResult
$Res call({
 String groupIdHex, String memberIdHex
});




}
/// @nodoc
class _$MarmotKitError_MemberNotInGroupCopyWithImpl<$Res>
    implements $MarmotKitError_MemberNotInGroupCopyWith<$Res> {
  _$MarmotKitError_MemberNotInGroupCopyWithImpl(this._self, this._then);

  final MarmotKitError_MemberNotInGroup _self;
  final $Res Function(MarmotKitError_MemberNotInGroup) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,Object? memberIdHex = null,}) {
  return _then(MarmotKitError_MemberNotInGroup(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,memberIdHex: null == memberIdHex ? _self.memberIdHex : memberIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_AlreadyAdmin extends MarmotKitError {
  const MarmotKitError_AlreadyAdmin({required this.groupIdHex, required this.memberIdHex}): super._();
  

 final  String groupIdHex;
 final  String memberIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_AlreadyAdminCopyWith<MarmotKitError_AlreadyAdmin> get copyWith => _$MarmotKitError_AlreadyAdminCopyWithImpl<MarmotKitError_AlreadyAdmin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AlreadyAdmin&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&(identical(other.memberIdHex, memberIdHex) || other.memberIdHex == memberIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex,memberIdHex);

@override
String toString() {
  return 'MarmotKitError.alreadyAdmin(groupIdHex: $groupIdHex, memberIdHex: $memberIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_AlreadyAdminCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_AlreadyAdminCopyWith(MarmotKitError_AlreadyAdmin value, $Res Function(MarmotKitError_AlreadyAdmin) _then) = _$MarmotKitError_AlreadyAdminCopyWithImpl;
@useResult
$Res call({
 String groupIdHex, String memberIdHex
});




}
/// @nodoc
class _$MarmotKitError_AlreadyAdminCopyWithImpl<$Res>
    implements $MarmotKitError_AlreadyAdminCopyWith<$Res> {
  _$MarmotKitError_AlreadyAdminCopyWithImpl(this._self, this._then);

  final MarmotKitError_AlreadyAdmin _self;
  final $Res Function(MarmotKitError_AlreadyAdmin) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,Object? memberIdHex = null,}) {
  return _then(MarmotKitError_AlreadyAdmin(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,memberIdHex: null == memberIdHex ? _self.memberIdHex : memberIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_NotAdmin extends MarmotKitError {
  const MarmotKitError_NotAdmin({required this.groupIdHex, required this.memberIdHex}): super._();
  

 final  String groupIdHex;
 final  String memberIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_NotAdminCopyWith<MarmotKitError_NotAdmin> get copyWith => _$MarmotKitError_NotAdminCopyWithImpl<MarmotKitError_NotAdmin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_NotAdmin&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex)&&(identical(other.memberIdHex, memberIdHex) || other.memberIdHex == memberIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex,memberIdHex);

@override
String toString() {
  return 'MarmotKitError.notAdmin(groupIdHex: $groupIdHex, memberIdHex: $memberIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_NotAdminCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_NotAdminCopyWith(MarmotKitError_NotAdmin value, $Res Function(MarmotKitError_NotAdmin) _then) = _$MarmotKitError_NotAdminCopyWithImpl;
@useResult
$Res call({
 String groupIdHex, String memberIdHex
});




}
/// @nodoc
class _$MarmotKitError_NotAdminCopyWithImpl<$Res>
    implements $MarmotKitError_NotAdminCopyWith<$Res> {
  _$MarmotKitError_NotAdminCopyWithImpl(this._self, this._then);

  final MarmotKitError_NotAdmin _self;
  final $Res Function(MarmotKitError_NotAdmin) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,Object? memberIdHex = null,}) {
  return _then(MarmotKitError_NotAdmin(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,memberIdHex: null == memberIdHex ? _self.memberIdHex : memberIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_StorageBusy extends MarmotKitError {
  const MarmotKitError_StorageBusy({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_StorageBusyCopyWith<MarmotKitError_StorageBusy> get copyWith => _$MarmotKitError_StorageBusyCopyWithImpl<MarmotKitError_StorageBusy>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_StorageBusy&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.storageBusy(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_StorageBusyCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_StorageBusyCopyWith(MarmotKitError_StorageBusy value, $Res Function(MarmotKitError_StorageBusy) _then) = _$MarmotKitError_StorageBusyCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_StorageBusyCopyWithImpl<$Res>
    implements $MarmotKitError_StorageBusyCopyWith<$Res> {
  _$MarmotKitError_StorageBusyCopyWithImpl(this._self, this._then);

  final MarmotKitError_StorageBusy _self;
  final $Res Function(MarmotKitError_StorageBusy) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_StorageBusy(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_StorageClosed extends MarmotKitError {
  const MarmotKitError_StorageClosed({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_StorageClosedCopyWith<MarmotKitError_StorageClosed> get copyWith => _$MarmotKitError_StorageClosedCopyWithImpl<MarmotKitError_StorageClosed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_StorageClosed&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.storageClosed(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_StorageClosedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_StorageClosedCopyWith(MarmotKitError_StorageClosed value, $Res Function(MarmotKitError_StorageClosed) _then) = _$MarmotKitError_StorageClosedCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_StorageClosedCopyWithImpl<$Res>
    implements $MarmotKitError_StorageClosedCopyWith<$Res> {
  _$MarmotKitError_StorageClosedCopyWithImpl(this._self, this._then);

  final MarmotKitError_StorageClosed _self;
  final $Res Function(MarmotKitError_StorageClosed) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_StorageClosed(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_StorageFull extends MarmotKitError {
  const MarmotKitError_StorageFull({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_StorageFullCopyWith<MarmotKitError_StorageFull> get copyWith => _$MarmotKitError_StorageFullCopyWithImpl<MarmotKitError_StorageFull>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_StorageFull&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.storageFull(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_StorageFullCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_StorageFullCopyWith(MarmotKitError_StorageFull value, $Res Function(MarmotKitError_StorageFull) _then) = _$MarmotKitError_StorageFullCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_StorageFullCopyWithImpl<$Res>
    implements $MarmotKitError_StorageFullCopyWith<$Res> {
  _$MarmotKitError_StorageFullCopyWithImpl(this._self, this._then);

  final MarmotKitError_StorageFull _self;
  final $Res Function(MarmotKitError_StorageFull) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_StorageFull(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_SecretNotFound extends MarmotKitError {
  const MarmotKitError_SecretNotFound({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_SecretNotFoundCopyWith<MarmotKitError_SecretNotFound> get copyWith => _$MarmotKitError_SecretNotFoundCopyWithImpl<MarmotKitError_SecretNotFound>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_SecretNotFound&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.secretNotFound(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_SecretNotFoundCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_SecretNotFoundCopyWith(MarmotKitError_SecretNotFound value, $Res Function(MarmotKitError_SecretNotFound) _then) = _$MarmotKitError_SecretNotFoundCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_SecretNotFoundCopyWithImpl<$Res>
    implements $MarmotKitError_SecretNotFoundCopyWith<$Res> {
  _$MarmotKitError_SecretNotFoundCopyWithImpl(this._self, this._then);

  final MarmotKitError_SecretNotFound _self;
  final $Res Function(MarmotKitError_SecretNotFound) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_SecretNotFound(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_KeystoreUnavailable extends MarmotKitError {
  const MarmotKitError_KeystoreUnavailable({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_KeystoreUnavailableCopyWith<MarmotKitError_KeystoreUnavailable> get copyWith => _$MarmotKitError_KeystoreUnavailableCopyWithImpl<MarmotKitError_KeystoreUnavailable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_KeystoreUnavailable&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.keystoreUnavailable(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_KeystoreUnavailableCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_KeystoreUnavailableCopyWith(MarmotKitError_KeystoreUnavailable value, $Res Function(MarmotKitError_KeystoreUnavailable) _then) = _$MarmotKitError_KeystoreUnavailableCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_KeystoreUnavailableCopyWithImpl<$Res>
    implements $MarmotKitError_KeystoreUnavailableCopyWith<$Res> {
  _$MarmotKitError_KeystoreUnavailableCopyWithImpl(this._self, this._then);

  final MarmotKitError_KeystoreUnavailable _self;
  final $Res Function(MarmotKitError_KeystoreUnavailable) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_KeystoreUnavailable(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_EmptyPassphrase extends MarmotKitError {
  const MarmotKitError_EmptyPassphrase(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_EmptyPassphrase);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.emptyPassphrase()';
}


}




/// @nodoc


class MarmotKitError_EncryptionFailed extends MarmotKitError {
  const MarmotKitError_EncryptionFailed({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_EncryptionFailedCopyWith<MarmotKitError_EncryptionFailed> get copyWith => _$MarmotKitError_EncryptionFailedCopyWithImpl<MarmotKitError_EncryptionFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_EncryptionFailed&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.encryptionFailed(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_EncryptionFailedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_EncryptionFailedCopyWith(MarmotKitError_EncryptionFailed value, $Res Function(MarmotKitError_EncryptionFailed) _then) = _$MarmotKitError_EncryptionFailedCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_EncryptionFailedCopyWithImpl<$Res>
    implements $MarmotKitError_EncryptionFailedCopyWith<$Res> {
  _$MarmotKitError_EncryptionFailedCopyWithImpl(this._self, this._then);

  final MarmotKitError_EncryptionFailed _self;
  final $Res Function(MarmotKitError_EncryptionFailed) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_EncryptionFailed(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_Io extends MarmotKitError {
  const MarmotKitError_Io({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_IoCopyWith<MarmotKitError_Io> get copyWith => _$MarmotKitError_IoCopyWithImpl<MarmotKitError_Io>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_Io&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.io(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_IoCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_IoCopyWith(MarmotKitError_Io value, $Res Function(MarmotKitError_Io) _then) = _$MarmotKitError_IoCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_IoCopyWithImpl<$Res>
    implements $MarmotKitError_IoCopyWith<$Res> {
  _$MarmotKitError_IoCopyWithImpl(this._self, this._then);

  final MarmotKitError_Io _self;
  final $Res Function(MarmotKitError_Io) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_Io(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_ExternalSignerUnavailable extends MarmotKitError {
  const MarmotKitError_ExternalSignerUnavailable({required this.account}): super._();
  

 final  String account;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_ExternalSignerUnavailableCopyWith<MarmotKitError_ExternalSignerUnavailable> get copyWith => _$MarmotKitError_ExternalSignerUnavailableCopyWithImpl<MarmotKitError_ExternalSignerUnavailable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ExternalSignerUnavailable&&(identical(other.account, account) || other.account == account));
}


@override
int get hashCode => Object.hash(runtimeType,account);

@override
String toString() {
  return 'MarmotKitError.externalSignerUnavailable(account: $account)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_ExternalSignerUnavailableCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_ExternalSignerUnavailableCopyWith(MarmotKitError_ExternalSignerUnavailable value, $Res Function(MarmotKitError_ExternalSignerUnavailable) _then) = _$MarmotKitError_ExternalSignerUnavailableCopyWithImpl;
@useResult
$Res call({
 String account
});




}
/// @nodoc
class _$MarmotKitError_ExternalSignerUnavailableCopyWithImpl<$Res>
    implements $MarmotKitError_ExternalSignerUnavailableCopyWith<$Res> {
  _$MarmotKitError_ExternalSignerUnavailableCopyWithImpl(this._self, this._then);

  final MarmotKitError_ExternalSignerUnavailable _self;
  final $Res Function(MarmotKitError_ExternalSignerUnavailable) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? account = null,}) {
  return _then(MarmotKitError_ExternalSignerUnavailable(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_ExternalSignerMismatch extends MarmotKitError {
  const MarmotKitError_ExternalSignerMismatch(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ExternalSignerMismatch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.externalSignerMismatch()';
}


}




/// @nodoc


class MarmotKitError_Nip46 extends MarmotKitError {
  const MarmotKitError_Nip46({required this.reason}): super._();
  

 final  Nip46ErrorFfi reason;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_Nip46CopyWith<MarmotKitError_Nip46> get copyWith => _$MarmotKitError_Nip46CopyWithImpl<MarmotKitError_Nip46>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_Nip46&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'MarmotKitError.nip46(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_Nip46CopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_Nip46CopyWith(MarmotKitError_Nip46 value, $Res Function(MarmotKitError_Nip46) _then) = _$MarmotKitError_Nip46CopyWithImpl;
@useResult
$Res call({
 Nip46ErrorFfi reason
});




}
/// @nodoc
class _$MarmotKitError_Nip46CopyWithImpl<$Res>
    implements $MarmotKitError_Nip46CopyWith<$Res> {
  _$MarmotKitError_Nip46CopyWithImpl(this._self, this._then);

  final MarmotKitError_Nip46 _self;
  final $Res Function(MarmotKitError_Nip46) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(MarmotKitError_Nip46(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as Nip46ErrorFfi,
  ));
}


}

/// @nodoc


class MarmotKitError_ExternalSignerRejected extends MarmotKitError {
  const MarmotKitError_ExternalSignerRejected(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ExternalSignerRejected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.externalSignerRejected()';
}


}




/// @nodoc


class MarmotKitError_GroupSendQueueFull extends MarmotKitError {
  const MarmotKitError_GroupSendQueueFull({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_GroupSendQueueFullCopyWith<MarmotKitError_GroupSendQueueFull> get copyWith => _$MarmotKitError_GroupSendQueueFullCopyWithImpl<MarmotKitError_GroupSendQueueFull>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupSendQueueFull&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.groupSendQueueFull(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_GroupSendQueueFullCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_GroupSendQueueFullCopyWith(MarmotKitError_GroupSendQueueFull value, $Res Function(MarmotKitError_GroupSendQueueFull) _then) = _$MarmotKitError_GroupSendQueueFullCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_GroupSendQueueFullCopyWithImpl<$Res>
    implements $MarmotKitError_GroupSendQueueFullCopyWith<$Res> {
  _$MarmotKitError_GroupSendQueueFullCopyWithImpl(this._self, this._then);

  final MarmotKitError_GroupSendQueueFull _self;
  final $Res Function(MarmotKitError_GroupSendQueueFull) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_GroupSendQueueFull(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_GroupUnrecoverableRepairRequired extends MarmotKitError {
  const MarmotKitError_GroupUnrecoverableRepairRequired({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_GroupUnrecoverableRepairRequiredCopyWith<MarmotKitError_GroupUnrecoverableRepairRequired> get copyWith => _$MarmotKitError_GroupUnrecoverableRepairRequiredCopyWithImpl<MarmotKitError_GroupUnrecoverableRepairRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupUnrecoverableRepairRequired&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.groupUnrecoverableRepairRequired(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_GroupUnrecoverableRepairRequiredCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_GroupUnrecoverableRepairRequiredCopyWith(MarmotKitError_GroupUnrecoverableRepairRequired value, $Res Function(MarmotKitError_GroupUnrecoverableRepairRequired) _then) = _$MarmotKitError_GroupUnrecoverableRepairRequiredCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_GroupUnrecoverableRepairRequiredCopyWithImpl<$Res>
    implements $MarmotKitError_GroupUnrecoverableRepairRequiredCopyWith<$Res> {
  _$MarmotKitError_GroupUnrecoverableRepairRequiredCopyWithImpl(this._self, this._then);

  final MarmotKitError_GroupUnrecoverableRepairRequired _self;
  final $Res Function(MarmotKitError_GroupUnrecoverableRepairRequired) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_GroupUnrecoverableRepairRequired(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidSticker extends MarmotKitError {
  const MarmotKitError_InvalidSticker({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidStickerCopyWith<MarmotKitError_InvalidSticker> get copyWith => _$MarmotKitError_InvalidStickerCopyWithImpl<MarmotKitError_InvalidSticker>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidSticker&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.invalidSticker(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidStickerCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidStickerCopyWith(MarmotKitError_InvalidSticker value, $Res Function(MarmotKitError_InvalidSticker) _then) = _$MarmotKitError_InvalidStickerCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_InvalidStickerCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidStickerCopyWith<$Res> {
  _$MarmotKitError_InvalidStickerCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidSticker _self;
  final $Res Function(MarmotKitError_InvalidSticker) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_InvalidSticker(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_StickerNotFound extends MarmotKitError {
  const MarmotKitError_StickerNotFound(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_StickerNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.stickerNotFound()';
}


}




/// @nodoc


class MarmotKitError_StickerNetwork extends MarmotKitError {
  const MarmotKitError_StickerNetwork({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_StickerNetworkCopyWith<MarmotKitError_StickerNetwork> get copyWith => _$MarmotKitError_StickerNetworkCopyWithImpl<MarmotKitError_StickerNetwork>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_StickerNetwork&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.stickerNetwork(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_StickerNetworkCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_StickerNetworkCopyWith(MarmotKitError_StickerNetwork value, $Res Function(MarmotKitError_StickerNetwork) _then) = _$MarmotKitError_StickerNetworkCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_StickerNetworkCopyWithImpl<$Res>
    implements $MarmotKitError_StickerNetworkCopyWith<$Res> {
  _$MarmotKitError_StickerNetworkCopyWithImpl(this._self, this._then);

  final MarmotKitError_StickerNetwork _self;
  final $Res Function(MarmotKitError_StickerNetwork) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_StickerNetwork(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_StickerImport extends MarmotKitError {
  const MarmotKitError_StickerImport({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_StickerImportCopyWith<MarmotKitError_StickerImport> get copyWith => _$MarmotKitError_StickerImportCopyWithImpl<MarmotKitError_StickerImport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_StickerImport&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.stickerImport(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_StickerImportCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_StickerImportCopyWith(MarmotKitError_StickerImport value, $Res Function(MarmotKitError_StickerImport) _then) = _$MarmotKitError_StickerImportCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_StickerImportCopyWithImpl<$Res>
    implements $MarmotKitError_StickerImportCopyWith<$Res> {
  _$MarmotKitError_StickerImportCopyWithImpl(this._self, this._then);

  final MarmotKitError_StickerImport _self;
  final $Res Function(MarmotKitError_StickerImport) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_StickerImport(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_StickerImportUnsupported extends MarmotKitError {
  const MarmotKitError_StickerImportUnsupported(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_StickerImportUnsupported);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.stickerImportUnsupported()';
}


}




/// @nodoc


class MarmotKitError_InvalidEmojiSet extends MarmotKitError {
  const MarmotKitError_InvalidEmojiSet({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidEmojiSetCopyWith<MarmotKitError_InvalidEmojiSet> get copyWith => _$MarmotKitError_InvalidEmojiSetCopyWithImpl<MarmotKitError_InvalidEmojiSet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidEmojiSet&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.invalidEmojiSet(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidEmojiSetCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidEmojiSetCopyWith(MarmotKitError_InvalidEmojiSet value, $Res Function(MarmotKitError_InvalidEmojiSet) _then) = _$MarmotKitError_InvalidEmojiSetCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_InvalidEmojiSetCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidEmojiSetCopyWith<$Res> {
  _$MarmotKitError_InvalidEmojiSetCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidEmojiSet _self;
  final $Res Function(MarmotKitError_InvalidEmojiSet) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_InvalidEmojiSet(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_EmojiSetNotFound extends MarmotKitError {
  const MarmotKitError_EmojiSetNotFound(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_EmojiSetNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.emojiSetNotFound()';
}


}




/// @nodoc


class MarmotKitError_EmojiSetNetwork extends MarmotKitError {
  const MarmotKitError_EmojiSetNetwork({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_EmojiSetNetworkCopyWith<MarmotKitError_EmojiSetNetwork> get copyWith => _$MarmotKitError_EmojiSetNetworkCopyWithImpl<MarmotKitError_EmojiSetNetwork>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_EmojiSetNetwork&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.emojiSetNetwork(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_EmojiSetNetworkCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_EmojiSetNetworkCopyWith(MarmotKitError_EmojiSetNetwork value, $Res Function(MarmotKitError_EmojiSetNetwork) _then) = _$MarmotKitError_EmojiSetNetworkCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_EmojiSetNetworkCopyWithImpl<$Res>
    implements $MarmotKitError_EmojiSetNetworkCopyWith<$Res> {
  _$MarmotKitError_EmojiSetNetworkCopyWithImpl(this._self, this._then);

  final MarmotKitError_EmojiSetNetwork _self;
  final $Res Function(MarmotKitError_EmojiSetNetwork) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_EmojiSetNetwork(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_EmojiImageTooLarge extends MarmotKitError {
  const MarmotKitError_EmojiImageTooLarge({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_EmojiImageTooLargeCopyWith<MarmotKitError_EmojiImageTooLarge> get copyWith => _$MarmotKitError_EmojiImageTooLargeCopyWithImpl<MarmotKitError_EmojiImageTooLarge>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_EmojiImageTooLarge&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.emojiImageTooLarge(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_EmojiImageTooLargeCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_EmojiImageTooLargeCopyWith(MarmotKitError_EmojiImageTooLarge value, $Res Function(MarmotKitError_EmojiImageTooLarge) _then) = _$MarmotKitError_EmojiImageTooLargeCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_EmojiImageTooLargeCopyWithImpl<$Res>
    implements $MarmotKitError_EmojiImageTooLargeCopyWith<$Res> {
  _$MarmotKitError_EmojiImageTooLargeCopyWithImpl(this._self, this._then);

  final MarmotKitError_EmojiImageTooLarge _self;
  final $Res Function(MarmotKitError_EmojiImageTooLarge) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_EmojiImageTooLarge(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_EmojiImageUnsupported extends MarmotKitError {
  const MarmotKitError_EmojiImageUnsupported({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_EmojiImageUnsupportedCopyWith<MarmotKitError_EmojiImageUnsupported> get copyWith => _$MarmotKitError_EmojiImageUnsupportedCopyWithImpl<MarmotKitError_EmojiImageUnsupported>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_EmojiImageUnsupported&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.emojiImageUnsupported(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_EmojiImageUnsupportedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_EmojiImageUnsupportedCopyWith(MarmotKitError_EmojiImageUnsupported value, $Res Function(MarmotKitError_EmojiImageUnsupported) _then) = _$MarmotKitError_EmojiImageUnsupportedCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_EmojiImageUnsupportedCopyWithImpl<$Res>
    implements $MarmotKitError_EmojiImageUnsupportedCopyWith<$Res> {
  _$MarmotKitError_EmojiImageUnsupportedCopyWithImpl(this._self, this._then);

  final MarmotKitError_EmojiImageUnsupported _self;
  final $Res Function(MarmotKitError_EmojiImageUnsupported) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_EmojiImageUnsupported(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_EmojiSetLimit extends MarmotKitError {
  const MarmotKitError_EmojiSetLimit({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_EmojiSetLimitCopyWith<MarmotKitError_EmojiSetLimit> get copyWith => _$MarmotKitError_EmojiSetLimitCopyWithImpl<MarmotKitError_EmojiSetLimit>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_EmojiSetLimit&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.emojiSetLimit(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_EmojiSetLimitCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_EmojiSetLimitCopyWith(MarmotKitError_EmojiSetLimit value, $Res Function(MarmotKitError_EmojiSetLimit) _then) = _$MarmotKitError_EmojiSetLimitCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_EmojiSetLimitCopyWithImpl<$Res>
    implements $MarmotKitError_EmojiSetLimitCopyWith<$Res> {
  _$MarmotKitError_EmojiSetLimitCopyWithImpl(this._self, this._then);

  final MarmotKitError_EmojiSetLimit _self;
  final $Res Function(MarmotKitError_EmojiSetLimit) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_EmojiSetLimit(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_EmojiSetChanged extends MarmotKitError {
  const MarmotKitError_EmojiSetChanged({required this.currentEventIdHex}): super._();
  

 final  String currentEventIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_EmojiSetChangedCopyWith<MarmotKitError_EmojiSetChanged> get copyWith => _$MarmotKitError_EmojiSetChangedCopyWithImpl<MarmotKitError_EmojiSetChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_EmojiSetChanged&&(identical(other.currentEventIdHex, currentEventIdHex) || other.currentEventIdHex == currentEventIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,currentEventIdHex);

@override
String toString() {
  return 'MarmotKitError.emojiSetChanged(currentEventIdHex: $currentEventIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_EmojiSetChangedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_EmojiSetChangedCopyWith(MarmotKitError_EmojiSetChanged value, $Res Function(MarmotKitError_EmojiSetChanged) _then) = _$MarmotKitError_EmojiSetChangedCopyWithImpl;
@useResult
$Res call({
 String currentEventIdHex
});




}
/// @nodoc
class _$MarmotKitError_EmojiSetChangedCopyWithImpl<$Res>
    implements $MarmotKitError_EmojiSetChangedCopyWith<$Res> {
  _$MarmotKitError_EmojiSetChangedCopyWithImpl(this._self, this._then);

  final MarmotKitError_EmojiSetChanged _self;
  final $Res Function(MarmotKitError_EmojiSetChanged) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currentEventIdHex = null,}) {
  return _then(MarmotKitError_EmojiSetChanged(
currentEventIdHex: null == currentEventIdHex ? _self.currentEventIdHex : currentEventIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_EmojiSetInstallCancelled extends MarmotKitError {
  const MarmotKitError_EmojiSetInstallCancelled(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_EmojiSetInstallCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.emojiSetInstallCancelled()';
}


}




/// @nodoc


class MarmotKitError_AccountUnlinked extends MarmotKitError {
  const MarmotKitError_AccountUnlinked({required this.accountRef}): super._();
  

 final  String accountRef;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_AccountUnlinkedCopyWith<MarmotKitError_AccountUnlinked> get copyWith => _$MarmotKitError_AccountUnlinkedCopyWithImpl<MarmotKitError_AccountUnlinked>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AccountUnlinked&&(identical(other.accountRef, accountRef) || other.accountRef == accountRef));
}


@override
int get hashCode => Object.hash(runtimeType,accountRef);

@override
String toString() {
  return 'MarmotKitError.accountUnlinked(accountRef: $accountRef)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_AccountUnlinkedCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_AccountUnlinkedCopyWith(MarmotKitError_AccountUnlinked value, $Res Function(MarmotKitError_AccountUnlinked) _then) = _$MarmotKitError_AccountUnlinkedCopyWithImpl;
@useResult
$Res call({
 String accountRef
});




}
/// @nodoc
class _$MarmotKitError_AccountUnlinkedCopyWithImpl<$Res>
    implements $MarmotKitError_AccountUnlinkedCopyWith<$Res> {
  _$MarmotKitError_AccountUnlinkedCopyWithImpl(this._self, this._then);

  final MarmotKitError_AccountUnlinked _self;
  final $Res Function(MarmotKitError_AccountUnlinked) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountRef = null,}) {
  return _then(MarmotKitError_AccountUnlinked(
accountRef: null == accountRef ? _self.accountRef : accountRef // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_GroupRecoveryUnsettled extends MarmotKitError {
  const MarmotKitError_GroupRecoveryUnsettled({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_GroupRecoveryUnsettledCopyWith<MarmotKitError_GroupRecoveryUnsettled> get copyWith => _$MarmotKitError_GroupRecoveryUnsettledCopyWithImpl<MarmotKitError_GroupRecoveryUnsettled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupRecoveryUnsettled&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.groupRecoveryUnsettled(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_GroupRecoveryUnsettledCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_GroupRecoveryUnsettledCopyWith(MarmotKitError_GroupRecoveryUnsettled value, $Res Function(MarmotKitError_GroupRecoveryUnsettled) _then) = _$MarmotKitError_GroupRecoveryUnsettledCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_GroupRecoveryUnsettledCopyWithImpl<$Res>
    implements $MarmotKitError_GroupRecoveryUnsettledCopyWith<$Res> {
  _$MarmotKitError_GroupRecoveryUnsettledCopyWithImpl(this._self, this._then);

  final MarmotKitError_GroupRecoveryUnsettled _self;
  final $Res Function(MarmotKitError_GroupRecoveryUnsettled) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_GroupRecoveryUnsettled(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_GroupRecoverySourceMismatch extends MarmotKitError {
  const MarmotKitError_GroupRecoverySourceMismatch({required this.groupIdHex}): super._();
  

 final  String groupIdHex;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_GroupRecoverySourceMismatchCopyWith<MarmotKitError_GroupRecoverySourceMismatch> get copyWith => _$MarmotKitError_GroupRecoverySourceMismatchCopyWithImpl<MarmotKitError_GroupRecoverySourceMismatch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_GroupRecoverySourceMismatch&&(identical(other.groupIdHex, groupIdHex) || other.groupIdHex == groupIdHex));
}


@override
int get hashCode => Object.hash(runtimeType,groupIdHex);

@override
String toString() {
  return 'MarmotKitError.groupRecoverySourceMismatch(groupIdHex: $groupIdHex)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_GroupRecoverySourceMismatchCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_GroupRecoverySourceMismatchCopyWith(MarmotKitError_GroupRecoverySourceMismatch value, $Res Function(MarmotKitError_GroupRecoverySourceMismatch) _then) = _$MarmotKitError_GroupRecoverySourceMismatchCopyWithImpl;
@useResult
$Res call({
 String groupIdHex
});




}
/// @nodoc
class _$MarmotKitError_GroupRecoverySourceMismatchCopyWithImpl<$Res>
    implements $MarmotKitError_GroupRecoverySourceMismatchCopyWith<$Res> {
  _$MarmotKitError_GroupRecoverySourceMismatchCopyWithImpl(this._self, this._then);

  final MarmotKitError_GroupRecoverySourceMismatch _self;
  final $Res Function(MarmotKitError_GroupRecoverySourceMismatch) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupIdHex = null,}) {
  return _then(MarmotKitError_GroupRecoverySourceMismatch(
groupIdHex: null == groupIdHex ? _self.groupIdHex : groupIdHex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_Runtime extends MarmotKitError {
  const MarmotKitError_Runtime({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_RuntimeCopyWith<MarmotKitError_Runtime> get copyWith => _$MarmotKitError_RuntimeCopyWithImpl<MarmotKitError_Runtime>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_Runtime&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.runtime(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_RuntimeCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_RuntimeCopyWith(MarmotKitError_Runtime value, $Res Function(MarmotKitError_Runtime) _then) = _$MarmotKitError_RuntimeCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_RuntimeCopyWithImpl<$Res>
    implements $MarmotKitError_RuntimeCopyWith<$Res> {
  _$MarmotKitError_RuntimeCopyWithImpl(this._self, this._then);

  final MarmotKitError_Runtime _self;
  final $Res Function(MarmotKitError_Runtime) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_Runtime(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_AccountWorkerBusy extends MarmotKitError {
  const MarmotKitError_AccountWorkerBusy(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AccountWorkerBusy);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.accountWorkerBusy()';
}


}




/// @nodoc


class MarmotKitError_AccountWorkerResponseTimedOut extends MarmotKitError {
  const MarmotKitError_AccountWorkerResponseTimedOut(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_AccountWorkerResponseTimedOut);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.accountWorkerResponseTimedOut()';
}


}




/// @nodoc


class MarmotKitError_ChatWindowInvalidLimit extends MarmotKitError {
  const MarmotKitError_ChatWindowInvalidLimit(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ChatWindowInvalidLimit);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.chatWindowInvalidLimit()';
}


}




/// @nodoc


class MarmotKitError_ChatWindowStale extends MarmotKitError {
  const MarmotKitError_ChatWindowStale(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ChatWindowStale);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.chatWindowStale()';
}


}




/// @nodoc


class MarmotKitError_ChatWindowAnchorOutside extends MarmotKitError {
  const MarmotKitError_ChatWindowAnchorOutside(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ChatWindowAnchorOutside);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.chatWindowAnchorOutside()';
}


}




/// @nodoc


class MarmotKitError_ChatWindowClosed extends MarmotKitError {
  const MarmotKitError_ChatWindowClosed(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ChatWindowClosed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.chatWindowClosed()';
}


}




/// @nodoc


class MarmotKitError_ChatWindowQuery extends MarmotKitError {
  const MarmotKitError_ChatWindowQuery({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_ChatWindowQueryCopyWith<MarmotKitError_ChatWindowQuery> get copyWith => _$MarmotKitError_ChatWindowQueryCopyWithImpl<MarmotKitError_ChatWindowQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ChatWindowQuery&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.chatWindowQuery(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_ChatWindowQueryCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_ChatWindowQueryCopyWith(MarmotKitError_ChatWindowQuery value, $Res Function(MarmotKitError_ChatWindowQuery) _then) = _$MarmotKitError_ChatWindowQueryCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_ChatWindowQueryCopyWithImpl<$Res>
    implements $MarmotKitError_ChatWindowQueryCopyWith<$Res> {
  _$MarmotKitError_ChatWindowQueryCopyWithImpl(this._self, this._then);

  final MarmotKitError_ChatWindowQuery _self;
  final $Res Function(MarmotKitError_ChatWindowQuery) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_ChatWindowQuery(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_InvalidChatListQuery extends MarmotKitError {
  const MarmotKitError_InvalidChatListQuery({required this.reason}): super._();
  

 final  ChatListQueryErrorFfi reason;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidChatListQueryCopyWith<MarmotKitError_InvalidChatListQuery> get copyWith => _$MarmotKitError_InvalidChatListQueryCopyWithImpl<MarmotKitError_InvalidChatListQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidChatListQuery&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'MarmotKitError.invalidChatListQuery(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidChatListQueryCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidChatListQueryCopyWith(MarmotKitError_InvalidChatListQuery value, $Res Function(MarmotKitError_InvalidChatListQuery) _then) = _$MarmotKitError_InvalidChatListQueryCopyWithImpl;
@useResult
$Res call({
 ChatListQueryErrorFfi reason
});




}
/// @nodoc
class _$MarmotKitError_InvalidChatListQueryCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidChatListQueryCopyWith<$Res> {
  _$MarmotKitError_InvalidChatListQueryCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidChatListQuery _self;
  final $Res Function(MarmotKitError_InvalidChatListQuery) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(MarmotKitError_InvalidChatListQuery(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as ChatListQueryErrorFfi,
  ));
}


}

/// @nodoc


class MarmotKitError_ConversationWindowInvalidLimit extends MarmotKitError {
  const MarmotKitError_ConversationWindowInvalidLimit(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowInvalidLimit);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.conversationWindowInvalidLimit()';
}


}




/// @nodoc


class MarmotKitError_MessageDraftRevisionConflict extends MarmotKitError {
  const MarmotKitError_MessageDraftRevisionConflict(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_MessageDraftRevisionConflict);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.messageDraftRevisionConflict()';
}


}




/// @nodoc


class MarmotKitError_ConversationWindowStale extends MarmotKitError {
  const MarmotKitError_ConversationWindowStale(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowStale);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.conversationWindowStale()';
}


}




/// @nodoc


class MarmotKitError_ConversationWindowWrongGeneration extends MarmotKitError {
  const MarmotKitError_ConversationWindowWrongGeneration(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowWrongGeneration);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.conversationWindowWrongGeneration()';
}


}




/// @nodoc


class MarmotKitError_ConversationWindowAnchorOutside extends MarmotKitError {
  const MarmotKitError_ConversationWindowAnchorOutside(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowAnchorOutside);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.conversationWindowAnchorOutside()';
}


}




/// @nodoc


class MarmotKitError_ConversationWindowClosed extends MarmotKitError {
  const MarmotKitError_ConversationWindowClosed(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowClosed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.conversationWindowClosed()';
}


}




/// @nodoc


class MarmotKitError_ConversationWindowNotReady extends MarmotKitError {
  const MarmotKitError_ConversationWindowNotReady(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowNotReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.conversationWindowNotReady()';
}


}




/// @nodoc


class MarmotKitError_ConversationWindowTimedOut extends MarmotKitError {
  const MarmotKitError_ConversationWindowTimedOut(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowTimedOut);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.conversationWindowTimedOut()';
}


}




/// @nodoc


class MarmotKitError_ConversationWindowInvalidTarget extends MarmotKitError {
  const MarmotKitError_ConversationWindowInvalidTarget(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowInvalidTarget);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.conversationWindowInvalidTarget()';
}


}




/// @nodoc


class MarmotKitError_ConversationWindowQuery extends MarmotKitError {
  const MarmotKitError_ConversationWindowQuery({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_ConversationWindowQueryCopyWith<MarmotKitError_ConversationWindowQuery> get copyWith => _$MarmotKitError_ConversationWindowQueryCopyWithImpl<MarmotKitError_ConversationWindowQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowQuery&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.conversationWindowQuery(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_ConversationWindowQueryCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_ConversationWindowQueryCopyWith(MarmotKitError_ConversationWindowQuery value, $Res Function(MarmotKitError_ConversationWindowQuery) _then) = _$MarmotKitError_ConversationWindowQueryCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_ConversationWindowQueryCopyWithImpl<$Res>
    implements $MarmotKitError_ConversationWindowQueryCopyWith<$Res> {
  _$MarmotKitError_ConversationWindowQueryCopyWithImpl(this._self, this._then);

  final MarmotKitError_ConversationWindowQuery _self;
  final $Res Function(MarmotKitError_ConversationWindowQuery) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_ConversationWindowQuery(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_ConversationWindowPresentation extends MarmotKitError {
  const MarmotKitError_ConversationWindowPresentation({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_ConversationWindowPresentationCopyWith<MarmotKitError_ConversationWindowPresentation> get copyWith => _$MarmotKitError_ConversationWindowPresentationCopyWithImpl<MarmotKitError_ConversationWindowPresentation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowPresentation&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.conversationWindowPresentation(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_ConversationWindowPresentationCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_ConversationWindowPresentationCopyWith(MarmotKitError_ConversationWindowPresentation value, $Res Function(MarmotKitError_ConversationWindowPresentation) _then) = _$MarmotKitError_ConversationWindowPresentationCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_ConversationWindowPresentationCopyWithImpl<$Res>
    implements $MarmotKitError_ConversationWindowPresentationCopyWith<$Res> {
  _$MarmotKitError_ConversationWindowPresentationCopyWithImpl(this._self, this._then);

  final MarmotKitError_ConversationWindowPresentation _self;
  final $Res Function(MarmotKitError_ConversationWindowPresentation) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_ConversationWindowPresentation(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_ConversationWindowMessageNotRetained extends MarmotKitError {
  const MarmotKitError_ConversationWindowMessageNotRetained(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ConversationWindowMessageNotRetained);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.conversationWindowMessageNotRetained()';
}


}




/// @nodoc


class MarmotKitError_InvalidAppComponent extends MarmotKitError {
  const MarmotKitError_InvalidAppComponent({required this.details}): super._();
  

 final  String details;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarmotKitError_InvalidAppComponentCopyWith<MarmotKitError_InvalidAppComponent> get copyWith => _$MarmotKitError_InvalidAppComponentCopyWithImpl<MarmotKitError_InvalidAppComponent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_InvalidAppComponent&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'MarmotKitError.invalidAppComponent(details: $details)';
}


}

/// @nodoc
abstract mixin class $MarmotKitError_InvalidAppComponentCopyWith<$Res> implements $MarmotKitErrorCopyWith<$Res> {
  factory $MarmotKitError_InvalidAppComponentCopyWith(MarmotKitError_InvalidAppComponent value, $Res Function(MarmotKitError_InvalidAppComponent) _then) = _$MarmotKitError_InvalidAppComponentCopyWithImpl;
@useResult
$Res call({
 String details
});




}
/// @nodoc
class _$MarmotKitError_InvalidAppComponentCopyWithImpl<$Res>
    implements $MarmotKitError_InvalidAppComponentCopyWith<$Res> {
  _$MarmotKitError_InvalidAppComponentCopyWithImpl(this._self, this._then);

  final MarmotKitError_InvalidAppComponent _self;
  final $Res Function(MarmotKitError_InvalidAppComponent) _then;

/// Create a copy of MarmotKitError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(MarmotKitError_InvalidAppComponent(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarmotKitError_ReactionNotFound extends MarmotKitError {
  const MarmotKitError_ReactionNotFound(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_ReactionNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.reactionNotFound()';
}


}




/// @nodoc


class MarmotKitError_IncompatibleKeyPackage extends MarmotKitError {
  const MarmotKitError_IncompatibleKeyPackage(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_IncompatibleKeyPackage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.incompatibleKeyPackage()';
}


}




/// @nodoc


class MarmotKitError_RelayCheckRunning extends MarmotKitError {
  const MarmotKitError_RelayCheckRunning(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarmotKitError_RelayCheckRunning);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MarmotKitError.relayCheckRunning()';
}


}




/// @nodoc
mixin _$MediaAttachmentOutcomeFfi {

 int get attachmentIndex;
/// Create a copy of MediaAttachmentOutcomeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaAttachmentOutcomeFfiCopyWith<MediaAttachmentOutcomeFfi> get copyWith => _$MediaAttachmentOutcomeFfiCopyWithImpl<MediaAttachmentOutcomeFfi>(this as MediaAttachmentOutcomeFfi, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaAttachmentOutcomeFfi&&(identical(other.attachmentIndex, attachmentIndex) || other.attachmentIndex == attachmentIndex));
}


@override
int get hashCode => Object.hash(runtimeType,attachmentIndex);

@override
String toString() {
  return 'MediaAttachmentOutcomeFfi(attachmentIndex: $attachmentIndex)';
}


}

/// @nodoc
abstract mixin class $MediaAttachmentOutcomeFfiCopyWith<$Res>  {
  factory $MediaAttachmentOutcomeFfiCopyWith(MediaAttachmentOutcomeFfi value, $Res Function(MediaAttachmentOutcomeFfi) _then) = _$MediaAttachmentOutcomeFfiCopyWithImpl;
@useResult
$Res call({
 int attachmentIndex
});




}
/// @nodoc
class _$MediaAttachmentOutcomeFfiCopyWithImpl<$Res>
    implements $MediaAttachmentOutcomeFfiCopyWith<$Res> {
  _$MediaAttachmentOutcomeFfiCopyWithImpl(this._self, this._then);

  final MediaAttachmentOutcomeFfi _self;
  final $Res Function(MediaAttachmentOutcomeFfi) _then;

/// Create a copy of MediaAttachmentOutcomeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attachmentIndex = null,}) {
  return _then(_self.copyWith(
attachmentIndex: null == attachmentIndex ? _self.attachmentIndex : attachmentIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaAttachmentOutcomeFfi].
extension MediaAttachmentOutcomeFfiPatterns on MediaAttachmentOutcomeFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MediaAttachmentOutcomeFfi_Accepted value)?  accepted,TResult Function( MediaAttachmentOutcomeFfi_Rejected value)?  rejected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MediaAttachmentOutcomeFfi_Accepted() when accepted != null:
return accepted(_that);case MediaAttachmentOutcomeFfi_Rejected() when rejected != null:
return rejected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MediaAttachmentOutcomeFfi_Accepted value)  accepted,required TResult Function( MediaAttachmentOutcomeFfi_Rejected value)  rejected,}){
final _that = this;
switch (_that) {
case MediaAttachmentOutcomeFfi_Accepted():
return accepted(_that);case MediaAttachmentOutcomeFfi_Rejected():
return rejected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MediaAttachmentOutcomeFfi_Accepted value)?  accepted,TResult? Function( MediaAttachmentOutcomeFfi_Rejected value)?  rejected,}){
final _that = this;
switch (_that) {
case MediaAttachmentOutcomeFfi_Accepted() when accepted != null:
return accepted(_that);case MediaAttachmentOutcomeFfi_Rejected() when rejected != null:
return rejected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int attachmentIndex,  MediaAttachmentReferenceFfi reference)?  accepted,TResult Function( int attachmentIndex,  MediaAttachmentRejectionFfi rejection)?  rejected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MediaAttachmentOutcomeFfi_Accepted() when accepted != null:
return accepted(_that.attachmentIndex,_that.reference);case MediaAttachmentOutcomeFfi_Rejected() when rejected != null:
return rejected(_that.attachmentIndex,_that.rejection);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int attachmentIndex,  MediaAttachmentReferenceFfi reference)  accepted,required TResult Function( int attachmentIndex,  MediaAttachmentRejectionFfi rejection)  rejected,}) {final _that = this;
switch (_that) {
case MediaAttachmentOutcomeFfi_Accepted():
return accepted(_that.attachmentIndex,_that.reference);case MediaAttachmentOutcomeFfi_Rejected():
return rejected(_that.attachmentIndex,_that.rejection);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int attachmentIndex,  MediaAttachmentReferenceFfi reference)?  accepted,TResult? Function( int attachmentIndex,  MediaAttachmentRejectionFfi rejection)?  rejected,}) {final _that = this;
switch (_that) {
case MediaAttachmentOutcomeFfi_Accepted() when accepted != null:
return accepted(_that.attachmentIndex,_that.reference);case MediaAttachmentOutcomeFfi_Rejected() when rejected != null:
return rejected(_that.attachmentIndex,_that.rejection);case _:
  return null;

}
}

}

/// @nodoc


class MediaAttachmentOutcomeFfi_Accepted extends MediaAttachmentOutcomeFfi {
  const MediaAttachmentOutcomeFfi_Accepted({required this.attachmentIndex, required this.reference}): super._();
  

@override final  int attachmentIndex;
 final  MediaAttachmentReferenceFfi reference;

/// Create a copy of MediaAttachmentOutcomeFfi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaAttachmentOutcomeFfi_AcceptedCopyWith<MediaAttachmentOutcomeFfi_Accepted> get copyWith => _$MediaAttachmentOutcomeFfi_AcceptedCopyWithImpl<MediaAttachmentOutcomeFfi_Accepted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaAttachmentOutcomeFfi_Accepted&&(identical(other.attachmentIndex, attachmentIndex) || other.attachmentIndex == attachmentIndex)&&(identical(other.reference, reference) || other.reference == reference));
}


@override
int get hashCode => Object.hash(runtimeType,attachmentIndex,reference);

@override
String toString() {
  return 'MediaAttachmentOutcomeFfi.accepted(attachmentIndex: $attachmentIndex, reference: $reference)';
}


}

/// @nodoc
abstract mixin class $MediaAttachmentOutcomeFfi_AcceptedCopyWith<$Res> implements $MediaAttachmentOutcomeFfiCopyWith<$Res> {
  factory $MediaAttachmentOutcomeFfi_AcceptedCopyWith(MediaAttachmentOutcomeFfi_Accepted value, $Res Function(MediaAttachmentOutcomeFfi_Accepted) _then) = _$MediaAttachmentOutcomeFfi_AcceptedCopyWithImpl;
@override @useResult
$Res call({
 int attachmentIndex, MediaAttachmentReferenceFfi reference
});




}
/// @nodoc
class _$MediaAttachmentOutcomeFfi_AcceptedCopyWithImpl<$Res>
    implements $MediaAttachmentOutcomeFfi_AcceptedCopyWith<$Res> {
  _$MediaAttachmentOutcomeFfi_AcceptedCopyWithImpl(this._self, this._then);

  final MediaAttachmentOutcomeFfi_Accepted _self;
  final $Res Function(MediaAttachmentOutcomeFfi_Accepted) _then;

/// Create a copy of MediaAttachmentOutcomeFfi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attachmentIndex = null,Object? reference = null,}) {
  return _then(MediaAttachmentOutcomeFfi_Accepted(
attachmentIndex: null == attachmentIndex ? _self.attachmentIndex : attachmentIndex // ignore: cast_nullable_to_non_nullable
as int,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as MediaAttachmentReferenceFfi,
  ));
}


}

/// @nodoc


class MediaAttachmentOutcomeFfi_Rejected extends MediaAttachmentOutcomeFfi {
  const MediaAttachmentOutcomeFfi_Rejected({required this.attachmentIndex, required this.rejection}): super._();
  

@override final  int attachmentIndex;
 final  MediaAttachmentRejectionFfi rejection;

/// Create a copy of MediaAttachmentOutcomeFfi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaAttachmentOutcomeFfi_RejectedCopyWith<MediaAttachmentOutcomeFfi_Rejected> get copyWith => _$MediaAttachmentOutcomeFfi_RejectedCopyWithImpl<MediaAttachmentOutcomeFfi_Rejected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaAttachmentOutcomeFfi_Rejected&&(identical(other.attachmentIndex, attachmentIndex) || other.attachmentIndex == attachmentIndex)&&(identical(other.rejection, rejection) || other.rejection == rejection));
}


@override
int get hashCode => Object.hash(runtimeType,attachmentIndex,rejection);

@override
String toString() {
  return 'MediaAttachmentOutcomeFfi.rejected(attachmentIndex: $attachmentIndex, rejection: $rejection)';
}


}

/// @nodoc
abstract mixin class $MediaAttachmentOutcomeFfi_RejectedCopyWith<$Res> implements $MediaAttachmentOutcomeFfiCopyWith<$Res> {
  factory $MediaAttachmentOutcomeFfi_RejectedCopyWith(MediaAttachmentOutcomeFfi_Rejected value, $Res Function(MediaAttachmentOutcomeFfi_Rejected) _then) = _$MediaAttachmentOutcomeFfi_RejectedCopyWithImpl;
@override @useResult
$Res call({
 int attachmentIndex, MediaAttachmentRejectionFfi rejection
});




}
/// @nodoc
class _$MediaAttachmentOutcomeFfi_RejectedCopyWithImpl<$Res>
    implements $MediaAttachmentOutcomeFfi_RejectedCopyWith<$Res> {
  _$MediaAttachmentOutcomeFfi_RejectedCopyWithImpl(this._self, this._then);

  final MediaAttachmentOutcomeFfi_Rejected _self;
  final $Res Function(MediaAttachmentOutcomeFfi_Rejected) _then;

/// Create a copy of MediaAttachmentOutcomeFfi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attachmentIndex = null,Object? rejection = null,}) {
  return _then(MediaAttachmentOutcomeFfi_Rejected(
attachmentIndex: null == attachmentIndex ? _self.attachmentIndex : attachmentIndex // ignore: cast_nullable_to_non_nullable
as int,rejection: null == rejection ? _self.rejection : rejection // ignore: cast_nullable_to_non_nullable
as MediaAttachmentRejectionFfi,
  ));
}


}

/// @nodoc
mixin _$MessageDraftAttachmentInputFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageDraftAttachmentInputFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MessageDraftAttachmentInputFfi()';
}


}

/// @nodoc
class $MessageDraftAttachmentInputFfiCopyWith<$Res>  {
$MessageDraftAttachmentInputFfiCopyWith(MessageDraftAttachmentInputFfi _, $Res Function(MessageDraftAttachmentInputFfi) __);
}


/// Adds pattern-matching-related methods to [MessageDraftAttachmentInputFfi].
extension MessageDraftAttachmentInputFfiPatterns on MessageDraftAttachmentInputFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MessageDraftAttachmentInputFfi_Inline value)?  inline,TResult Function( MessageDraftAttachmentInputFfi_Retained value)?  retained,TResult Function( MessageDraftAttachmentInputFfi_Removed value)?  removed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MessageDraftAttachmentInputFfi_Inline() when inline != null:
return inline(_that);case MessageDraftAttachmentInputFfi_Retained() when retained != null:
return retained(_that);case MessageDraftAttachmentInputFfi_Removed() when removed != null:
return removed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MessageDraftAttachmentInputFfi_Inline value)  inline,required TResult Function( MessageDraftAttachmentInputFfi_Retained value)  retained,required TResult Function( MessageDraftAttachmentInputFfi_Removed value)  removed,}){
final _that = this;
switch (_that) {
case MessageDraftAttachmentInputFfi_Inline():
return inline(_that);case MessageDraftAttachmentInputFfi_Retained():
return retained(_that);case MessageDraftAttachmentInputFfi_Removed():
return removed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MessageDraftAttachmentInputFfi_Inline value)?  inline,TResult? Function( MessageDraftAttachmentInputFfi_Retained value)?  retained,TResult? Function( MessageDraftAttachmentInputFfi_Removed value)?  removed,}){
final _that = this;
switch (_that) {
case MessageDraftAttachmentInputFfi_Inline() when inline != null:
return inline(_that);case MessageDraftAttachmentInputFfi_Retained() when retained != null:
return retained(_that);case MessageDraftAttachmentInputFfi_Removed() when removed != null:
return removed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( MessageDraftAttachmentFfi attachment)?  inline,TResult Function( String id)?  retained,TResult Function( String id)?  removed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MessageDraftAttachmentInputFfi_Inline() when inline != null:
return inline(_that.attachment);case MessageDraftAttachmentInputFfi_Retained() when retained != null:
return retained(_that.id);case MessageDraftAttachmentInputFfi_Removed() when removed != null:
return removed(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( MessageDraftAttachmentFfi attachment)  inline,required TResult Function( String id)  retained,required TResult Function( String id)  removed,}) {final _that = this;
switch (_that) {
case MessageDraftAttachmentInputFfi_Inline():
return inline(_that.attachment);case MessageDraftAttachmentInputFfi_Retained():
return retained(_that.id);case MessageDraftAttachmentInputFfi_Removed():
return removed(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( MessageDraftAttachmentFfi attachment)?  inline,TResult? Function( String id)?  retained,TResult? Function( String id)?  removed,}) {final _that = this;
switch (_that) {
case MessageDraftAttachmentInputFfi_Inline() when inline != null:
return inline(_that.attachment);case MessageDraftAttachmentInputFfi_Retained() when retained != null:
return retained(_that.id);case MessageDraftAttachmentInputFfi_Removed() when removed != null:
return removed(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class MessageDraftAttachmentInputFfi_Inline extends MessageDraftAttachmentInputFfi {
  const MessageDraftAttachmentInputFfi_Inline({required this.attachment}): super._();
  

 final  MessageDraftAttachmentFfi attachment;

/// Create a copy of MessageDraftAttachmentInputFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageDraftAttachmentInputFfi_InlineCopyWith<MessageDraftAttachmentInputFfi_Inline> get copyWith => _$MessageDraftAttachmentInputFfi_InlineCopyWithImpl<MessageDraftAttachmentInputFfi_Inline>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageDraftAttachmentInputFfi_Inline&&(identical(other.attachment, attachment) || other.attachment == attachment));
}


@override
int get hashCode => Object.hash(runtimeType,attachment);

@override
String toString() {
  return 'MessageDraftAttachmentInputFfi.inline(attachment: $attachment)';
}


}

/// @nodoc
abstract mixin class $MessageDraftAttachmentInputFfi_InlineCopyWith<$Res> implements $MessageDraftAttachmentInputFfiCopyWith<$Res> {
  factory $MessageDraftAttachmentInputFfi_InlineCopyWith(MessageDraftAttachmentInputFfi_Inline value, $Res Function(MessageDraftAttachmentInputFfi_Inline) _then) = _$MessageDraftAttachmentInputFfi_InlineCopyWithImpl;
@useResult
$Res call({
 MessageDraftAttachmentFfi attachment
});




}
/// @nodoc
class _$MessageDraftAttachmentInputFfi_InlineCopyWithImpl<$Res>
    implements $MessageDraftAttachmentInputFfi_InlineCopyWith<$Res> {
  _$MessageDraftAttachmentInputFfi_InlineCopyWithImpl(this._self, this._then);

  final MessageDraftAttachmentInputFfi_Inline _self;
  final $Res Function(MessageDraftAttachmentInputFfi_Inline) _then;

/// Create a copy of MessageDraftAttachmentInputFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? attachment = null,}) {
  return _then(MessageDraftAttachmentInputFfi_Inline(
attachment: null == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as MessageDraftAttachmentFfi,
  ));
}


}

/// @nodoc


class MessageDraftAttachmentInputFfi_Retained extends MessageDraftAttachmentInputFfi {
  const MessageDraftAttachmentInputFfi_Retained({required this.id}): super._();
  

 final  String id;

/// Create a copy of MessageDraftAttachmentInputFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageDraftAttachmentInputFfi_RetainedCopyWith<MessageDraftAttachmentInputFfi_Retained> get copyWith => _$MessageDraftAttachmentInputFfi_RetainedCopyWithImpl<MessageDraftAttachmentInputFfi_Retained>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageDraftAttachmentInputFfi_Retained&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'MessageDraftAttachmentInputFfi.retained(id: $id)';
}


}

/// @nodoc
abstract mixin class $MessageDraftAttachmentInputFfi_RetainedCopyWith<$Res> implements $MessageDraftAttachmentInputFfiCopyWith<$Res> {
  factory $MessageDraftAttachmentInputFfi_RetainedCopyWith(MessageDraftAttachmentInputFfi_Retained value, $Res Function(MessageDraftAttachmentInputFfi_Retained) _then) = _$MessageDraftAttachmentInputFfi_RetainedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$MessageDraftAttachmentInputFfi_RetainedCopyWithImpl<$Res>
    implements $MessageDraftAttachmentInputFfi_RetainedCopyWith<$Res> {
  _$MessageDraftAttachmentInputFfi_RetainedCopyWithImpl(this._self, this._then);

  final MessageDraftAttachmentInputFfi_Retained _self;
  final $Res Function(MessageDraftAttachmentInputFfi_Retained) _then;

/// Create a copy of MessageDraftAttachmentInputFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(MessageDraftAttachmentInputFfi_Retained(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MessageDraftAttachmentInputFfi_Removed extends MessageDraftAttachmentInputFfi {
  const MessageDraftAttachmentInputFfi_Removed({required this.id}): super._();
  

 final  String id;

/// Create a copy of MessageDraftAttachmentInputFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageDraftAttachmentInputFfi_RemovedCopyWith<MessageDraftAttachmentInputFfi_Removed> get copyWith => _$MessageDraftAttachmentInputFfi_RemovedCopyWithImpl<MessageDraftAttachmentInputFfi_Removed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageDraftAttachmentInputFfi_Removed&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'MessageDraftAttachmentInputFfi.removed(id: $id)';
}


}

/// @nodoc
abstract mixin class $MessageDraftAttachmentInputFfi_RemovedCopyWith<$Res> implements $MessageDraftAttachmentInputFfiCopyWith<$Res> {
  factory $MessageDraftAttachmentInputFfi_RemovedCopyWith(MessageDraftAttachmentInputFfi_Removed value, $Res Function(MessageDraftAttachmentInputFfi_Removed) _then) = _$MessageDraftAttachmentInputFfi_RemovedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$MessageDraftAttachmentInputFfi_RemovedCopyWithImpl<$Res>
    implements $MessageDraftAttachmentInputFfi_RemovedCopyWith<$Res> {
  _$MessageDraftAttachmentInputFfi_RemovedCopyWithImpl(this._self, this._then);

  final MessageDraftAttachmentInputFfi_Removed _self;
  final $Res Function(MessageDraftAttachmentInputFfi_Removed) _then;

/// Create a copy of MessageDraftAttachmentInputFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(MessageDraftAttachmentInputFfi_Removed(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MessageUpdateFfi {

 RuntimeMessageReceivedFfi get received;
/// Create a copy of MessageUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageUpdateFfiCopyWith<MessageUpdateFfi> get copyWith => _$MessageUpdateFfiCopyWithImpl<MessageUpdateFfi>(this as MessageUpdateFfi, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageUpdateFfi&&(identical(other.received, received) || other.received == received));
}


@override
int get hashCode => Object.hash(runtimeType,received);

@override
String toString() {
  return 'MessageUpdateFfi(received: $received)';
}


}

/// @nodoc
abstract mixin class $MessageUpdateFfiCopyWith<$Res>  {
  factory $MessageUpdateFfiCopyWith(MessageUpdateFfi value, $Res Function(MessageUpdateFfi) _then) = _$MessageUpdateFfiCopyWithImpl;
@useResult
$Res call({
 RuntimeMessageReceivedFfi received
});




}
/// @nodoc
class _$MessageUpdateFfiCopyWithImpl<$Res>
    implements $MessageUpdateFfiCopyWith<$Res> {
  _$MessageUpdateFfiCopyWithImpl(this._self, this._then);

  final MessageUpdateFfi _self;
  final $Res Function(MessageUpdateFfi) _then;

/// Create a copy of MessageUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? received = null,}) {
  return _then(_self.copyWith(
received: null == received ? _self.received : received // ignore: cast_nullable_to_non_nullable
as RuntimeMessageReceivedFfi,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageUpdateFfi].
extension MessageUpdateFfiPatterns on MessageUpdateFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MessageUpdateFfi_Message value)?  message,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MessageUpdateFfi_Message() when message != null:
return message(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MessageUpdateFfi_Message value)  message,}){
final _that = this;
switch (_that) {
case MessageUpdateFfi_Message():
return message(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MessageUpdateFfi_Message value)?  message,}){
final _that = this;
switch (_that) {
case MessageUpdateFfi_Message() when message != null:
return message(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( RuntimeMessageReceivedFfi received)?  message,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MessageUpdateFfi_Message() when message != null:
return message(_that.received);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( RuntimeMessageReceivedFfi received)  message,}) {final _that = this;
switch (_that) {
case MessageUpdateFfi_Message():
return message(_that.received);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( RuntimeMessageReceivedFfi received)?  message,}) {final _that = this;
switch (_that) {
case MessageUpdateFfi_Message() when message != null:
return message(_that.received);case _:
  return null;

}
}

}

/// @nodoc


class MessageUpdateFfi_Message extends MessageUpdateFfi {
  const MessageUpdateFfi_Message({required this.received}): super._();
  

@override final  RuntimeMessageReceivedFfi received;

/// Create a copy of MessageUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageUpdateFfi_MessageCopyWith<MessageUpdateFfi_Message> get copyWith => _$MessageUpdateFfi_MessageCopyWithImpl<MessageUpdateFfi_Message>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageUpdateFfi_Message&&(identical(other.received, received) || other.received == received));
}


@override
int get hashCode => Object.hash(runtimeType,received);

@override
String toString() {
  return 'MessageUpdateFfi.message(received: $received)';
}


}

/// @nodoc
abstract mixin class $MessageUpdateFfi_MessageCopyWith<$Res> implements $MessageUpdateFfiCopyWith<$Res> {
  factory $MessageUpdateFfi_MessageCopyWith(MessageUpdateFfi_Message value, $Res Function(MessageUpdateFfi_Message) _then) = _$MessageUpdateFfi_MessageCopyWithImpl;
@override @useResult
$Res call({
 RuntimeMessageReceivedFfi received
});




}
/// @nodoc
class _$MessageUpdateFfi_MessageCopyWithImpl<$Res>
    implements $MessageUpdateFfi_MessageCopyWith<$Res> {
  _$MessageUpdateFfi_MessageCopyWithImpl(this._self, this._then);

  final MessageUpdateFfi_Message _self;
  final $Res Function(MessageUpdateFfi_Message) _then;

/// Create a copy of MessageUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? received = null,}) {
  return _then(MessageUpdateFfi_Message(
received: null == received ? _self.received : received // ignore: cast_nullable_to_non_nullable
as RuntimeMessageReceivedFfi,
  ));
}


}

/// @nodoc
mixin _$NewDeviceLinkStateFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewDeviceLinkStateFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewDeviceLinkStateFfi()';
}


}

/// @nodoc
class $NewDeviceLinkStateFfiCopyWith<$Res>  {
$NewDeviceLinkStateFfiCopyWith(NewDeviceLinkStateFfi _, $Res Function(NewDeviceLinkStateFfi) __);
}


/// Adds pattern-matching-related methods to [NewDeviceLinkStateFfi].
extension NewDeviceLinkStateFfiPatterns on NewDeviceLinkStateFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NewDeviceLinkStateFfi_WaitingForAnswer value)?  waitingForAnswer,TResult Function( NewDeviceLinkStateFfi_Comparing value)?  comparing,TResult Function( NewDeviceLinkStateFfi_WaitingForOtherDevice value)?  waitingForOtherDevice,TResult Function( NewDeviceLinkStateFfi_Joining value)?  joining,TResult Function( NewDeviceLinkStateFfi_Linked value)?  linked,TResult Function( NewDeviceLinkStateFfi_Ended value)?  ended,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NewDeviceLinkStateFfi_WaitingForAnswer() when waitingForAnswer != null:
return waitingForAnswer(_that);case NewDeviceLinkStateFfi_Comparing() when comparing != null:
return comparing(_that);case NewDeviceLinkStateFfi_WaitingForOtherDevice() when waitingForOtherDevice != null:
return waitingForOtherDevice(_that);case NewDeviceLinkStateFfi_Joining() when joining != null:
return joining(_that);case NewDeviceLinkStateFfi_Linked() when linked != null:
return linked(_that);case NewDeviceLinkStateFfi_Ended() when ended != null:
return ended(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NewDeviceLinkStateFfi_WaitingForAnswer value)  waitingForAnswer,required TResult Function( NewDeviceLinkStateFfi_Comparing value)  comparing,required TResult Function( NewDeviceLinkStateFfi_WaitingForOtherDevice value)  waitingForOtherDevice,required TResult Function( NewDeviceLinkStateFfi_Joining value)  joining,required TResult Function( NewDeviceLinkStateFfi_Linked value)  linked,required TResult Function( NewDeviceLinkStateFfi_Ended value)  ended,}){
final _that = this;
switch (_that) {
case NewDeviceLinkStateFfi_WaitingForAnswer():
return waitingForAnswer(_that);case NewDeviceLinkStateFfi_Comparing():
return comparing(_that);case NewDeviceLinkStateFfi_WaitingForOtherDevice():
return waitingForOtherDevice(_that);case NewDeviceLinkStateFfi_Joining():
return joining(_that);case NewDeviceLinkStateFfi_Linked():
return linked(_that);case NewDeviceLinkStateFfi_Ended():
return ended(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NewDeviceLinkStateFfi_WaitingForAnswer value)?  waitingForAnswer,TResult? Function( NewDeviceLinkStateFfi_Comparing value)?  comparing,TResult? Function( NewDeviceLinkStateFfi_WaitingForOtherDevice value)?  waitingForOtherDevice,TResult? Function( NewDeviceLinkStateFfi_Joining value)?  joining,TResult? Function( NewDeviceLinkStateFfi_Linked value)?  linked,TResult? Function( NewDeviceLinkStateFfi_Ended value)?  ended,}){
final _that = this;
switch (_that) {
case NewDeviceLinkStateFfi_WaitingForAnswer() when waitingForAnswer != null:
return waitingForAnswer(_that);case NewDeviceLinkStateFfi_Comparing() when comparing != null:
return comparing(_that);case NewDeviceLinkStateFfi_WaitingForOtherDevice() when waitingForOtherDevice != null:
return waitingForOtherDevice(_that);case NewDeviceLinkStateFfi_Joining() when joining != null:
return joining(_that);case NewDeviceLinkStateFfi_Linked() when linked != null:
return linked(_that);case NewDeviceLinkStateFfi_Ended() when ended != null:
return ended(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  waitingForAnswer,TResult Function( List<DeviceLinkEmojiFfi> code)?  comparing,TResult Function()?  waitingForOtherDevice,TResult Function()?  joining,TResult Function()?  linked,TResult Function( DeviceLinkEndReasonFfi reason)?  ended,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NewDeviceLinkStateFfi_WaitingForAnswer() when waitingForAnswer != null:
return waitingForAnswer();case NewDeviceLinkStateFfi_Comparing() when comparing != null:
return comparing(_that.code);case NewDeviceLinkStateFfi_WaitingForOtherDevice() when waitingForOtherDevice != null:
return waitingForOtherDevice();case NewDeviceLinkStateFfi_Joining() when joining != null:
return joining();case NewDeviceLinkStateFfi_Linked() when linked != null:
return linked();case NewDeviceLinkStateFfi_Ended() when ended != null:
return ended(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  waitingForAnswer,required TResult Function( List<DeviceLinkEmojiFfi> code)  comparing,required TResult Function()  waitingForOtherDevice,required TResult Function()  joining,required TResult Function()  linked,required TResult Function( DeviceLinkEndReasonFfi reason)  ended,}) {final _that = this;
switch (_that) {
case NewDeviceLinkStateFfi_WaitingForAnswer():
return waitingForAnswer();case NewDeviceLinkStateFfi_Comparing():
return comparing(_that.code);case NewDeviceLinkStateFfi_WaitingForOtherDevice():
return waitingForOtherDevice();case NewDeviceLinkStateFfi_Joining():
return joining();case NewDeviceLinkStateFfi_Linked():
return linked();case NewDeviceLinkStateFfi_Ended():
return ended(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  waitingForAnswer,TResult? Function( List<DeviceLinkEmojiFfi> code)?  comparing,TResult? Function()?  waitingForOtherDevice,TResult? Function()?  joining,TResult? Function()?  linked,TResult? Function( DeviceLinkEndReasonFfi reason)?  ended,}) {final _that = this;
switch (_that) {
case NewDeviceLinkStateFfi_WaitingForAnswer() when waitingForAnswer != null:
return waitingForAnswer();case NewDeviceLinkStateFfi_Comparing() when comparing != null:
return comparing(_that.code);case NewDeviceLinkStateFfi_WaitingForOtherDevice() when waitingForOtherDevice != null:
return waitingForOtherDevice();case NewDeviceLinkStateFfi_Joining() when joining != null:
return joining();case NewDeviceLinkStateFfi_Linked() when linked != null:
return linked();case NewDeviceLinkStateFfi_Ended() when ended != null:
return ended(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class NewDeviceLinkStateFfi_WaitingForAnswer extends NewDeviceLinkStateFfi {
  const NewDeviceLinkStateFfi_WaitingForAnswer(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewDeviceLinkStateFfi_WaitingForAnswer);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewDeviceLinkStateFfi.waitingForAnswer()';
}


}




/// @nodoc


class NewDeviceLinkStateFfi_Comparing extends NewDeviceLinkStateFfi {
  const NewDeviceLinkStateFfi_Comparing({required final  List<DeviceLinkEmojiFfi> code}): _code = code,super._();
  

 final  List<DeviceLinkEmojiFfi> _code;
 List<DeviceLinkEmojiFfi> get code {
  if (_code is EqualUnmodifiableListView) return _code;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_code);
}


/// Create a copy of NewDeviceLinkStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewDeviceLinkStateFfi_ComparingCopyWith<NewDeviceLinkStateFfi_Comparing> get copyWith => _$NewDeviceLinkStateFfi_ComparingCopyWithImpl<NewDeviceLinkStateFfi_Comparing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewDeviceLinkStateFfi_Comparing&&const DeepCollectionEquality().equals(other._code, _code));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_code));

@override
String toString() {
  return 'NewDeviceLinkStateFfi.comparing(code: $code)';
}


}

/// @nodoc
abstract mixin class $NewDeviceLinkStateFfi_ComparingCopyWith<$Res> implements $NewDeviceLinkStateFfiCopyWith<$Res> {
  factory $NewDeviceLinkStateFfi_ComparingCopyWith(NewDeviceLinkStateFfi_Comparing value, $Res Function(NewDeviceLinkStateFfi_Comparing) _then) = _$NewDeviceLinkStateFfi_ComparingCopyWithImpl;
@useResult
$Res call({
 List<DeviceLinkEmojiFfi> code
});




}
/// @nodoc
class _$NewDeviceLinkStateFfi_ComparingCopyWithImpl<$Res>
    implements $NewDeviceLinkStateFfi_ComparingCopyWith<$Res> {
  _$NewDeviceLinkStateFfi_ComparingCopyWithImpl(this._self, this._then);

  final NewDeviceLinkStateFfi_Comparing _self;
  final $Res Function(NewDeviceLinkStateFfi_Comparing) _then;

/// Create a copy of NewDeviceLinkStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(NewDeviceLinkStateFfi_Comparing(
code: null == code ? _self._code : code // ignore: cast_nullable_to_non_nullable
as List<DeviceLinkEmojiFfi>,
  ));
}


}

/// @nodoc


class NewDeviceLinkStateFfi_WaitingForOtherDevice extends NewDeviceLinkStateFfi {
  const NewDeviceLinkStateFfi_WaitingForOtherDevice(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewDeviceLinkStateFfi_WaitingForOtherDevice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewDeviceLinkStateFfi.waitingForOtherDevice()';
}


}




/// @nodoc


class NewDeviceLinkStateFfi_Joining extends NewDeviceLinkStateFfi {
  const NewDeviceLinkStateFfi_Joining(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewDeviceLinkStateFfi_Joining);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewDeviceLinkStateFfi.joining()';
}


}




/// @nodoc


class NewDeviceLinkStateFfi_Linked extends NewDeviceLinkStateFfi {
  const NewDeviceLinkStateFfi_Linked(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewDeviceLinkStateFfi_Linked);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewDeviceLinkStateFfi.linked()';
}


}




/// @nodoc


class NewDeviceLinkStateFfi_Ended extends NewDeviceLinkStateFfi {
  const NewDeviceLinkStateFfi_Ended({required this.reason}): super._();
  

 final  DeviceLinkEndReasonFfi reason;

/// Create a copy of NewDeviceLinkStateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewDeviceLinkStateFfi_EndedCopyWith<NewDeviceLinkStateFfi_Ended> get copyWith => _$NewDeviceLinkStateFfi_EndedCopyWithImpl<NewDeviceLinkStateFfi_Ended>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewDeviceLinkStateFfi_Ended&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'NewDeviceLinkStateFfi.ended(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $NewDeviceLinkStateFfi_EndedCopyWith<$Res> implements $NewDeviceLinkStateFfiCopyWith<$Res> {
  factory $NewDeviceLinkStateFfi_EndedCopyWith(NewDeviceLinkStateFfi_Ended value, $Res Function(NewDeviceLinkStateFfi_Ended) _then) = _$NewDeviceLinkStateFfi_EndedCopyWithImpl;
@useResult
$Res call({
 DeviceLinkEndReasonFfi reason
});




}
/// @nodoc
class _$NewDeviceLinkStateFfi_EndedCopyWithImpl<$Res>
    implements $NewDeviceLinkStateFfi_EndedCopyWith<$Res> {
  _$NewDeviceLinkStateFfi_EndedCopyWithImpl(this._self, this._then);

  final NewDeviceLinkStateFfi_Ended _self;
  final $Res Function(NewDeviceLinkStateFfi_Ended) _then;

/// Create a copy of NewDeviceLinkStateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(NewDeviceLinkStateFfi_Ended(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as DeviceLinkEndReasonFfi,
  ));
}


}

/// @nodoc
mixin _$PresentationTextFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PresentationTextFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PresentationTextFfi()';
}


}

/// @nodoc
class $PresentationTextFfiCopyWith<$Res>  {
$PresentationTextFfiCopyWith(PresentationTextFfi _, $Res Function(PresentationTextFfi) __);
}


/// Adds pattern-matching-related methods to [PresentationTextFfi].
extension PresentationTextFfiPatterns on PresentationTextFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PresentationTextFfi_Literal value)?  literal,TResult Function( PresentationTextFfi_UnnamedGroup value)?  unnamedGroup,TResult Function( PresentationTextFfi_UnavailableConversation value)?  unavailableConversation,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PresentationTextFfi_Literal() when literal != null:
return literal(_that);case PresentationTextFfi_UnnamedGroup() when unnamedGroup != null:
return unnamedGroup(_that);case PresentationTextFfi_UnavailableConversation() when unavailableConversation != null:
return unavailableConversation(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PresentationTextFfi_Literal value)  literal,required TResult Function( PresentationTextFfi_UnnamedGroup value)  unnamedGroup,required TResult Function( PresentationTextFfi_UnavailableConversation value)  unavailableConversation,}){
final _that = this;
switch (_that) {
case PresentationTextFfi_Literal():
return literal(_that);case PresentationTextFfi_UnnamedGroup():
return unnamedGroup(_that);case PresentationTextFfi_UnavailableConversation():
return unavailableConversation(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PresentationTextFfi_Literal value)?  literal,TResult? Function( PresentationTextFfi_UnnamedGroup value)?  unnamedGroup,TResult? Function( PresentationTextFfi_UnavailableConversation value)?  unavailableConversation,}){
final _that = this;
switch (_that) {
case PresentationTextFfi_Literal() when literal != null:
return literal(_that);case PresentationTextFfi_UnnamedGroup() when unnamedGroup != null:
return unnamedGroup(_that);case PresentationTextFfi_UnavailableConversation() when unavailableConversation != null:
return unavailableConversation(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String text)?  literal,TResult Function( BigInt? memberCount)?  unnamedGroup,TResult Function()?  unavailableConversation,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PresentationTextFfi_Literal() when literal != null:
return literal(_that.text);case PresentationTextFfi_UnnamedGroup() when unnamedGroup != null:
return unnamedGroup(_that.memberCount);case PresentationTextFfi_UnavailableConversation() when unavailableConversation != null:
return unavailableConversation();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String text)  literal,required TResult Function( BigInt? memberCount)  unnamedGroup,required TResult Function()  unavailableConversation,}) {final _that = this;
switch (_that) {
case PresentationTextFfi_Literal():
return literal(_that.text);case PresentationTextFfi_UnnamedGroup():
return unnamedGroup(_that.memberCount);case PresentationTextFfi_UnavailableConversation():
return unavailableConversation();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String text)?  literal,TResult? Function( BigInt? memberCount)?  unnamedGroup,TResult? Function()?  unavailableConversation,}) {final _that = this;
switch (_that) {
case PresentationTextFfi_Literal() when literal != null:
return literal(_that.text);case PresentationTextFfi_UnnamedGroup() when unnamedGroup != null:
return unnamedGroup(_that.memberCount);case PresentationTextFfi_UnavailableConversation() when unavailableConversation != null:
return unavailableConversation();case _:
  return null;

}
}

}

/// @nodoc


class PresentationTextFfi_Literal extends PresentationTextFfi {
  const PresentationTextFfi_Literal({required this.text}): super._();
  

 final  String text;

/// Create a copy of PresentationTextFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PresentationTextFfi_LiteralCopyWith<PresentationTextFfi_Literal> get copyWith => _$PresentationTextFfi_LiteralCopyWithImpl<PresentationTextFfi_Literal>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PresentationTextFfi_Literal&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'PresentationTextFfi.literal(text: $text)';
}


}

/// @nodoc
abstract mixin class $PresentationTextFfi_LiteralCopyWith<$Res> implements $PresentationTextFfiCopyWith<$Res> {
  factory $PresentationTextFfi_LiteralCopyWith(PresentationTextFfi_Literal value, $Res Function(PresentationTextFfi_Literal) _then) = _$PresentationTextFfi_LiteralCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$PresentationTextFfi_LiteralCopyWithImpl<$Res>
    implements $PresentationTextFfi_LiteralCopyWith<$Res> {
  _$PresentationTextFfi_LiteralCopyWithImpl(this._self, this._then);

  final PresentationTextFfi_Literal _self;
  final $Res Function(PresentationTextFfi_Literal) _then;

/// Create a copy of PresentationTextFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(PresentationTextFfi_Literal(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class PresentationTextFfi_UnnamedGroup extends PresentationTextFfi {
  const PresentationTextFfi_UnnamedGroup({this.memberCount}): super._();
  

 final  BigInt? memberCount;

/// Create a copy of PresentationTextFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PresentationTextFfi_UnnamedGroupCopyWith<PresentationTextFfi_UnnamedGroup> get copyWith => _$PresentationTextFfi_UnnamedGroupCopyWithImpl<PresentationTextFfi_UnnamedGroup>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PresentationTextFfi_UnnamedGroup&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount));
}


@override
int get hashCode => Object.hash(runtimeType,memberCount);

@override
String toString() {
  return 'PresentationTextFfi.unnamedGroup(memberCount: $memberCount)';
}


}

/// @nodoc
abstract mixin class $PresentationTextFfi_UnnamedGroupCopyWith<$Res> implements $PresentationTextFfiCopyWith<$Res> {
  factory $PresentationTextFfi_UnnamedGroupCopyWith(PresentationTextFfi_UnnamedGroup value, $Res Function(PresentationTextFfi_UnnamedGroup) _then) = _$PresentationTextFfi_UnnamedGroupCopyWithImpl;
@useResult
$Res call({
 BigInt? memberCount
});




}
/// @nodoc
class _$PresentationTextFfi_UnnamedGroupCopyWithImpl<$Res>
    implements $PresentationTextFfi_UnnamedGroupCopyWith<$Res> {
  _$PresentationTextFfi_UnnamedGroupCopyWithImpl(this._self, this._then);

  final PresentationTextFfi_UnnamedGroup _self;
  final $Res Function(PresentationTextFfi_UnnamedGroup) _then;

/// Create a copy of PresentationTextFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? memberCount = freezed,}) {
  return _then(PresentationTextFfi_UnnamedGroup(
memberCount: freezed == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as BigInt?,
  ));
}


}

/// @nodoc


class PresentationTextFfi_UnavailableConversation extends PresentationTextFfi {
  const PresentationTextFfi_UnavailableConversation(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PresentationTextFfi_UnavailableConversation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PresentationTextFfi.unavailableConversation()';
}


}




/// @nodoc
mixin _$SearchUpdateTriggerFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUpdateTriggerFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchUpdateTriggerFfi()';
}


}

/// @nodoc
class $SearchUpdateTriggerFfiCopyWith<$Res>  {
$SearchUpdateTriggerFfiCopyWith(SearchUpdateTriggerFfi _, $Res Function(SearchUpdateTriggerFfi) __);
}


/// Adds pattern-matching-related methods to [SearchUpdateTriggerFfi].
extension SearchUpdateTriggerFfiPatterns on SearchUpdateTriggerFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SearchUpdateTriggerFfi_RadiusStarted value)?  radiusStarted,TResult Function( SearchUpdateTriggerFfi_ResultsFound value)?  resultsFound,TResult Function( SearchUpdateTriggerFfi_DiscoveryResultsFound value)?  discoveryResultsFound,TResult Function( SearchUpdateTriggerFfi_CachedResultsFound value)?  cachedResultsFound,TResult Function( SearchUpdateTriggerFfi_RadiusCompleted value)?  radiusCompleted,TResult Function( SearchUpdateTriggerFfi_RadiusTimeout value)?  radiusTimeout,TResult Function( SearchUpdateTriggerFfi_RadiusTruncated value)?  radiusTruncated,TResult Function( SearchUpdateTriggerFfi_SearchCompleted value)?  searchCompleted,TResult Function( SearchUpdateTriggerFfi_Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SearchUpdateTriggerFfi_RadiusStarted() when radiusStarted != null:
return radiusStarted(_that);case SearchUpdateTriggerFfi_ResultsFound() when resultsFound != null:
return resultsFound(_that);case SearchUpdateTriggerFfi_DiscoveryResultsFound() when discoveryResultsFound != null:
return discoveryResultsFound(_that);case SearchUpdateTriggerFfi_CachedResultsFound() when cachedResultsFound != null:
return cachedResultsFound(_that);case SearchUpdateTriggerFfi_RadiusCompleted() when radiusCompleted != null:
return radiusCompleted(_that);case SearchUpdateTriggerFfi_RadiusTimeout() when radiusTimeout != null:
return radiusTimeout(_that);case SearchUpdateTriggerFfi_RadiusTruncated() when radiusTruncated != null:
return radiusTruncated(_that);case SearchUpdateTriggerFfi_SearchCompleted() when searchCompleted != null:
return searchCompleted(_that);case SearchUpdateTriggerFfi_Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SearchUpdateTriggerFfi_RadiusStarted value)  radiusStarted,required TResult Function( SearchUpdateTriggerFfi_ResultsFound value)  resultsFound,required TResult Function( SearchUpdateTriggerFfi_DiscoveryResultsFound value)  discoveryResultsFound,required TResult Function( SearchUpdateTriggerFfi_CachedResultsFound value)  cachedResultsFound,required TResult Function( SearchUpdateTriggerFfi_RadiusCompleted value)  radiusCompleted,required TResult Function( SearchUpdateTriggerFfi_RadiusTimeout value)  radiusTimeout,required TResult Function( SearchUpdateTriggerFfi_RadiusTruncated value)  radiusTruncated,required TResult Function( SearchUpdateTriggerFfi_SearchCompleted value)  searchCompleted,required TResult Function( SearchUpdateTriggerFfi_Error value)  error,}){
final _that = this;
switch (_that) {
case SearchUpdateTriggerFfi_RadiusStarted():
return radiusStarted(_that);case SearchUpdateTriggerFfi_ResultsFound():
return resultsFound(_that);case SearchUpdateTriggerFfi_DiscoveryResultsFound():
return discoveryResultsFound(_that);case SearchUpdateTriggerFfi_CachedResultsFound():
return cachedResultsFound(_that);case SearchUpdateTriggerFfi_RadiusCompleted():
return radiusCompleted(_that);case SearchUpdateTriggerFfi_RadiusTimeout():
return radiusTimeout(_that);case SearchUpdateTriggerFfi_RadiusTruncated():
return radiusTruncated(_that);case SearchUpdateTriggerFfi_SearchCompleted():
return searchCompleted(_that);case SearchUpdateTriggerFfi_Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SearchUpdateTriggerFfi_RadiusStarted value)?  radiusStarted,TResult? Function( SearchUpdateTriggerFfi_ResultsFound value)?  resultsFound,TResult? Function( SearchUpdateTriggerFfi_DiscoveryResultsFound value)?  discoveryResultsFound,TResult? Function( SearchUpdateTriggerFfi_CachedResultsFound value)?  cachedResultsFound,TResult? Function( SearchUpdateTriggerFfi_RadiusCompleted value)?  radiusCompleted,TResult? Function( SearchUpdateTriggerFfi_RadiusTimeout value)?  radiusTimeout,TResult? Function( SearchUpdateTriggerFfi_RadiusTruncated value)?  radiusTruncated,TResult? Function( SearchUpdateTriggerFfi_SearchCompleted value)?  searchCompleted,TResult? Function( SearchUpdateTriggerFfi_Error value)?  error,}){
final _that = this;
switch (_that) {
case SearchUpdateTriggerFfi_RadiusStarted() when radiusStarted != null:
return radiusStarted(_that);case SearchUpdateTriggerFfi_ResultsFound() when resultsFound != null:
return resultsFound(_that);case SearchUpdateTriggerFfi_DiscoveryResultsFound() when discoveryResultsFound != null:
return discoveryResultsFound(_that);case SearchUpdateTriggerFfi_CachedResultsFound() when cachedResultsFound != null:
return cachedResultsFound(_that);case SearchUpdateTriggerFfi_RadiusCompleted() when radiusCompleted != null:
return radiusCompleted(_that);case SearchUpdateTriggerFfi_RadiusTimeout() when radiusTimeout != null:
return radiusTimeout(_that);case SearchUpdateTriggerFfi_RadiusTruncated() when radiusTruncated != null:
return radiusTruncated(_that);case SearchUpdateTriggerFfi_SearchCompleted() when searchCompleted != null:
return searchCompleted(_that);case SearchUpdateTriggerFfi_Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int radius)?  radiusStarted,TResult Function( int radius)?  resultsFound,TResult Function()?  discoveryResultsFound,TResult Function()?  cachedResultsFound,TResult Function( int radius)?  radiusCompleted,TResult Function( int radius)?  radiusTimeout,TResult Function( int radius)?  radiusTruncated,TResult Function()?  searchCompleted,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SearchUpdateTriggerFfi_RadiusStarted() when radiusStarted != null:
return radiusStarted(_that.radius);case SearchUpdateTriggerFfi_ResultsFound() when resultsFound != null:
return resultsFound(_that.radius);case SearchUpdateTriggerFfi_DiscoveryResultsFound() when discoveryResultsFound != null:
return discoveryResultsFound();case SearchUpdateTriggerFfi_CachedResultsFound() when cachedResultsFound != null:
return cachedResultsFound();case SearchUpdateTriggerFfi_RadiusCompleted() when radiusCompleted != null:
return radiusCompleted(_that.radius);case SearchUpdateTriggerFfi_RadiusTimeout() when radiusTimeout != null:
return radiusTimeout(_that.radius);case SearchUpdateTriggerFfi_RadiusTruncated() when radiusTruncated != null:
return radiusTruncated(_that.radius);case SearchUpdateTriggerFfi_SearchCompleted() when searchCompleted != null:
return searchCompleted();case SearchUpdateTriggerFfi_Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int radius)  radiusStarted,required TResult Function( int radius)  resultsFound,required TResult Function()  discoveryResultsFound,required TResult Function()  cachedResultsFound,required TResult Function( int radius)  radiusCompleted,required TResult Function( int radius)  radiusTimeout,required TResult Function( int radius)  radiusTruncated,required TResult Function()  searchCompleted,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case SearchUpdateTriggerFfi_RadiusStarted():
return radiusStarted(_that.radius);case SearchUpdateTriggerFfi_ResultsFound():
return resultsFound(_that.radius);case SearchUpdateTriggerFfi_DiscoveryResultsFound():
return discoveryResultsFound();case SearchUpdateTriggerFfi_CachedResultsFound():
return cachedResultsFound();case SearchUpdateTriggerFfi_RadiusCompleted():
return radiusCompleted(_that.radius);case SearchUpdateTriggerFfi_RadiusTimeout():
return radiusTimeout(_that.radius);case SearchUpdateTriggerFfi_RadiusTruncated():
return radiusTruncated(_that.radius);case SearchUpdateTriggerFfi_SearchCompleted():
return searchCompleted();case SearchUpdateTriggerFfi_Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int radius)?  radiusStarted,TResult? Function( int radius)?  resultsFound,TResult? Function()?  discoveryResultsFound,TResult? Function()?  cachedResultsFound,TResult? Function( int radius)?  radiusCompleted,TResult? Function( int radius)?  radiusTimeout,TResult? Function( int radius)?  radiusTruncated,TResult? Function()?  searchCompleted,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case SearchUpdateTriggerFfi_RadiusStarted() when radiusStarted != null:
return radiusStarted(_that.radius);case SearchUpdateTriggerFfi_ResultsFound() when resultsFound != null:
return resultsFound(_that.radius);case SearchUpdateTriggerFfi_DiscoveryResultsFound() when discoveryResultsFound != null:
return discoveryResultsFound();case SearchUpdateTriggerFfi_CachedResultsFound() when cachedResultsFound != null:
return cachedResultsFound();case SearchUpdateTriggerFfi_RadiusCompleted() when radiusCompleted != null:
return radiusCompleted(_that.radius);case SearchUpdateTriggerFfi_RadiusTimeout() when radiusTimeout != null:
return radiusTimeout(_that.radius);case SearchUpdateTriggerFfi_RadiusTruncated() when radiusTruncated != null:
return radiusTruncated(_that.radius);case SearchUpdateTriggerFfi_SearchCompleted() when searchCompleted != null:
return searchCompleted();case SearchUpdateTriggerFfi_Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class SearchUpdateTriggerFfi_RadiusStarted extends SearchUpdateTriggerFfi {
  const SearchUpdateTriggerFfi_RadiusStarted({required this.radius}): super._();
  

 final  int radius;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchUpdateTriggerFfi_RadiusStartedCopyWith<SearchUpdateTriggerFfi_RadiusStarted> get copyWith => _$SearchUpdateTriggerFfi_RadiusStartedCopyWithImpl<SearchUpdateTriggerFfi_RadiusStarted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUpdateTriggerFfi_RadiusStarted&&(identical(other.radius, radius) || other.radius == radius));
}


@override
int get hashCode => Object.hash(runtimeType,radius);

@override
String toString() {
  return 'SearchUpdateTriggerFfi.radiusStarted(radius: $radius)';
}


}

/// @nodoc
abstract mixin class $SearchUpdateTriggerFfi_RadiusStartedCopyWith<$Res> implements $SearchUpdateTriggerFfiCopyWith<$Res> {
  factory $SearchUpdateTriggerFfi_RadiusStartedCopyWith(SearchUpdateTriggerFfi_RadiusStarted value, $Res Function(SearchUpdateTriggerFfi_RadiusStarted) _then) = _$SearchUpdateTriggerFfi_RadiusStartedCopyWithImpl;
@useResult
$Res call({
 int radius
});




}
/// @nodoc
class _$SearchUpdateTriggerFfi_RadiusStartedCopyWithImpl<$Res>
    implements $SearchUpdateTriggerFfi_RadiusStartedCopyWith<$Res> {
  _$SearchUpdateTriggerFfi_RadiusStartedCopyWithImpl(this._self, this._then);

  final SearchUpdateTriggerFfi_RadiusStarted _self;
  final $Res Function(SearchUpdateTriggerFfi_RadiusStarted) _then;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? radius = null,}) {
  return _then(SearchUpdateTriggerFfi_RadiusStarted(
radius: null == radius ? _self.radius : radius // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SearchUpdateTriggerFfi_ResultsFound extends SearchUpdateTriggerFfi {
  const SearchUpdateTriggerFfi_ResultsFound({required this.radius}): super._();
  

 final  int radius;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchUpdateTriggerFfi_ResultsFoundCopyWith<SearchUpdateTriggerFfi_ResultsFound> get copyWith => _$SearchUpdateTriggerFfi_ResultsFoundCopyWithImpl<SearchUpdateTriggerFfi_ResultsFound>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUpdateTriggerFfi_ResultsFound&&(identical(other.radius, radius) || other.radius == radius));
}


@override
int get hashCode => Object.hash(runtimeType,radius);

@override
String toString() {
  return 'SearchUpdateTriggerFfi.resultsFound(radius: $radius)';
}


}

/// @nodoc
abstract mixin class $SearchUpdateTriggerFfi_ResultsFoundCopyWith<$Res> implements $SearchUpdateTriggerFfiCopyWith<$Res> {
  factory $SearchUpdateTriggerFfi_ResultsFoundCopyWith(SearchUpdateTriggerFfi_ResultsFound value, $Res Function(SearchUpdateTriggerFfi_ResultsFound) _then) = _$SearchUpdateTriggerFfi_ResultsFoundCopyWithImpl;
@useResult
$Res call({
 int radius
});




}
/// @nodoc
class _$SearchUpdateTriggerFfi_ResultsFoundCopyWithImpl<$Res>
    implements $SearchUpdateTriggerFfi_ResultsFoundCopyWith<$Res> {
  _$SearchUpdateTriggerFfi_ResultsFoundCopyWithImpl(this._self, this._then);

  final SearchUpdateTriggerFfi_ResultsFound _self;
  final $Res Function(SearchUpdateTriggerFfi_ResultsFound) _then;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? radius = null,}) {
  return _then(SearchUpdateTriggerFfi_ResultsFound(
radius: null == radius ? _self.radius : radius // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SearchUpdateTriggerFfi_DiscoveryResultsFound extends SearchUpdateTriggerFfi {
  const SearchUpdateTriggerFfi_DiscoveryResultsFound(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUpdateTriggerFfi_DiscoveryResultsFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchUpdateTriggerFfi.discoveryResultsFound()';
}


}




/// @nodoc


class SearchUpdateTriggerFfi_CachedResultsFound extends SearchUpdateTriggerFfi {
  const SearchUpdateTriggerFfi_CachedResultsFound(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUpdateTriggerFfi_CachedResultsFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchUpdateTriggerFfi.cachedResultsFound()';
}


}




/// @nodoc


class SearchUpdateTriggerFfi_RadiusCompleted extends SearchUpdateTriggerFfi {
  const SearchUpdateTriggerFfi_RadiusCompleted({required this.radius}): super._();
  

 final  int radius;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchUpdateTriggerFfi_RadiusCompletedCopyWith<SearchUpdateTriggerFfi_RadiusCompleted> get copyWith => _$SearchUpdateTriggerFfi_RadiusCompletedCopyWithImpl<SearchUpdateTriggerFfi_RadiusCompleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUpdateTriggerFfi_RadiusCompleted&&(identical(other.radius, radius) || other.radius == radius));
}


@override
int get hashCode => Object.hash(runtimeType,radius);

@override
String toString() {
  return 'SearchUpdateTriggerFfi.radiusCompleted(radius: $radius)';
}


}

/// @nodoc
abstract mixin class $SearchUpdateTriggerFfi_RadiusCompletedCopyWith<$Res> implements $SearchUpdateTriggerFfiCopyWith<$Res> {
  factory $SearchUpdateTriggerFfi_RadiusCompletedCopyWith(SearchUpdateTriggerFfi_RadiusCompleted value, $Res Function(SearchUpdateTriggerFfi_RadiusCompleted) _then) = _$SearchUpdateTriggerFfi_RadiusCompletedCopyWithImpl;
@useResult
$Res call({
 int radius
});




}
/// @nodoc
class _$SearchUpdateTriggerFfi_RadiusCompletedCopyWithImpl<$Res>
    implements $SearchUpdateTriggerFfi_RadiusCompletedCopyWith<$Res> {
  _$SearchUpdateTriggerFfi_RadiusCompletedCopyWithImpl(this._self, this._then);

  final SearchUpdateTriggerFfi_RadiusCompleted _self;
  final $Res Function(SearchUpdateTriggerFfi_RadiusCompleted) _then;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? radius = null,}) {
  return _then(SearchUpdateTriggerFfi_RadiusCompleted(
radius: null == radius ? _self.radius : radius // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SearchUpdateTriggerFfi_RadiusTimeout extends SearchUpdateTriggerFfi {
  const SearchUpdateTriggerFfi_RadiusTimeout({required this.radius}): super._();
  

 final  int radius;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchUpdateTriggerFfi_RadiusTimeoutCopyWith<SearchUpdateTriggerFfi_RadiusTimeout> get copyWith => _$SearchUpdateTriggerFfi_RadiusTimeoutCopyWithImpl<SearchUpdateTriggerFfi_RadiusTimeout>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUpdateTriggerFfi_RadiusTimeout&&(identical(other.radius, radius) || other.radius == radius));
}


@override
int get hashCode => Object.hash(runtimeType,radius);

@override
String toString() {
  return 'SearchUpdateTriggerFfi.radiusTimeout(radius: $radius)';
}


}

/// @nodoc
abstract mixin class $SearchUpdateTriggerFfi_RadiusTimeoutCopyWith<$Res> implements $SearchUpdateTriggerFfiCopyWith<$Res> {
  factory $SearchUpdateTriggerFfi_RadiusTimeoutCopyWith(SearchUpdateTriggerFfi_RadiusTimeout value, $Res Function(SearchUpdateTriggerFfi_RadiusTimeout) _then) = _$SearchUpdateTriggerFfi_RadiusTimeoutCopyWithImpl;
@useResult
$Res call({
 int radius
});




}
/// @nodoc
class _$SearchUpdateTriggerFfi_RadiusTimeoutCopyWithImpl<$Res>
    implements $SearchUpdateTriggerFfi_RadiusTimeoutCopyWith<$Res> {
  _$SearchUpdateTriggerFfi_RadiusTimeoutCopyWithImpl(this._self, this._then);

  final SearchUpdateTriggerFfi_RadiusTimeout _self;
  final $Res Function(SearchUpdateTriggerFfi_RadiusTimeout) _then;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? radius = null,}) {
  return _then(SearchUpdateTriggerFfi_RadiusTimeout(
radius: null == radius ? _self.radius : radius // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SearchUpdateTriggerFfi_RadiusTruncated extends SearchUpdateTriggerFfi {
  const SearchUpdateTriggerFfi_RadiusTruncated({required this.radius}): super._();
  

 final  int radius;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchUpdateTriggerFfi_RadiusTruncatedCopyWith<SearchUpdateTriggerFfi_RadiusTruncated> get copyWith => _$SearchUpdateTriggerFfi_RadiusTruncatedCopyWithImpl<SearchUpdateTriggerFfi_RadiusTruncated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUpdateTriggerFfi_RadiusTruncated&&(identical(other.radius, radius) || other.radius == radius));
}


@override
int get hashCode => Object.hash(runtimeType,radius);

@override
String toString() {
  return 'SearchUpdateTriggerFfi.radiusTruncated(radius: $radius)';
}


}

/// @nodoc
abstract mixin class $SearchUpdateTriggerFfi_RadiusTruncatedCopyWith<$Res> implements $SearchUpdateTriggerFfiCopyWith<$Res> {
  factory $SearchUpdateTriggerFfi_RadiusTruncatedCopyWith(SearchUpdateTriggerFfi_RadiusTruncated value, $Res Function(SearchUpdateTriggerFfi_RadiusTruncated) _then) = _$SearchUpdateTriggerFfi_RadiusTruncatedCopyWithImpl;
@useResult
$Res call({
 int radius
});




}
/// @nodoc
class _$SearchUpdateTriggerFfi_RadiusTruncatedCopyWithImpl<$Res>
    implements $SearchUpdateTriggerFfi_RadiusTruncatedCopyWith<$Res> {
  _$SearchUpdateTriggerFfi_RadiusTruncatedCopyWithImpl(this._self, this._then);

  final SearchUpdateTriggerFfi_RadiusTruncated _self;
  final $Res Function(SearchUpdateTriggerFfi_RadiusTruncated) _then;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? radius = null,}) {
  return _then(SearchUpdateTriggerFfi_RadiusTruncated(
radius: null == radius ? _self.radius : radius // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SearchUpdateTriggerFfi_SearchCompleted extends SearchUpdateTriggerFfi {
  const SearchUpdateTriggerFfi_SearchCompleted(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUpdateTriggerFfi_SearchCompleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchUpdateTriggerFfi.searchCompleted()';
}


}




/// @nodoc


class SearchUpdateTriggerFfi_Error extends SearchUpdateTriggerFfi {
  const SearchUpdateTriggerFfi_Error({required this.message}): super._();
  

 final  String message;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchUpdateTriggerFfi_ErrorCopyWith<SearchUpdateTriggerFfi_Error> get copyWith => _$SearchUpdateTriggerFfi_ErrorCopyWithImpl<SearchUpdateTriggerFfi_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUpdateTriggerFfi_Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SearchUpdateTriggerFfi.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $SearchUpdateTriggerFfi_ErrorCopyWith<$Res> implements $SearchUpdateTriggerFfiCopyWith<$Res> {
  factory $SearchUpdateTriggerFfi_ErrorCopyWith(SearchUpdateTriggerFfi_Error value, $Res Function(SearchUpdateTriggerFfi_Error) _then) = _$SearchUpdateTriggerFfi_ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$SearchUpdateTriggerFfi_ErrorCopyWithImpl<$Res>
    implements $SearchUpdateTriggerFfi_ErrorCopyWith<$Res> {
  _$SearchUpdateTriggerFfi_ErrorCopyWithImpl(this._self, this._then);

  final SearchUpdateTriggerFfi_Error _self;
  final $Res Function(SearchUpdateTriggerFfi_Error) _then;

/// Create a copy of SearchUpdateTriggerFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(SearchUpdateTriggerFfi_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SelectedAvatarFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectedAvatarFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SelectedAvatarFfi()';
}


}

/// @nodoc
class $SelectedAvatarFfiCopyWith<$Res>  {
$SelectedAvatarFfiCopyWith(SelectedAvatarFfi _, $Res Function(SelectedAvatarFfi) __);
}


/// Adds pattern-matching-related methods to [SelectedAvatarFfi].
extension SelectedAvatarFfiPatterns on SelectedAvatarFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SelectedAvatarFfi_RemoteImage value)?  remoteImage,TResult Function( SelectedAvatarFfi_EncryptedGroupImage value)?  encryptedGroupImage,TResult Function( SelectedAvatarFfi_Placeholder value)?  placeholder,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SelectedAvatarFfi_RemoteImage() when remoteImage != null:
return remoteImage(_that);case SelectedAvatarFfi_EncryptedGroupImage() when encryptedGroupImage != null:
return encryptedGroupImage(_that);case SelectedAvatarFfi_Placeholder() when placeholder != null:
return placeholder(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SelectedAvatarFfi_RemoteImage value)  remoteImage,required TResult Function( SelectedAvatarFfi_EncryptedGroupImage value)  encryptedGroupImage,required TResult Function( SelectedAvatarFfi_Placeholder value)  placeholder,}){
final _that = this;
switch (_that) {
case SelectedAvatarFfi_RemoteImage():
return remoteImage(_that);case SelectedAvatarFfi_EncryptedGroupImage():
return encryptedGroupImage(_that);case SelectedAvatarFfi_Placeholder():
return placeholder(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SelectedAvatarFfi_RemoteImage value)?  remoteImage,TResult? Function( SelectedAvatarFfi_EncryptedGroupImage value)?  encryptedGroupImage,TResult? Function( SelectedAvatarFfi_Placeholder value)?  placeholder,}){
final _that = this;
switch (_that) {
case SelectedAvatarFfi_RemoteImage() when remoteImage != null:
return remoteImage(_that);case SelectedAvatarFfi_EncryptedGroupImage() when encryptedGroupImage != null:
return encryptedGroupImage(_that);case SelectedAvatarFfi_Placeholder() when placeholder != null:
return placeholder(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String url,  String cacheKey)?  remoteImage,TResult Function( ChatListAvatarFfi image,  String cacheKey)?  encryptedGroupImage,TResult Function( String stableSeed,  PresentationSourceFfi source)?  placeholder,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SelectedAvatarFfi_RemoteImage() when remoteImage != null:
return remoteImage(_that.url,_that.cacheKey);case SelectedAvatarFfi_EncryptedGroupImage() when encryptedGroupImage != null:
return encryptedGroupImage(_that.image,_that.cacheKey);case SelectedAvatarFfi_Placeholder() when placeholder != null:
return placeholder(_that.stableSeed,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String url,  String cacheKey)  remoteImage,required TResult Function( ChatListAvatarFfi image,  String cacheKey)  encryptedGroupImage,required TResult Function( String stableSeed,  PresentationSourceFfi source)  placeholder,}) {final _that = this;
switch (_that) {
case SelectedAvatarFfi_RemoteImage():
return remoteImage(_that.url,_that.cacheKey);case SelectedAvatarFfi_EncryptedGroupImage():
return encryptedGroupImage(_that.image,_that.cacheKey);case SelectedAvatarFfi_Placeholder():
return placeholder(_that.stableSeed,_that.source);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String url,  String cacheKey)?  remoteImage,TResult? Function( ChatListAvatarFfi image,  String cacheKey)?  encryptedGroupImage,TResult? Function( String stableSeed,  PresentationSourceFfi source)?  placeholder,}) {final _that = this;
switch (_that) {
case SelectedAvatarFfi_RemoteImage() when remoteImage != null:
return remoteImage(_that.url,_that.cacheKey);case SelectedAvatarFfi_EncryptedGroupImage() when encryptedGroupImage != null:
return encryptedGroupImage(_that.image,_that.cacheKey);case SelectedAvatarFfi_Placeholder() when placeholder != null:
return placeholder(_that.stableSeed,_that.source);case _:
  return null;

}
}

}

/// @nodoc


class SelectedAvatarFfi_RemoteImage extends SelectedAvatarFfi {
  const SelectedAvatarFfi_RemoteImage({required this.url, required this.cacheKey}): super._();
  

 final  String url;
 final  String cacheKey;

/// Create a copy of SelectedAvatarFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectedAvatarFfi_RemoteImageCopyWith<SelectedAvatarFfi_RemoteImage> get copyWith => _$SelectedAvatarFfi_RemoteImageCopyWithImpl<SelectedAvatarFfi_RemoteImage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectedAvatarFfi_RemoteImage&&(identical(other.url, url) || other.url == url)&&(identical(other.cacheKey, cacheKey) || other.cacheKey == cacheKey));
}


@override
int get hashCode => Object.hash(runtimeType,url,cacheKey);

@override
String toString() {
  return 'SelectedAvatarFfi.remoteImage(url: $url, cacheKey: $cacheKey)';
}


}

/// @nodoc
abstract mixin class $SelectedAvatarFfi_RemoteImageCopyWith<$Res> implements $SelectedAvatarFfiCopyWith<$Res> {
  factory $SelectedAvatarFfi_RemoteImageCopyWith(SelectedAvatarFfi_RemoteImage value, $Res Function(SelectedAvatarFfi_RemoteImage) _then) = _$SelectedAvatarFfi_RemoteImageCopyWithImpl;
@useResult
$Res call({
 String url, String cacheKey
});




}
/// @nodoc
class _$SelectedAvatarFfi_RemoteImageCopyWithImpl<$Res>
    implements $SelectedAvatarFfi_RemoteImageCopyWith<$Res> {
  _$SelectedAvatarFfi_RemoteImageCopyWithImpl(this._self, this._then);

  final SelectedAvatarFfi_RemoteImage _self;
  final $Res Function(SelectedAvatarFfi_RemoteImage) _then;

/// Create a copy of SelectedAvatarFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? url = null,Object? cacheKey = null,}) {
  return _then(SelectedAvatarFfi_RemoteImage(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,cacheKey: null == cacheKey ? _self.cacheKey : cacheKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SelectedAvatarFfi_EncryptedGroupImage extends SelectedAvatarFfi {
  const SelectedAvatarFfi_EncryptedGroupImage({required this.image, required this.cacheKey}): super._();
  

 final  ChatListAvatarFfi image;
 final  String cacheKey;

/// Create a copy of SelectedAvatarFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectedAvatarFfi_EncryptedGroupImageCopyWith<SelectedAvatarFfi_EncryptedGroupImage> get copyWith => _$SelectedAvatarFfi_EncryptedGroupImageCopyWithImpl<SelectedAvatarFfi_EncryptedGroupImage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectedAvatarFfi_EncryptedGroupImage&&(identical(other.image, image) || other.image == image)&&(identical(other.cacheKey, cacheKey) || other.cacheKey == cacheKey));
}


@override
int get hashCode => Object.hash(runtimeType,image,cacheKey);

@override
String toString() {
  return 'SelectedAvatarFfi.encryptedGroupImage(image: $image, cacheKey: $cacheKey)';
}


}

/// @nodoc
abstract mixin class $SelectedAvatarFfi_EncryptedGroupImageCopyWith<$Res> implements $SelectedAvatarFfiCopyWith<$Res> {
  factory $SelectedAvatarFfi_EncryptedGroupImageCopyWith(SelectedAvatarFfi_EncryptedGroupImage value, $Res Function(SelectedAvatarFfi_EncryptedGroupImage) _then) = _$SelectedAvatarFfi_EncryptedGroupImageCopyWithImpl;
@useResult
$Res call({
 ChatListAvatarFfi image, String cacheKey
});




}
/// @nodoc
class _$SelectedAvatarFfi_EncryptedGroupImageCopyWithImpl<$Res>
    implements $SelectedAvatarFfi_EncryptedGroupImageCopyWith<$Res> {
  _$SelectedAvatarFfi_EncryptedGroupImageCopyWithImpl(this._self, this._then);

  final SelectedAvatarFfi_EncryptedGroupImage _self;
  final $Res Function(SelectedAvatarFfi_EncryptedGroupImage) _then;

/// Create a copy of SelectedAvatarFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? image = null,Object? cacheKey = null,}) {
  return _then(SelectedAvatarFfi_EncryptedGroupImage(
image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ChatListAvatarFfi,cacheKey: null == cacheKey ? _self.cacheKey : cacheKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SelectedAvatarFfi_Placeholder extends SelectedAvatarFfi {
  const SelectedAvatarFfi_Placeholder({required this.stableSeed, required this.source}): super._();
  

 final  String stableSeed;
 final  PresentationSourceFfi source;

/// Create a copy of SelectedAvatarFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectedAvatarFfi_PlaceholderCopyWith<SelectedAvatarFfi_Placeholder> get copyWith => _$SelectedAvatarFfi_PlaceholderCopyWithImpl<SelectedAvatarFfi_Placeholder>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectedAvatarFfi_Placeholder&&(identical(other.stableSeed, stableSeed) || other.stableSeed == stableSeed)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode => Object.hash(runtimeType,stableSeed,source);

@override
String toString() {
  return 'SelectedAvatarFfi.placeholder(stableSeed: $stableSeed, source: $source)';
}


}

/// @nodoc
abstract mixin class $SelectedAvatarFfi_PlaceholderCopyWith<$Res> implements $SelectedAvatarFfiCopyWith<$Res> {
  factory $SelectedAvatarFfi_PlaceholderCopyWith(SelectedAvatarFfi_Placeholder value, $Res Function(SelectedAvatarFfi_Placeholder) _then) = _$SelectedAvatarFfi_PlaceholderCopyWithImpl;
@useResult
$Res call({
 String stableSeed, PresentationSourceFfi source
});




}
/// @nodoc
class _$SelectedAvatarFfi_PlaceholderCopyWithImpl<$Res>
    implements $SelectedAvatarFfi_PlaceholderCopyWith<$Res> {
  _$SelectedAvatarFfi_PlaceholderCopyWithImpl(this._self, this._then);

  final SelectedAvatarFfi_Placeholder _self;
  final $Res Function(SelectedAvatarFfi_Placeholder) _then;

/// Create a copy of SelectedAvatarFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? stableSeed = null,Object? source = null,}) {
  return _then(SelectedAvatarFfi_Placeholder(
stableSeed: null == stableSeed ? _self.stableSeed : stableSeed // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as PresentationSourceFfi,
  ));
}


}

/// @nodoc
mixin _$SelectedChatPreviewFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectedChatPreviewFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SelectedChatPreviewFfi()';
}


}

/// @nodoc
class $SelectedChatPreviewFfiCopyWith<$Res>  {
$SelectedChatPreviewFfiCopyWith(SelectedChatPreviewFfi _, $Res Function(SelectedChatPreviewFfi) __);
}


/// Adds pattern-matching-related methods to [SelectedChatPreviewFfi].
extension SelectedChatPreviewFfiPatterns on SelectedChatPreviewFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SelectedChatPreviewFfi_Draft value)?  draft,TResult Function( SelectedChatPreviewFfi_Message value)?  message,TResult Function( SelectedChatPreviewFfi_Invitation value)?  invitation,TResult Function( SelectedChatPreviewFfi_Empty value)?  empty,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SelectedChatPreviewFfi_Draft() when draft != null:
return draft(_that);case SelectedChatPreviewFfi_Message() when message != null:
return message(_that);case SelectedChatPreviewFfi_Invitation() when invitation != null:
return invitation(_that);case SelectedChatPreviewFfi_Empty() when empty != null:
return empty(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SelectedChatPreviewFfi_Draft value)  draft,required TResult Function( SelectedChatPreviewFfi_Message value)  message,required TResult Function( SelectedChatPreviewFfi_Invitation value)  invitation,required TResult Function( SelectedChatPreviewFfi_Empty value)  empty,}){
final _that = this;
switch (_that) {
case SelectedChatPreviewFfi_Draft():
return draft(_that);case SelectedChatPreviewFfi_Message():
return message(_that);case SelectedChatPreviewFfi_Invitation():
return invitation(_that);case SelectedChatPreviewFfi_Empty():
return empty(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SelectedChatPreviewFfi_Draft value)?  draft,TResult? Function( SelectedChatPreviewFfi_Message value)?  message,TResult? Function( SelectedChatPreviewFfi_Invitation value)?  invitation,TResult? Function( SelectedChatPreviewFfi_Empty value)?  empty,}){
final _that = this;
switch (_that) {
case SelectedChatPreviewFfi_Draft() when draft != null:
return draft(_that);case SelectedChatPreviewFfi_Message() when message != null:
return message(_that);case SelectedChatPreviewFfi_Invitation() when invitation != null:
return invitation(_that);case SelectedChatPreviewFfi_Empty() when empty != null:
return empty(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ChatListDraftPreviewFfi draft)?  draft,TResult Function()?  message,TResult Function()?  invitation,TResult Function()?  empty,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SelectedChatPreviewFfi_Draft() when draft != null:
return draft(_that.draft);case SelectedChatPreviewFfi_Message() when message != null:
return message();case SelectedChatPreviewFfi_Invitation() when invitation != null:
return invitation();case SelectedChatPreviewFfi_Empty() when empty != null:
return empty();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ChatListDraftPreviewFfi draft)  draft,required TResult Function()  message,required TResult Function()  invitation,required TResult Function()  empty,}) {final _that = this;
switch (_that) {
case SelectedChatPreviewFfi_Draft():
return draft(_that.draft);case SelectedChatPreviewFfi_Message():
return message();case SelectedChatPreviewFfi_Invitation():
return invitation();case SelectedChatPreviewFfi_Empty():
return empty();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ChatListDraftPreviewFfi draft)?  draft,TResult? Function()?  message,TResult? Function()?  invitation,TResult? Function()?  empty,}) {final _that = this;
switch (_that) {
case SelectedChatPreviewFfi_Draft() when draft != null:
return draft(_that.draft);case SelectedChatPreviewFfi_Message() when message != null:
return message();case SelectedChatPreviewFfi_Invitation() when invitation != null:
return invitation();case SelectedChatPreviewFfi_Empty() when empty != null:
return empty();case _:
  return null;

}
}

}

/// @nodoc


class SelectedChatPreviewFfi_Draft extends SelectedChatPreviewFfi {
  const SelectedChatPreviewFfi_Draft({required this.draft}): super._();
  

 final  ChatListDraftPreviewFfi draft;

/// Create a copy of SelectedChatPreviewFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectedChatPreviewFfi_DraftCopyWith<SelectedChatPreviewFfi_Draft> get copyWith => _$SelectedChatPreviewFfi_DraftCopyWithImpl<SelectedChatPreviewFfi_Draft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectedChatPreviewFfi_Draft&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode => Object.hash(runtimeType,draft);

@override
String toString() {
  return 'SelectedChatPreviewFfi.draft(draft: $draft)';
}


}

/// @nodoc
abstract mixin class $SelectedChatPreviewFfi_DraftCopyWith<$Res> implements $SelectedChatPreviewFfiCopyWith<$Res> {
  factory $SelectedChatPreviewFfi_DraftCopyWith(SelectedChatPreviewFfi_Draft value, $Res Function(SelectedChatPreviewFfi_Draft) _then) = _$SelectedChatPreviewFfi_DraftCopyWithImpl;
@useResult
$Res call({
 ChatListDraftPreviewFfi draft
});




}
/// @nodoc
class _$SelectedChatPreviewFfi_DraftCopyWithImpl<$Res>
    implements $SelectedChatPreviewFfi_DraftCopyWith<$Res> {
  _$SelectedChatPreviewFfi_DraftCopyWithImpl(this._self, this._then);

  final SelectedChatPreviewFfi_Draft _self;
  final $Res Function(SelectedChatPreviewFfi_Draft) _then;

/// Create a copy of SelectedChatPreviewFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? draft = null,}) {
  return _then(SelectedChatPreviewFfi_Draft(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as ChatListDraftPreviewFfi,
  ));
}


}

/// @nodoc


class SelectedChatPreviewFfi_Message extends SelectedChatPreviewFfi {
  const SelectedChatPreviewFfi_Message(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectedChatPreviewFfi_Message);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SelectedChatPreviewFfi.message()';
}


}




/// @nodoc


class SelectedChatPreviewFfi_Invitation extends SelectedChatPreviewFfi {
  const SelectedChatPreviewFfi_Invitation(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectedChatPreviewFfi_Invitation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SelectedChatPreviewFfi.invitation()';
}


}




/// @nodoc


class SelectedChatPreviewFfi_Empty extends SelectedChatPreviewFfi {
  const SelectedChatPreviewFfi_Empty(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectedChatPreviewFfi_Empty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SelectedChatPreviewFfi.empty()';
}


}




/// @nodoc
mixin _$TimelineMessageChangeFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineMessageChangeFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimelineMessageChangeFfi()';
}


}

/// @nodoc
class $TimelineMessageChangeFfiCopyWith<$Res>  {
$TimelineMessageChangeFfiCopyWith(TimelineMessageChangeFfi _, $Res Function(TimelineMessageChangeFfi) __);
}


/// Adds pattern-matching-related methods to [TimelineMessageChangeFfi].
extension TimelineMessageChangeFfiPatterns on TimelineMessageChangeFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TimelineMessageChangeFfi_Upsert value)?  upsert,TResult Function( TimelineMessageChangeFfi_Remove value)?  remove,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TimelineMessageChangeFfi_Upsert() when upsert != null:
return upsert(_that);case TimelineMessageChangeFfi_Remove() when remove != null:
return remove(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TimelineMessageChangeFfi_Upsert value)  upsert,required TResult Function( TimelineMessageChangeFfi_Remove value)  remove,}){
final _that = this;
switch (_that) {
case TimelineMessageChangeFfi_Upsert():
return upsert(_that);case TimelineMessageChangeFfi_Remove():
return remove(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TimelineMessageChangeFfi_Upsert value)?  upsert,TResult? Function( TimelineMessageChangeFfi_Remove value)?  remove,}){
final _that = this;
switch (_that) {
case TimelineMessageChangeFfi_Upsert() when upsert != null:
return upsert(_that);case TimelineMessageChangeFfi_Remove() when remove != null:
return remove(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TimelineUpdateTriggerFfi trigger,  TimelineMessageRecordFfi message)?  upsert,TResult Function( String messageIdHex,  TimelineRemoveReasonFfi reason)?  remove,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TimelineMessageChangeFfi_Upsert() when upsert != null:
return upsert(_that.trigger,_that.message);case TimelineMessageChangeFfi_Remove() when remove != null:
return remove(_that.messageIdHex,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TimelineUpdateTriggerFfi trigger,  TimelineMessageRecordFfi message)  upsert,required TResult Function( String messageIdHex,  TimelineRemoveReasonFfi reason)  remove,}) {final _that = this;
switch (_that) {
case TimelineMessageChangeFfi_Upsert():
return upsert(_that.trigger,_that.message);case TimelineMessageChangeFfi_Remove():
return remove(_that.messageIdHex,_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TimelineUpdateTriggerFfi trigger,  TimelineMessageRecordFfi message)?  upsert,TResult? Function( String messageIdHex,  TimelineRemoveReasonFfi reason)?  remove,}) {final _that = this;
switch (_that) {
case TimelineMessageChangeFfi_Upsert() when upsert != null:
return upsert(_that.trigger,_that.message);case TimelineMessageChangeFfi_Remove() when remove != null:
return remove(_that.messageIdHex,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class TimelineMessageChangeFfi_Upsert extends TimelineMessageChangeFfi {
  const TimelineMessageChangeFfi_Upsert({required this.trigger, required this.message}): super._();
  

 final  TimelineUpdateTriggerFfi trigger;
 final  TimelineMessageRecordFfi message;

/// Create a copy of TimelineMessageChangeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimelineMessageChangeFfi_UpsertCopyWith<TimelineMessageChangeFfi_Upsert> get copyWith => _$TimelineMessageChangeFfi_UpsertCopyWithImpl<TimelineMessageChangeFfi_Upsert>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineMessageChangeFfi_Upsert&&(identical(other.trigger, trigger) || other.trigger == trigger)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,trigger,message);

@override
String toString() {
  return 'TimelineMessageChangeFfi.upsert(trigger: $trigger, message: $message)';
}


}

/// @nodoc
abstract mixin class $TimelineMessageChangeFfi_UpsertCopyWith<$Res> implements $TimelineMessageChangeFfiCopyWith<$Res> {
  factory $TimelineMessageChangeFfi_UpsertCopyWith(TimelineMessageChangeFfi_Upsert value, $Res Function(TimelineMessageChangeFfi_Upsert) _then) = _$TimelineMessageChangeFfi_UpsertCopyWithImpl;
@useResult
$Res call({
 TimelineUpdateTriggerFfi trigger, TimelineMessageRecordFfi message
});




}
/// @nodoc
class _$TimelineMessageChangeFfi_UpsertCopyWithImpl<$Res>
    implements $TimelineMessageChangeFfi_UpsertCopyWith<$Res> {
  _$TimelineMessageChangeFfi_UpsertCopyWithImpl(this._self, this._then);

  final TimelineMessageChangeFfi_Upsert _self;
  final $Res Function(TimelineMessageChangeFfi_Upsert) _then;

/// Create a copy of TimelineMessageChangeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? trigger = null,Object? message = null,}) {
  return _then(TimelineMessageChangeFfi_Upsert(
trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as TimelineUpdateTriggerFfi,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as TimelineMessageRecordFfi,
  ));
}


}

/// @nodoc


class TimelineMessageChangeFfi_Remove extends TimelineMessageChangeFfi {
  const TimelineMessageChangeFfi_Remove({required this.messageIdHex, required this.reason}): super._();
  

 final  String messageIdHex;
 final  TimelineRemoveReasonFfi reason;

/// Create a copy of TimelineMessageChangeFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimelineMessageChangeFfi_RemoveCopyWith<TimelineMessageChangeFfi_Remove> get copyWith => _$TimelineMessageChangeFfi_RemoveCopyWithImpl<TimelineMessageChangeFfi_Remove>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineMessageChangeFfi_Remove&&(identical(other.messageIdHex, messageIdHex) || other.messageIdHex == messageIdHex)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,messageIdHex,reason);

@override
String toString() {
  return 'TimelineMessageChangeFfi.remove(messageIdHex: $messageIdHex, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $TimelineMessageChangeFfi_RemoveCopyWith<$Res> implements $TimelineMessageChangeFfiCopyWith<$Res> {
  factory $TimelineMessageChangeFfi_RemoveCopyWith(TimelineMessageChangeFfi_Remove value, $Res Function(TimelineMessageChangeFfi_Remove) _then) = _$TimelineMessageChangeFfi_RemoveCopyWithImpl;
@useResult
$Res call({
 String messageIdHex, TimelineRemoveReasonFfi reason
});




}
/// @nodoc
class _$TimelineMessageChangeFfi_RemoveCopyWithImpl<$Res>
    implements $TimelineMessageChangeFfi_RemoveCopyWith<$Res> {
  _$TimelineMessageChangeFfi_RemoveCopyWithImpl(this._self, this._then);

  final TimelineMessageChangeFfi_Remove _self;
  final $Res Function(TimelineMessageChangeFfi_Remove) _then;

/// Create a copy of TimelineMessageChangeFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageIdHex = null,Object? reason = null,}) {
  return _then(TimelineMessageChangeFfi_Remove(
messageIdHex: null == messageIdHex ? _self.messageIdHex : messageIdHex // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as TimelineRemoveReasonFfi,
  ));
}


}

/// @nodoc
mixin _$TimelineSubscriptionUpdateFfi {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineSubscriptionUpdateFfi);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimelineSubscriptionUpdateFfi()';
}


}

/// @nodoc
class $TimelineSubscriptionUpdateFfiCopyWith<$Res>  {
$TimelineSubscriptionUpdateFfiCopyWith(TimelineSubscriptionUpdateFfi _, $Res Function(TimelineSubscriptionUpdateFfi) __);
}


/// Adds pattern-matching-related methods to [TimelineSubscriptionUpdateFfi].
extension TimelineSubscriptionUpdateFfiPatterns on TimelineSubscriptionUpdateFfi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TimelineSubscriptionUpdateFfi_Page value)?  page,TResult Function( TimelineSubscriptionUpdateFfi_Projection value)?  projection,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TimelineSubscriptionUpdateFfi_Page() when page != null:
return page(_that);case TimelineSubscriptionUpdateFfi_Projection() when projection != null:
return projection(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TimelineSubscriptionUpdateFfi_Page value)  page,required TResult Function( TimelineSubscriptionUpdateFfi_Projection value)  projection,}){
final _that = this;
switch (_that) {
case TimelineSubscriptionUpdateFfi_Page():
return page(_that);case TimelineSubscriptionUpdateFfi_Projection():
return projection(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TimelineSubscriptionUpdateFfi_Page value)?  page,TResult? Function( TimelineSubscriptionUpdateFfi_Projection value)?  projection,}){
final _that = this;
switch (_that) {
case TimelineSubscriptionUpdateFfi_Page() when page != null:
return page(_that);case TimelineSubscriptionUpdateFfi_Projection() when projection != null:
return projection(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TimelinePageFfi page)?  page,TResult Function( RuntimeProjectionUpdateFfi update)?  projection,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TimelineSubscriptionUpdateFfi_Page() when page != null:
return page(_that.page);case TimelineSubscriptionUpdateFfi_Projection() when projection != null:
return projection(_that.update);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TimelinePageFfi page)  page,required TResult Function( RuntimeProjectionUpdateFfi update)  projection,}) {final _that = this;
switch (_that) {
case TimelineSubscriptionUpdateFfi_Page():
return page(_that.page);case TimelineSubscriptionUpdateFfi_Projection():
return projection(_that.update);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TimelinePageFfi page)?  page,TResult? Function( RuntimeProjectionUpdateFfi update)?  projection,}) {final _that = this;
switch (_that) {
case TimelineSubscriptionUpdateFfi_Page() when page != null:
return page(_that.page);case TimelineSubscriptionUpdateFfi_Projection() when projection != null:
return projection(_that.update);case _:
  return null;

}
}

}

/// @nodoc


class TimelineSubscriptionUpdateFfi_Page extends TimelineSubscriptionUpdateFfi {
  const TimelineSubscriptionUpdateFfi_Page({required this.page}): super._();
  

 final  TimelinePageFfi page;

/// Create a copy of TimelineSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimelineSubscriptionUpdateFfi_PageCopyWith<TimelineSubscriptionUpdateFfi_Page> get copyWith => _$TimelineSubscriptionUpdateFfi_PageCopyWithImpl<TimelineSubscriptionUpdateFfi_Page>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineSubscriptionUpdateFfi_Page&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'TimelineSubscriptionUpdateFfi.page(page: $page)';
}


}

/// @nodoc
abstract mixin class $TimelineSubscriptionUpdateFfi_PageCopyWith<$Res> implements $TimelineSubscriptionUpdateFfiCopyWith<$Res> {
  factory $TimelineSubscriptionUpdateFfi_PageCopyWith(TimelineSubscriptionUpdateFfi_Page value, $Res Function(TimelineSubscriptionUpdateFfi_Page) _then) = _$TimelineSubscriptionUpdateFfi_PageCopyWithImpl;
@useResult
$Res call({
 TimelinePageFfi page
});




}
/// @nodoc
class _$TimelineSubscriptionUpdateFfi_PageCopyWithImpl<$Res>
    implements $TimelineSubscriptionUpdateFfi_PageCopyWith<$Res> {
  _$TimelineSubscriptionUpdateFfi_PageCopyWithImpl(this._self, this._then);

  final TimelineSubscriptionUpdateFfi_Page _self;
  final $Res Function(TimelineSubscriptionUpdateFfi_Page) _then;

/// Create a copy of TimelineSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(TimelineSubscriptionUpdateFfi_Page(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as TimelinePageFfi,
  ));
}


}

/// @nodoc


class TimelineSubscriptionUpdateFfi_Projection extends TimelineSubscriptionUpdateFfi {
  const TimelineSubscriptionUpdateFfi_Projection({required this.update}): super._();
  

 final  RuntimeProjectionUpdateFfi update;

/// Create a copy of TimelineSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimelineSubscriptionUpdateFfi_ProjectionCopyWith<TimelineSubscriptionUpdateFfi_Projection> get copyWith => _$TimelineSubscriptionUpdateFfi_ProjectionCopyWithImpl<TimelineSubscriptionUpdateFfi_Projection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineSubscriptionUpdateFfi_Projection&&(identical(other.update, update) || other.update == update));
}


@override
int get hashCode => Object.hash(runtimeType,update);

@override
String toString() {
  return 'TimelineSubscriptionUpdateFfi.projection(update: $update)';
}


}

/// @nodoc
abstract mixin class $TimelineSubscriptionUpdateFfi_ProjectionCopyWith<$Res> implements $TimelineSubscriptionUpdateFfiCopyWith<$Res> {
  factory $TimelineSubscriptionUpdateFfi_ProjectionCopyWith(TimelineSubscriptionUpdateFfi_Projection value, $Res Function(TimelineSubscriptionUpdateFfi_Projection) _then) = _$TimelineSubscriptionUpdateFfi_ProjectionCopyWithImpl;
@useResult
$Res call({
 RuntimeProjectionUpdateFfi update
});




}
/// @nodoc
class _$TimelineSubscriptionUpdateFfi_ProjectionCopyWithImpl<$Res>
    implements $TimelineSubscriptionUpdateFfi_ProjectionCopyWith<$Res> {
  _$TimelineSubscriptionUpdateFfi_ProjectionCopyWithImpl(this._self, this._then);

  final TimelineSubscriptionUpdateFfi_Projection _self;
  final $Res Function(TimelineSubscriptionUpdateFfi_Projection) _then;

/// Create a copy of TimelineSubscriptionUpdateFfi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? update = null,}) {
  return _then(TimelineSubscriptionUpdateFfi_Projection(
update: null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as RuntimeProjectionUpdateFfi,
  ));
}


}

// dart format on
