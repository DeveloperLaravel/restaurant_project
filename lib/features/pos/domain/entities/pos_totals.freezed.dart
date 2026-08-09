// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_totals.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PosTotals {

 int get subtotalMilli; int get discountMilli; int get taxMilli; int get totalMilli; int get receivedMilli; int get changeMilli;
/// Create a copy of PosTotals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PosTotalsCopyWith<PosTotals> get copyWith => _$PosTotalsCopyWithImpl<PosTotals>(this as PosTotals, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PosTotals&&(identical(other.subtotalMilli, subtotalMilli) || other.subtotalMilli == subtotalMilli)&&(identical(other.discountMilli, discountMilli) || other.discountMilli == discountMilli)&&(identical(other.taxMilli, taxMilli) || other.taxMilli == taxMilli)&&(identical(other.totalMilli, totalMilli) || other.totalMilli == totalMilli)&&(identical(other.receivedMilli, receivedMilli) || other.receivedMilli == receivedMilli)&&(identical(other.changeMilli, changeMilli) || other.changeMilli == changeMilli));
}


@override
int get hashCode => Object.hash(runtimeType,subtotalMilli,discountMilli,taxMilli,totalMilli,receivedMilli,changeMilli);

@override
String toString() {
  return 'PosTotals(subtotalMilli: $subtotalMilli, discountMilli: $discountMilli, taxMilli: $taxMilli, totalMilli: $totalMilli, receivedMilli: $receivedMilli, changeMilli: $changeMilli)';
}


}

/// @nodoc
abstract mixin class $PosTotalsCopyWith<$Res>  {
  factory $PosTotalsCopyWith(PosTotals value, $Res Function(PosTotals) _then) = _$PosTotalsCopyWithImpl;
@useResult
$Res call({
 int subtotalMilli, int discountMilli, int taxMilli, int totalMilli, int receivedMilli, int changeMilli
});




}
/// @nodoc
class _$PosTotalsCopyWithImpl<$Res>
    implements $PosTotalsCopyWith<$Res> {
  _$PosTotalsCopyWithImpl(this._self, this._then);

  final PosTotals _self;
  final $Res Function(PosTotals) _then;

/// Create a copy of PosTotals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? subtotalMilli = null,Object? discountMilli = null,Object? taxMilli = null,Object? totalMilli = null,Object? receivedMilli = null,Object? changeMilli = null,}) {
  return _then(_self.copyWith(
subtotalMilli: null == subtotalMilli ? _self.subtotalMilli : subtotalMilli // ignore: cast_nullable_to_non_nullable
as int,discountMilli: null == discountMilli ? _self.discountMilli : discountMilli // ignore: cast_nullable_to_non_nullable
as int,taxMilli: null == taxMilli ? _self.taxMilli : taxMilli // ignore: cast_nullable_to_non_nullable
as int,totalMilli: null == totalMilli ? _self.totalMilli : totalMilli // ignore: cast_nullable_to_non_nullable
as int,receivedMilli: null == receivedMilli ? _self.receivedMilli : receivedMilli // ignore: cast_nullable_to_non_nullable
as int,changeMilli: null == changeMilli ? _self.changeMilli : changeMilli // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PosTotals].
extension PosTotalsPatterns on PosTotals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PosTotals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PosTotals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PosTotals value)  $default,){
final _that = this;
switch (_that) {
case _PosTotals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PosTotals value)?  $default,){
final _that = this;
switch (_that) {
case _PosTotals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int subtotalMilli,  int discountMilli,  int taxMilli,  int totalMilli,  int receivedMilli,  int changeMilli)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PosTotals() when $default != null:
return $default(_that.subtotalMilli,_that.discountMilli,_that.taxMilli,_that.totalMilli,_that.receivedMilli,_that.changeMilli);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int subtotalMilli,  int discountMilli,  int taxMilli,  int totalMilli,  int receivedMilli,  int changeMilli)  $default,) {final _that = this;
switch (_that) {
case _PosTotals():
return $default(_that.subtotalMilli,_that.discountMilli,_that.taxMilli,_that.totalMilli,_that.receivedMilli,_that.changeMilli);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int subtotalMilli,  int discountMilli,  int taxMilli,  int totalMilli,  int receivedMilli,  int changeMilli)?  $default,) {final _that = this;
switch (_that) {
case _PosTotals() when $default != null:
return $default(_that.subtotalMilli,_that.discountMilli,_that.taxMilli,_that.totalMilli,_that.receivedMilli,_that.changeMilli);case _:
  return null;

}
}

}

/// @nodoc


class _PosTotals implements PosTotals {
  const _PosTotals({this.subtotalMilli = 0, this.discountMilli = 0, this.taxMilli = 0, this.totalMilli = 0, this.receivedMilli = 0, this.changeMilli = 0});
  

@override@JsonKey() final  int subtotalMilli;
@override@JsonKey() final  int discountMilli;
@override@JsonKey() final  int taxMilli;
@override@JsonKey() final  int totalMilli;
@override@JsonKey() final  int receivedMilli;
@override@JsonKey() final  int changeMilli;

/// Create a copy of PosTotals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PosTotalsCopyWith<_PosTotals> get copyWith => __$PosTotalsCopyWithImpl<_PosTotals>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PosTotals&&(identical(other.subtotalMilli, subtotalMilli) || other.subtotalMilli == subtotalMilli)&&(identical(other.discountMilli, discountMilli) || other.discountMilli == discountMilli)&&(identical(other.taxMilli, taxMilli) || other.taxMilli == taxMilli)&&(identical(other.totalMilli, totalMilli) || other.totalMilli == totalMilli)&&(identical(other.receivedMilli, receivedMilli) || other.receivedMilli == receivedMilli)&&(identical(other.changeMilli, changeMilli) || other.changeMilli == changeMilli));
}


@override
int get hashCode => Object.hash(runtimeType,subtotalMilli,discountMilli,taxMilli,totalMilli,receivedMilli,changeMilli);

@override
String toString() {
  return 'PosTotals(subtotalMilli: $subtotalMilli, discountMilli: $discountMilli, taxMilli: $taxMilli, totalMilli: $totalMilli, receivedMilli: $receivedMilli, changeMilli: $changeMilli)';
}


}

/// @nodoc
abstract mixin class _$PosTotalsCopyWith<$Res> implements $PosTotalsCopyWith<$Res> {
  factory _$PosTotalsCopyWith(_PosTotals value, $Res Function(_PosTotals) _then) = __$PosTotalsCopyWithImpl;
@override @useResult
$Res call({
 int subtotalMilli, int discountMilli, int taxMilli, int totalMilli, int receivedMilli, int changeMilli
});




}
/// @nodoc
class __$PosTotalsCopyWithImpl<$Res>
    implements _$PosTotalsCopyWith<$Res> {
  __$PosTotalsCopyWithImpl(this._self, this._then);

  final _PosTotals _self;
  final $Res Function(_PosTotals) _then;

/// Create a copy of PosTotals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? subtotalMilli = null,Object? discountMilli = null,Object? taxMilli = null,Object? totalMilli = null,Object? receivedMilli = null,Object? changeMilli = null,}) {
  return _then(_PosTotals(
subtotalMilli: null == subtotalMilli ? _self.subtotalMilli : subtotalMilli // ignore: cast_nullable_to_non_nullable
as int,discountMilli: null == discountMilli ? _self.discountMilli : discountMilli // ignore: cast_nullable_to_non_nullable
as int,taxMilli: null == taxMilli ? _self.taxMilli : taxMilli // ignore: cast_nullable_to_non_nullable
as int,totalMilli: null == totalMilli ? _self.totalMilli : totalMilli // ignore: cast_nullable_to_non_nullable
as int,receivedMilli: null == receivedMilli ? _self.receivedMilli : receivedMilli // ignore: cast_nullable_to_non_nullable
as int,changeMilli: null == changeMilli ? _self.changeMilli : changeMilli // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
