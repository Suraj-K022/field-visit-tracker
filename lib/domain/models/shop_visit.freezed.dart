// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shop_visit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShopVisit {

/// Client-generated UUID v4 used as an idempotency key on remote retries.
 String get id; String get shopName; VisitOutcome get outcome; String get note; DateTime get createdAt;@JsonKey(fromJson: _syncStatusFromJson) SyncStatus get syncStatus;/// Number of failed upload attempts recorded for this visit.
 int get retryCount;
/// Create a copy of ShopVisit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopVisitCopyWith<ShopVisit> get copyWith => _$ShopVisitCopyWithImpl<ShopVisit>(this as ShopVisit, _$identity);

  /// Serializes this ShopVisit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShopVisit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopVisit&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.shopName, _this.shopName) || other.shopName == _this.shopName)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.syncStatus, _this.syncStatus) || other.syncStatus == _this.syncStatus)&&(identical(other.retryCount, _this.retryCount) || other.retryCount == _this.retryCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShopVisit;
  return Object.hash(runtimeType,_this.id,_this.shopName,_this.outcome,_this.note,_this.createdAt,_this.syncStatus,_this.retryCount);
}

@override
String toString() {
  final _this = this as ShopVisit;
  return 'ShopVisit(id: ${_this.id}, shopName: ${_this.shopName}, outcome: ${_this.outcome}, note: ${_this.note}, createdAt: ${_this.createdAt}, syncStatus: ${_this.syncStatus}, retryCount: ${_this.retryCount})';
}


}

/// @nodoc
abstract mixin class $ShopVisitCopyWith<$Res>  {
  factory $ShopVisitCopyWith(ShopVisit value, $Res Function(ShopVisit) _then) = _$ShopVisitCopyWithImpl;
@useResult
$Res call({
 String id, String shopName, VisitOutcome outcome, String note, DateTime createdAt,@JsonKey(fromJson: _syncStatusFromJson) SyncStatus syncStatus, int retryCount
});




}
/// @nodoc
class _$ShopVisitCopyWithImpl<$Res>
    implements $ShopVisitCopyWith<$Res> {
  _$ShopVisitCopyWithImpl(this._self, this._then);

  final ShopVisit _self;
  final $Res Function(ShopVisit) _then;

/// Create a copy of ShopVisit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? shopName = null,Object? outcome = null,Object? note = null,Object? createdAt = null,Object? syncStatus = null,Object? retryCount = null,}) {
  return _then(ShopVisit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shopName: null == shopName ? _self.shopName : shopName // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as VisitOutcome,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,retryCount: null == retryCount ? _self.retryCount : retryCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ShopVisit].
extension ShopVisitPatterns on ShopVisit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopVisit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopVisit() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopVisit value)  $default,){
final _that = this;
switch (_that) {
case _ShopVisit():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopVisit value)?  $default,){
final _that = this;
switch (_that) {
case _ShopVisit() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String shopName,  VisitOutcome outcome,  String note,  DateTime createdAt, @JsonKey(fromJson: _syncStatusFromJson)  SyncStatus syncStatus,  int retryCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopVisit() when $default != null:
return $default(_that.id,_that.shopName,_that.outcome,_that.note,_that.createdAt,_that.syncStatus,_that.retryCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String shopName,  VisitOutcome outcome,  String note,  DateTime createdAt, @JsonKey(fromJson: _syncStatusFromJson)  SyncStatus syncStatus,  int retryCount)  $default,) {final _that = this;
switch (_that) {
case _ShopVisit():
return $default(_that.id,_that.shopName,_that.outcome,_that.note,_that.createdAt,_that.syncStatus,_that.retryCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String shopName,  VisitOutcome outcome,  String note,  DateTime createdAt, @JsonKey(fromJson: _syncStatusFromJson)  SyncStatus syncStatus,  int retryCount)?  $default,) {final _that = this;
switch (_that) {
case _ShopVisit() when $default != null:
return $default(_that.id,_that.shopName,_that.outcome,_that.note,_that.createdAt,_that.syncStatus,_that.retryCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopVisit extends ShopVisit {
  const _ShopVisit({required this.id, required this.shopName, required this.outcome, required this.note, required this.createdAt, @JsonKey(fromJson: _syncStatusFromJson) this.syncStatus = SyncStatus.pending, this.retryCount = 0}): super._();
  factory _ShopVisit.fromJson(Map<String, dynamic> json) => _$ShopVisitFromJson(json);

/// Client-generated UUID v4 used as an idempotency key on remote retries.
@override final  String id;
@override final  String shopName;
@override final  VisitOutcome outcome;
@override final  String note;
@override final  DateTime createdAt;
@override@JsonKey(fromJson: _syncStatusFromJson) final  SyncStatus syncStatus;
/// Number of failed upload attempts recorded for this visit.
@override@JsonKey() final  int retryCount;

/// Create a copy of ShopVisit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopVisitCopyWith<_ShopVisit> get copyWith => __$ShopVisitCopyWithImpl<_ShopVisit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopVisitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopVisit&&(identical(other.id, id) || other.id == id)&&(identical(other.shopName, shopName) || other.shopName == shopName)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.retryCount, retryCount) || other.retryCount == retryCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,shopName,outcome,note,createdAt,syncStatus,retryCount);
}

@override
String toString() {
    return 'ShopVisit(id: $id, shopName: $shopName, outcome: $outcome, note: $note, createdAt: $createdAt, syncStatus: $syncStatus, retryCount: $retryCount)';
}


}

/// @nodoc
abstract mixin class _$ShopVisitCopyWith<$Res> implements $ShopVisitCopyWith<$Res> {
  factory _$ShopVisitCopyWith(_ShopVisit value, $Res Function(_ShopVisit) _then) = __$ShopVisitCopyWithImpl;
@override @useResult
$Res call({
 String id, String shopName, VisitOutcome outcome, String note, DateTime createdAt,@JsonKey(fromJson: _syncStatusFromJson) SyncStatus syncStatus, int retryCount
});




}
/// @nodoc
class __$ShopVisitCopyWithImpl<$Res>
    implements _$ShopVisitCopyWith<$Res> {
  __$ShopVisitCopyWithImpl(this._self, this._then);

  final _ShopVisit _self;
  final $Res Function(_ShopVisit) _then;

/// Create a copy of ShopVisit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? shopName = null,Object? outcome = null,Object? note = null,Object? createdAt = null,Object? syncStatus = null,Object? retryCount = null,}) {
  return _then(_ShopVisit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shopName: null == shopName ? _self.shopName : shopName // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as VisitOutcome,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,retryCount: null == retryCount ? _self.retryCount : retryCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
