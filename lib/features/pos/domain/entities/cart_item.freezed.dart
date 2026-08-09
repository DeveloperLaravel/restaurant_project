// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CartItem {

 int get productId; String get productName; int get unitPriceMilli; int get quantity; int get additionsTotalMilli; int get discountMilli; String? get notes;
/// Create a copy of CartItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartItemCopyWith<CartItem> get copyWith => _$CartItemCopyWithImpl<CartItem>(this as CartItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.unitPriceMilli, unitPriceMilli) || other.unitPriceMilli == unitPriceMilli)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.additionsTotalMilli, additionsTotalMilli) || other.additionsTotalMilli == additionsTotalMilli)&&(identical(other.discountMilli, discountMilli) || other.discountMilli == discountMilli)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,productId,productName,unitPriceMilli,quantity,additionsTotalMilli,discountMilli,notes);

@override
String toString() {
  return 'CartItem(productId: $productId, productName: $productName, unitPriceMilli: $unitPriceMilli, quantity: $quantity, additionsTotalMilli: $additionsTotalMilli, discountMilli: $discountMilli, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $CartItemCopyWith<$Res>  {
  factory $CartItemCopyWith(CartItem value, $Res Function(CartItem) _then) = _$CartItemCopyWithImpl;
@useResult
$Res call({
 int productId, String productName, int unitPriceMilli, int quantity, int additionsTotalMilli, int discountMilli, String? notes
});




}
/// @nodoc
class _$CartItemCopyWithImpl<$Res>
    implements $CartItemCopyWith<$Res> {
  _$CartItemCopyWithImpl(this._self, this._then);

  final CartItem _self;
  final $Res Function(CartItem) _then;

/// Create a copy of CartItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? productName = null,Object? unitPriceMilli = null,Object? quantity = null,Object? additionsTotalMilli = null,Object? discountMilli = null,Object? notes = freezed,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,unitPriceMilli: null == unitPriceMilli ? _self.unitPriceMilli : unitPriceMilli // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,additionsTotalMilli: null == additionsTotalMilli ? _self.additionsTotalMilli : additionsTotalMilli // ignore: cast_nullable_to_non_nullable
as int,discountMilli: null == discountMilli ? _self.discountMilli : discountMilli // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CartItem].
extension CartItemPatterns on CartItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartItem value)  $default,){
final _that = this;
switch (_that) {
case _CartItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartItem value)?  $default,){
final _that = this;
switch (_that) {
case _CartItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int productId,  String productName,  int unitPriceMilli,  int quantity,  int additionsTotalMilli,  int discountMilli,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartItem() when $default != null:
return $default(_that.productId,_that.productName,_that.unitPriceMilli,_that.quantity,_that.additionsTotalMilli,_that.discountMilli,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int productId,  String productName,  int unitPriceMilli,  int quantity,  int additionsTotalMilli,  int discountMilli,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _CartItem():
return $default(_that.productId,_that.productName,_that.unitPriceMilli,_that.quantity,_that.additionsTotalMilli,_that.discountMilli,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int productId,  String productName,  int unitPriceMilli,  int quantity,  int additionsTotalMilli,  int discountMilli,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _CartItem() when $default != null:
return $default(_that.productId,_that.productName,_that.unitPriceMilli,_that.quantity,_that.additionsTotalMilli,_that.discountMilli,_that.notes);case _:
  return null;

}
}

}

/// @nodoc


class _CartItem extends CartItem {
  const _CartItem({required this.productId, required this.productName, required this.unitPriceMilli, this.quantity = 1, this.additionsTotalMilli = 0, this.discountMilli = 0, this.notes}): super._();
  

@override final  int productId;
@override final  String productName;
@override final  int unitPriceMilli;
@override@JsonKey() final  int quantity;
@override@JsonKey() final  int additionsTotalMilli;
@override@JsonKey() final  int discountMilli;
@override final  String? notes;

/// Create a copy of CartItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartItemCopyWith<_CartItem> get copyWith => __$CartItemCopyWithImpl<_CartItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.unitPriceMilli, unitPriceMilli) || other.unitPriceMilli == unitPriceMilli)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.additionsTotalMilli, additionsTotalMilli) || other.additionsTotalMilli == additionsTotalMilli)&&(identical(other.discountMilli, discountMilli) || other.discountMilli == discountMilli)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,productId,productName,unitPriceMilli,quantity,additionsTotalMilli,discountMilli,notes);

@override
String toString() {
  return 'CartItem(productId: $productId, productName: $productName, unitPriceMilli: $unitPriceMilli, quantity: $quantity, additionsTotalMilli: $additionsTotalMilli, discountMilli: $discountMilli, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$CartItemCopyWith<$Res> implements $CartItemCopyWith<$Res> {
  factory _$CartItemCopyWith(_CartItem value, $Res Function(_CartItem) _then) = __$CartItemCopyWithImpl;
@override @useResult
$Res call({
 int productId, String productName, int unitPriceMilli, int quantity, int additionsTotalMilli, int discountMilli, String? notes
});




}
/// @nodoc
class __$CartItemCopyWithImpl<$Res>
    implements _$CartItemCopyWith<$Res> {
  __$CartItemCopyWithImpl(this._self, this._then);

  final _CartItem _self;
  final $Res Function(_CartItem) _then;

/// Create a copy of CartItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? productName = null,Object? unitPriceMilli = null,Object? quantity = null,Object? additionsTotalMilli = null,Object? discountMilli = null,Object? notes = freezed,}) {
  return _then(_CartItem(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,unitPriceMilli: null == unitPriceMilli ? _self.unitPriceMilli : unitPriceMilli // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,additionsTotalMilli: null == additionsTotalMilli ? _self.additionsTotalMilli : additionsTotalMilli // ignore: cast_nullable_to_non_nullable
as int,discountMilli: null == discountMilli ? _self.discountMilli : discountMilli // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
