// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PosEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PosEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PosEvent()';
}


}

/// @nodoc
class $PosEventCopyWith<$Res>  {
$PosEventCopyWith(PosEvent _, $Res Function(PosEvent) __);
}


/// Adds pattern-matching-related methods to [PosEvent].
extension PosEventPatterns on PosEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _ProductAdded value)?  productAdded,TResult Function( _QuantityIncreased value)?  quantityIncreased,TResult Function( _QuantityDecreased value)?  quantityDecreased,TResult Function( _ItemRemoved value)?  itemRemoved,TResult Function( _ItemNoteChanged value)?  itemNoteChanged,TResult Function( _DiscountChanged value)?  discountChanged,TResult Function( _TaxChanged value)?  taxChanged,TResult Function( _OrderTypeChanged value)?  orderTypeChanged,TResult Function( _PaymentMethodChanged value)?  paymentMethodChanged,TResult Function( _ReceivedChanged value)?  receivedChanged,TResult Function( _CustomerChanged value)?  customerChanged,TResult Function( _OrderNoteChanged value)?  orderNoteChanged,TResult Function( _TableChanged value)?  tableChanged,TResult Function( _ClearRequested value)?  clearRequested,TResult Function( _CheckoutRequested value)?  checkoutRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _ProductAdded() when productAdded != null:
return productAdded(_that);case _QuantityIncreased() when quantityIncreased != null:
return quantityIncreased(_that);case _QuantityDecreased() when quantityDecreased != null:
return quantityDecreased(_that);case _ItemRemoved() when itemRemoved != null:
return itemRemoved(_that);case _ItemNoteChanged() when itemNoteChanged != null:
return itemNoteChanged(_that);case _DiscountChanged() when discountChanged != null:
return discountChanged(_that);case _TaxChanged() when taxChanged != null:
return taxChanged(_that);case _OrderTypeChanged() when orderTypeChanged != null:
return orderTypeChanged(_that);case _PaymentMethodChanged() when paymentMethodChanged != null:
return paymentMethodChanged(_that);case _ReceivedChanged() when receivedChanged != null:
return receivedChanged(_that);case _CustomerChanged() when customerChanged != null:
return customerChanged(_that);case _OrderNoteChanged() when orderNoteChanged != null:
return orderNoteChanged(_that);case _TableChanged() when tableChanged != null:
return tableChanged(_that);case _ClearRequested() when clearRequested != null:
return clearRequested(_that);case _CheckoutRequested() when checkoutRequested != null:
return checkoutRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _ProductAdded value)  productAdded,required TResult Function( _QuantityIncreased value)  quantityIncreased,required TResult Function( _QuantityDecreased value)  quantityDecreased,required TResult Function( _ItemRemoved value)  itemRemoved,required TResult Function( _ItemNoteChanged value)  itemNoteChanged,required TResult Function( _DiscountChanged value)  discountChanged,required TResult Function( _TaxChanged value)  taxChanged,required TResult Function( _OrderTypeChanged value)  orderTypeChanged,required TResult Function( _PaymentMethodChanged value)  paymentMethodChanged,required TResult Function( _ReceivedChanged value)  receivedChanged,required TResult Function( _CustomerChanged value)  customerChanged,required TResult Function( _OrderNoteChanged value)  orderNoteChanged,required TResult Function( _TableChanged value)  tableChanged,required TResult Function( _ClearRequested value)  clearRequested,required TResult Function( _CheckoutRequested value)  checkoutRequested,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _ProductAdded():
return productAdded(_that);case _QuantityIncreased():
return quantityIncreased(_that);case _QuantityDecreased():
return quantityDecreased(_that);case _ItemRemoved():
return itemRemoved(_that);case _ItemNoteChanged():
return itemNoteChanged(_that);case _DiscountChanged():
return discountChanged(_that);case _TaxChanged():
return taxChanged(_that);case _OrderTypeChanged():
return orderTypeChanged(_that);case _PaymentMethodChanged():
return paymentMethodChanged(_that);case _ReceivedChanged():
return receivedChanged(_that);case _CustomerChanged():
return customerChanged(_that);case _OrderNoteChanged():
return orderNoteChanged(_that);case _TableChanged():
return tableChanged(_that);case _ClearRequested():
return clearRequested(_that);case _CheckoutRequested():
return checkoutRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _ProductAdded value)?  productAdded,TResult? Function( _QuantityIncreased value)?  quantityIncreased,TResult? Function( _QuantityDecreased value)?  quantityDecreased,TResult? Function( _ItemRemoved value)?  itemRemoved,TResult? Function( _ItemNoteChanged value)?  itemNoteChanged,TResult? Function( _DiscountChanged value)?  discountChanged,TResult? Function( _TaxChanged value)?  taxChanged,TResult? Function( _OrderTypeChanged value)?  orderTypeChanged,TResult? Function( _PaymentMethodChanged value)?  paymentMethodChanged,TResult? Function( _ReceivedChanged value)?  receivedChanged,TResult? Function( _CustomerChanged value)?  customerChanged,TResult? Function( _OrderNoteChanged value)?  orderNoteChanged,TResult? Function( _TableChanged value)?  tableChanged,TResult? Function( _ClearRequested value)?  clearRequested,TResult? Function( _CheckoutRequested value)?  checkoutRequested,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _ProductAdded() when productAdded != null:
return productAdded(_that);case _QuantityIncreased() when quantityIncreased != null:
return quantityIncreased(_that);case _QuantityDecreased() when quantityDecreased != null:
return quantityDecreased(_that);case _ItemRemoved() when itemRemoved != null:
return itemRemoved(_that);case _ItemNoteChanged() when itemNoteChanged != null:
return itemNoteChanged(_that);case _DiscountChanged() when discountChanged != null:
return discountChanged(_that);case _TaxChanged() when taxChanged != null:
return taxChanged(_that);case _OrderTypeChanged() when orderTypeChanged != null:
return orderTypeChanged(_that);case _PaymentMethodChanged() when paymentMethodChanged != null:
return paymentMethodChanged(_that);case _ReceivedChanged() when receivedChanged != null:
return receivedChanged(_that);case _CustomerChanged() when customerChanged != null:
return customerChanged(_that);case _OrderNoteChanged() when orderNoteChanged != null:
return orderNoteChanged(_that);case _TableChanged() when tableChanged != null:
return tableChanged(_that);case _ClearRequested() when clearRequested != null:
return clearRequested(_that);case _CheckoutRequested() when checkoutRequested != null:
return checkoutRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( int productId,  String productName,  int unitPriceMilli)?  productAdded,TResult Function( int productId)?  quantityIncreased,TResult Function( int productId)?  quantityDecreased,TResult Function( int productId)?  itemRemoved,TResult Function( int productId,  String? notes)?  itemNoteChanged,TResult Function( int discountMilli)?  discountChanged,TResult Function( int taxMilli)?  taxChanged,TResult Function( OrderType value)?  orderTypeChanged,TResult Function( PaymentMethod value)?  paymentMethodChanged,TResult Function( int value)?  receivedChanged,TResult Function( String? name,  String? phone)?  customerChanged,TResult Function( String? notes)?  orderNoteChanged,TResult Function( int? tableId)?  tableChanged,TResult Function()?  clearRequested,TResult Function( bool printAfterSave)?  checkoutRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _ProductAdded() when productAdded != null:
return productAdded(_that.productId,_that.productName,_that.unitPriceMilli);case _QuantityIncreased() when quantityIncreased != null:
return quantityIncreased(_that.productId);case _QuantityDecreased() when quantityDecreased != null:
return quantityDecreased(_that.productId);case _ItemRemoved() when itemRemoved != null:
return itemRemoved(_that.productId);case _ItemNoteChanged() when itemNoteChanged != null:
return itemNoteChanged(_that.productId,_that.notes);case _DiscountChanged() when discountChanged != null:
return discountChanged(_that.discountMilli);case _TaxChanged() when taxChanged != null:
return taxChanged(_that.taxMilli);case _OrderTypeChanged() when orderTypeChanged != null:
return orderTypeChanged(_that.value);case _PaymentMethodChanged() when paymentMethodChanged != null:
return paymentMethodChanged(_that.value);case _ReceivedChanged() when receivedChanged != null:
return receivedChanged(_that.value);case _CustomerChanged() when customerChanged != null:
return customerChanged(_that.name,_that.phone);case _OrderNoteChanged() when orderNoteChanged != null:
return orderNoteChanged(_that.notes);case _TableChanged() when tableChanged != null:
return tableChanged(_that.tableId);case _ClearRequested() when clearRequested != null:
return clearRequested();case _CheckoutRequested() when checkoutRequested != null:
return checkoutRequested(_that.printAfterSave);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( int productId,  String productName,  int unitPriceMilli)  productAdded,required TResult Function( int productId)  quantityIncreased,required TResult Function( int productId)  quantityDecreased,required TResult Function( int productId)  itemRemoved,required TResult Function( int productId,  String? notes)  itemNoteChanged,required TResult Function( int discountMilli)  discountChanged,required TResult Function( int taxMilli)  taxChanged,required TResult Function( OrderType value)  orderTypeChanged,required TResult Function( PaymentMethod value)  paymentMethodChanged,required TResult Function( int value)  receivedChanged,required TResult Function( String? name,  String? phone)  customerChanged,required TResult Function( String? notes)  orderNoteChanged,required TResult Function( int? tableId)  tableChanged,required TResult Function()  clearRequested,required TResult Function( bool printAfterSave)  checkoutRequested,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _ProductAdded():
return productAdded(_that.productId,_that.productName,_that.unitPriceMilli);case _QuantityIncreased():
return quantityIncreased(_that.productId);case _QuantityDecreased():
return quantityDecreased(_that.productId);case _ItemRemoved():
return itemRemoved(_that.productId);case _ItemNoteChanged():
return itemNoteChanged(_that.productId,_that.notes);case _DiscountChanged():
return discountChanged(_that.discountMilli);case _TaxChanged():
return taxChanged(_that.taxMilli);case _OrderTypeChanged():
return orderTypeChanged(_that.value);case _PaymentMethodChanged():
return paymentMethodChanged(_that.value);case _ReceivedChanged():
return receivedChanged(_that.value);case _CustomerChanged():
return customerChanged(_that.name,_that.phone);case _OrderNoteChanged():
return orderNoteChanged(_that.notes);case _TableChanged():
return tableChanged(_that.tableId);case _ClearRequested():
return clearRequested();case _CheckoutRequested():
return checkoutRequested(_that.printAfterSave);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( int productId,  String productName,  int unitPriceMilli)?  productAdded,TResult? Function( int productId)?  quantityIncreased,TResult? Function( int productId)?  quantityDecreased,TResult? Function( int productId)?  itemRemoved,TResult? Function( int productId,  String? notes)?  itemNoteChanged,TResult? Function( int discountMilli)?  discountChanged,TResult? Function( int taxMilli)?  taxChanged,TResult? Function( OrderType value)?  orderTypeChanged,TResult? Function( PaymentMethod value)?  paymentMethodChanged,TResult? Function( int value)?  receivedChanged,TResult? Function( String? name,  String? phone)?  customerChanged,TResult? Function( String? notes)?  orderNoteChanged,TResult? Function( int? tableId)?  tableChanged,TResult? Function()?  clearRequested,TResult? Function( bool printAfterSave)?  checkoutRequested,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _ProductAdded() when productAdded != null:
return productAdded(_that.productId,_that.productName,_that.unitPriceMilli);case _QuantityIncreased() when quantityIncreased != null:
return quantityIncreased(_that.productId);case _QuantityDecreased() when quantityDecreased != null:
return quantityDecreased(_that.productId);case _ItemRemoved() when itemRemoved != null:
return itemRemoved(_that.productId);case _ItemNoteChanged() when itemNoteChanged != null:
return itemNoteChanged(_that.productId,_that.notes);case _DiscountChanged() when discountChanged != null:
return discountChanged(_that.discountMilli);case _TaxChanged() when taxChanged != null:
return taxChanged(_that.taxMilli);case _OrderTypeChanged() when orderTypeChanged != null:
return orderTypeChanged(_that.value);case _PaymentMethodChanged() when paymentMethodChanged != null:
return paymentMethodChanged(_that.value);case _ReceivedChanged() when receivedChanged != null:
return receivedChanged(_that.value);case _CustomerChanged() when customerChanged != null:
return customerChanged(_that.name,_that.phone);case _OrderNoteChanged() when orderNoteChanged != null:
return orderNoteChanged(_that.notes);case _TableChanged() when tableChanged != null:
return tableChanged(_that.tableId);case _ClearRequested() when clearRequested != null:
return clearRequested();case _CheckoutRequested() when checkoutRequested != null:
return checkoutRequested(_that.printAfterSave);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements PosEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PosEvent.started()';
}


}




/// @nodoc


class _ProductAdded implements PosEvent {
  const _ProductAdded({required this.productId, required this.productName, required this.unitPriceMilli});
  

 final  int productId;
 final  String productName;
 final  int unitPriceMilli;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductAddedCopyWith<_ProductAdded> get copyWith => __$ProductAddedCopyWithImpl<_ProductAdded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductAdded&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.unitPriceMilli, unitPriceMilli) || other.unitPriceMilli == unitPriceMilli));
}


@override
int get hashCode => Object.hash(runtimeType,productId,productName,unitPriceMilli);

@override
String toString() {
  return 'PosEvent.productAdded(productId: $productId, productName: $productName, unitPriceMilli: $unitPriceMilli)';
}


}

/// @nodoc
abstract mixin class _$ProductAddedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$ProductAddedCopyWith(_ProductAdded value, $Res Function(_ProductAdded) _then) = __$ProductAddedCopyWithImpl;
@useResult
$Res call({
 int productId, String productName, int unitPriceMilli
});




}
/// @nodoc
class __$ProductAddedCopyWithImpl<$Res>
    implements _$ProductAddedCopyWith<$Res> {
  __$ProductAddedCopyWithImpl(this._self, this._then);

  final _ProductAdded _self;
  final $Res Function(_ProductAdded) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? productName = null,Object? unitPriceMilli = null,}) {
  return _then(_ProductAdded(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,unitPriceMilli: null == unitPriceMilli ? _self.unitPriceMilli : unitPriceMilli // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _QuantityIncreased implements PosEvent {
  const _QuantityIncreased(this.productId);
  

 final  int productId;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuantityIncreasedCopyWith<_QuantityIncreased> get copyWith => __$QuantityIncreasedCopyWithImpl<_QuantityIncreased>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuantityIncreased&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode => Object.hash(runtimeType,productId);

@override
String toString() {
  return 'PosEvent.quantityIncreased(productId: $productId)';
}


}

/// @nodoc
abstract mixin class _$QuantityIncreasedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$QuantityIncreasedCopyWith(_QuantityIncreased value, $Res Function(_QuantityIncreased) _then) = __$QuantityIncreasedCopyWithImpl;
@useResult
$Res call({
 int productId
});




}
/// @nodoc
class __$QuantityIncreasedCopyWithImpl<$Res>
    implements _$QuantityIncreasedCopyWith<$Res> {
  __$QuantityIncreasedCopyWithImpl(this._self, this._then);

  final _QuantityIncreased _self;
  final $Res Function(_QuantityIncreased) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,}) {
  return _then(_QuantityIncreased(
null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _QuantityDecreased implements PosEvent {
  const _QuantityDecreased(this.productId);
  

 final  int productId;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuantityDecreasedCopyWith<_QuantityDecreased> get copyWith => __$QuantityDecreasedCopyWithImpl<_QuantityDecreased>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuantityDecreased&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode => Object.hash(runtimeType,productId);

@override
String toString() {
  return 'PosEvent.quantityDecreased(productId: $productId)';
}


}

/// @nodoc
abstract mixin class _$QuantityDecreasedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$QuantityDecreasedCopyWith(_QuantityDecreased value, $Res Function(_QuantityDecreased) _then) = __$QuantityDecreasedCopyWithImpl;
@useResult
$Res call({
 int productId
});




}
/// @nodoc
class __$QuantityDecreasedCopyWithImpl<$Res>
    implements _$QuantityDecreasedCopyWith<$Res> {
  __$QuantityDecreasedCopyWithImpl(this._self, this._then);

  final _QuantityDecreased _self;
  final $Res Function(_QuantityDecreased) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,}) {
  return _then(_QuantityDecreased(
null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ItemRemoved implements PosEvent {
  const _ItemRemoved(this.productId);
  

 final  int productId;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemRemovedCopyWith<_ItemRemoved> get copyWith => __$ItemRemovedCopyWithImpl<_ItemRemoved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemRemoved&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode => Object.hash(runtimeType,productId);

@override
String toString() {
  return 'PosEvent.itemRemoved(productId: $productId)';
}


}

/// @nodoc
abstract mixin class _$ItemRemovedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$ItemRemovedCopyWith(_ItemRemoved value, $Res Function(_ItemRemoved) _then) = __$ItemRemovedCopyWithImpl;
@useResult
$Res call({
 int productId
});




}
/// @nodoc
class __$ItemRemovedCopyWithImpl<$Res>
    implements _$ItemRemovedCopyWith<$Res> {
  __$ItemRemovedCopyWithImpl(this._self, this._then);

  final _ItemRemoved _self;
  final $Res Function(_ItemRemoved) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,}) {
  return _then(_ItemRemoved(
null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ItemNoteChanged implements PosEvent {
  const _ItemNoteChanged({required this.productId, this.notes});
  

 final  int productId;
 final  String? notes;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemNoteChangedCopyWith<_ItemNoteChanged> get copyWith => __$ItemNoteChangedCopyWithImpl<_ItemNoteChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemNoteChanged&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,productId,notes);

@override
String toString() {
  return 'PosEvent.itemNoteChanged(productId: $productId, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ItemNoteChangedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$ItemNoteChangedCopyWith(_ItemNoteChanged value, $Res Function(_ItemNoteChanged) _then) = __$ItemNoteChangedCopyWithImpl;
@useResult
$Res call({
 int productId, String? notes
});




}
/// @nodoc
class __$ItemNoteChangedCopyWithImpl<$Res>
    implements _$ItemNoteChangedCopyWith<$Res> {
  __$ItemNoteChangedCopyWithImpl(this._self, this._then);

  final _ItemNoteChanged _self;
  final $Res Function(_ItemNoteChanged) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? notes = freezed,}) {
  return _then(_ItemNoteChanged(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _DiscountChanged implements PosEvent {
  const _DiscountChanged(this.discountMilli);
  

 final  int discountMilli;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscountChangedCopyWith<_DiscountChanged> get copyWith => __$DiscountChangedCopyWithImpl<_DiscountChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscountChanged&&(identical(other.discountMilli, discountMilli) || other.discountMilli == discountMilli));
}


@override
int get hashCode => Object.hash(runtimeType,discountMilli);

@override
String toString() {
  return 'PosEvent.discountChanged(discountMilli: $discountMilli)';
}


}

/// @nodoc
abstract mixin class _$DiscountChangedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$DiscountChangedCopyWith(_DiscountChanged value, $Res Function(_DiscountChanged) _then) = __$DiscountChangedCopyWithImpl;
@useResult
$Res call({
 int discountMilli
});




}
/// @nodoc
class __$DiscountChangedCopyWithImpl<$Res>
    implements _$DiscountChangedCopyWith<$Res> {
  __$DiscountChangedCopyWithImpl(this._self, this._then);

  final _DiscountChanged _self;
  final $Res Function(_DiscountChanged) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? discountMilli = null,}) {
  return _then(_DiscountChanged(
null == discountMilli ? _self.discountMilli : discountMilli // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _TaxChanged implements PosEvent {
  const _TaxChanged(this.taxMilli);
  

 final  int taxMilli;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaxChangedCopyWith<_TaxChanged> get copyWith => __$TaxChangedCopyWithImpl<_TaxChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaxChanged&&(identical(other.taxMilli, taxMilli) || other.taxMilli == taxMilli));
}


@override
int get hashCode => Object.hash(runtimeType,taxMilli);

@override
String toString() {
  return 'PosEvent.taxChanged(taxMilli: $taxMilli)';
}


}

/// @nodoc
abstract mixin class _$TaxChangedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$TaxChangedCopyWith(_TaxChanged value, $Res Function(_TaxChanged) _then) = __$TaxChangedCopyWithImpl;
@useResult
$Res call({
 int taxMilli
});




}
/// @nodoc
class __$TaxChangedCopyWithImpl<$Res>
    implements _$TaxChangedCopyWith<$Res> {
  __$TaxChangedCopyWithImpl(this._self, this._then);

  final _TaxChanged _self;
  final $Res Function(_TaxChanged) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taxMilli = null,}) {
  return _then(_TaxChanged(
null == taxMilli ? _self.taxMilli : taxMilli // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _OrderTypeChanged implements PosEvent {
  const _OrderTypeChanged(this.value);
  

 final  OrderType value;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderTypeChangedCopyWith<_OrderTypeChanged> get copyWith => __$OrderTypeChangedCopyWithImpl<_OrderTypeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderTypeChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'PosEvent.orderTypeChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$OrderTypeChangedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$OrderTypeChangedCopyWith(_OrderTypeChanged value, $Res Function(_OrderTypeChanged) _then) = __$OrderTypeChangedCopyWithImpl;
@useResult
$Res call({
 OrderType value
});




}
/// @nodoc
class __$OrderTypeChangedCopyWithImpl<$Res>
    implements _$OrderTypeChangedCopyWith<$Res> {
  __$OrderTypeChangedCopyWithImpl(this._self, this._then);

  final _OrderTypeChanged _self;
  final $Res Function(_OrderTypeChanged) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_OrderTypeChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as OrderType,
  ));
}


}

/// @nodoc


class _PaymentMethodChanged implements PosEvent {
  const _PaymentMethodChanged(this.value);
  

 final  PaymentMethod value;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentMethodChangedCopyWith<_PaymentMethodChanged> get copyWith => __$PaymentMethodChangedCopyWithImpl<_PaymentMethodChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentMethodChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'PosEvent.paymentMethodChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$PaymentMethodChangedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$PaymentMethodChangedCopyWith(_PaymentMethodChanged value, $Res Function(_PaymentMethodChanged) _then) = __$PaymentMethodChangedCopyWithImpl;
@useResult
$Res call({
 PaymentMethod value
});




}
/// @nodoc
class __$PaymentMethodChangedCopyWithImpl<$Res>
    implements _$PaymentMethodChangedCopyWith<$Res> {
  __$PaymentMethodChangedCopyWithImpl(this._self, this._then);

  final _PaymentMethodChanged _self;
  final $Res Function(_PaymentMethodChanged) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_PaymentMethodChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as PaymentMethod,
  ));
}


}

/// @nodoc


class _ReceivedChanged implements PosEvent {
  const _ReceivedChanged(this.value);
  

 final  int value;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceivedChangedCopyWith<_ReceivedChanged> get copyWith => __$ReceivedChangedCopyWithImpl<_ReceivedChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceivedChanged&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'PosEvent.receivedChanged(value: $value)';
}


}

/// @nodoc
abstract mixin class _$ReceivedChangedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$ReceivedChangedCopyWith(_ReceivedChanged value, $Res Function(_ReceivedChanged) _then) = __$ReceivedChangedCopyWithImpl;
@useResult
$Res call({
 int value
});




}
/// @nodoc
class __$ReceivedChangedCopyWithImpl<$Res>
    implements _$ReceivedChangedCopyWith<$Res> {
  __$ReceivedChangedCopyWithImpl(this._self, this._then);

  final _ReceivedChanged _self;
  final $Res Function(_ReceivedChanged) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_ReceivedChanged(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _CustomerChanged implements PosEvent {
  const _CustomerChanged({this.name, this.phone});
  

 final  String? name;
 final  String? phone;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerChangedCopyWith<_CustomerChanged> get copyWith => __$CustomerChangedCopyWithImpl<_CustomerChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerChanged&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode => Object.hash(runtimeType,name,phone);

@override
String toString() {
  return 'PosEvent.customerChanged(name: $name, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$CustomerChangedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$CustomerChangedCopyWith(_CustomerChanged value, $Res Function(_CustomerChanged) _then) = __$CustomerChangedCopyWithImpl;
@useResult
$Res call({
 String? name, String? phone
});




}
/// @nodoc
class __$CustomerChangedCopyWithImpl<$Res>
    implements _$CustomerChangedCopyWith<$Res> {
  __$CustomerChangedCopyWithImpl(this._self, this._then);

  final _CustomerChanged _self;
  final $Res Function(_CustomerChanged) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? phone = freezed,}) {
  return _then(_CustomerChanged(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _OrderNoteChanged implements PosEvent {
  const _OrderNoteChanged(this.notes);
  

 final  String? notes;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderNoteChangedCopyWith<_OrderNoteChanged> get copyWith => __$OrderNoteChangedCopyWithImpl<_OrderNoteChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderNoteChanged&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,notes);

@override
String toString() {
  return 'PosEvent.orderNoteChanged(notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$OrderNoteChangedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$OrderNoteChangedCopyWith(_OrderNoteChanged value, $Res Function(_OrderNoteChanged) _then) = __$OrderNoteChangedCopyWithImpl;
@useResult
$Res call({
 String? notes
});




}
/// @nodoc
class __$OrderNoteChangedCopyWithImpl<$Res>
    implements _$OrderNoteChangedCopyWith<$Res> {
  __$OrderNoteChangedCopyWithImpl(this._self, this._then);

  final _OrderNoteChanged _self;
  final $Res Function(_OrderNoteChanged) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notes = freezed,}) {
  return _then(_OrderNoteChanged(
freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _TableChanged implements PosEvent {
  const _TableChanged(this.tableId);
  

 final  int? tableId;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TableChangedCopyWith<_TableChanged> get copyWith => __$TableChangedCopyWithImpl<_TableChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TableChanged&&(identical(other.tableId, tableId) || other.tableId == tableId));
}


@override
int get hashCode => Object.hash(runtimeType,tableId);

@override
String toString() {
  return 'PosEvent.tableChanged(tableId: $tableId)';
}


}

/// @nodoc
abstract mixin class _$TableChangedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$TableChangedCopyWith(_TableChanged value, $Res Function(_TableChanged) _then) = __$TableChangedCopyWithImpl;
@useResult
$Res call({
 int? tableId
});




}
/// @nodoc
class __$TableChangedCopyWithImpl<$Res>
    implements _$TableChangedCopyWith<$Res> {
  __$TableChangedCopyWithImpl(this._self, this._then);

  final _TableChanged _self;
  final $Res Function(_TableChanged) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tableId = freezed,}) {
  return _then(_TableChanged(
freezed == tableId ? _self.tableId : tableId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class _ClearRequested implements PosEvent {
  const _ClearRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PosEvent.clearRequested()';
}


}




/// @nodoc


class _CheckoutRequested implements PosEvent {
  const _CheckoutRequested({this.printAfterSave = true});
  

@JsonKey() final  bool printAfterSave;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutRequestedCopyWith<_CheckoutRequested> get copyWith => __$CheckoutRequestedCopyWithImpl<_CheckoutRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutRequested&&(identical(other.printAfterSave, printAfterSave) || other.printAfterSave == printAfterSave));
}


@override
int get hashCode => Object.hash(runtimeType,printAfterSave);

@override
String toString() {
  return 'PosEvent.checkoutRequested(printAfterSave: $printAfterSave)';
}


}

/// @nodoc
abstract mixin class _$CheckoutRequestedCopyWith<$Res> implements $PosEventCopyWith<$Res> {
  factory _$CheckoutRequestedCopyWith(_CheckoutRequested value, $Res Function(_CheckoutRequested) _then) = __$CheckoutRequestedCopyWithImpl;
@useResult
$Res call({
 bool printAfterSave
});




}
/// @nodoc
class __$CheckoutRequestedCopyWithImpl<$Res>
    implements _$CheckoutRequestedCopyWith<$Res> {
  __$CheckoutRequestedCopyWithImpl(this._self, this._then);

  final _CheckoutRequested _self;
  final $Res Function(_CheckoutRequested) _then;

/// Create a copy of PosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? printAfterSave = null,}) {
  return _then(_CheckoutRequested(
printAfterSave: null == printAfterSave ? _self.printAfterSave : printAfterSave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
