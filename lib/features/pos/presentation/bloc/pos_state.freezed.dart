// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pos_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PosState {

 List<CartItem> get cart; PosTotals get totals; OrderType get orderType; PaymentMethod get paymentMethod; int? get tableId; String? get customerName; String? get customerPhone; String? get notes; PosProcessStatus get status; String? get message; Order? get lastOrder;
/// Create a copy of PosState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PosStateCopyWith<PosState> get copyWith => _$PosStateCopyWithImpl<PosState>(this as PosState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PosState&&const DeepCollectionEquality().equals(other.cart, cart)&&(identical(other.totals, totals) || other.totals == totals)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.tableId, tableId) || other.tableId == tableId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.lastOrder, lastOrder) || other.lastOrder == lastOrder));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(cart),totals,orderType,paymentMethod,tableId,customerName,customerPhone,notes,status,message,lastOrder);

@override
String toString() {
  return 'PosState(cart: $cart, totals: $totals, orderType: $orderType, paymentMethod: $paymentMethod, tableId: $tableId, customerName: $customerName, customerPhone: $customerPhone, notes: $notes, status: $status, message: $message, lastOrder: $lastOrder)';
}


}

/// @nodoc
abstract mixin class $PosStateCopyWith<$Res>  {
  factory $PosStateCopyWith(PosState value, $Res Function(PosState) _then) = _$PosStateCopyWithImpl;
@useResult
$Res call({
 List<CartItem> cart, PosTotals totals, OrderType orderType, PaymentMethod paymentMethod, int? tableId, String? customerName, String? customerPhone, String? notes, PosProcessStatus status, String? message, Order? lastOrder
});


$PosTotalsCopyWith<$Res> get totals;$OrderCopyWith<$Res>? get lastOrder;

}
/// @nodoc
class _$PosStateCopyWithImpl<$Res>
    implements $PosStateCopyWith<$Res> {
  _$PosStateCopyWithImpl(this._self, this._then);

  final PosState _self;
  final $Res Function(PosState) _then;

/// Create a copy of PosState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cart = null,Object? totals = null,Object? orderType = null,Object? paymentMethod = null,Object? tableId = freezed,Object? customerName = freezed,Object? customerPhone = freezed,Object? notes = freezed,Object? status = null,Object? message = freezed,Object? lastOrder = freezed,}) {
  return _then(_self.copyWith(
cart: null == cart ? _self.cart : cart // ignore: cast_nullable_to_non_nullable
as List<CartItem>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as PosTotals,orderType: null == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as OrderType,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,tableId: freezed == tableId ? _self.tableId : tableId // ignore: cast_nullable_to_non_nullable
as int?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,customerPhone: freezed == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PosProcessStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,lastOrder: freezed == lastOrder ? _self.lastOrder : lastOrder // ignore: cast_nullable_to_non_nullable
as Order?,
  ));
}
/// Create a copy of PosState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PosTotalsCopyWith<$Res> get totals {
  
  return $PosTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}/// Create a copy of PosState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res>? get lastOrder {
    if (_self.lastOrder == null) {
    return null;
  }

  return $OrderCopyWith<$Res>(_self.lastOrder!, (value) {
    return _then(_self.copyWith(lastOrder: value));
  });
}
}


/// Adds pattern-matching-related methods to [PosState].
extension PosStatePatterns on PosState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PosState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PosState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PosState value)  $default,){
final _that = this;
switch (_that) {
case _PosState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PosState value)?  $default,){
final _that = this;
switch (_that) {
case _PosState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CartItem> cart,  PosTotals totals,  OrderType orderType,  PaymentMethod paymentMethod,  int? tableId,  String? customerName,  String? customerPhone,  String? notes,  PosProcessStatus status,  String? message,  Order? lastOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PosState() when $default != null:
return $default(_that.cart,_that.totals,_that.orderType,_that.paymentMethod,_that.tableId,_that.customerName,_that.customerPhone,_that.notes,_that.status,_that.message,_that.lastOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CartItem> cart,  PosTotals totals,  OrderType orderType,  PaymentMethod paymentMethod,  int? tableId,  String? customerName,  String? customerPhone,  String? notes,  PosProcessStatus status,  String? message,  Order? lastOrder)  $default,) {final _that = this;
switch (_that) {
case _PosState():
return $default(_that.cart,_that.totals,_that.orderType,_that.paymentMethod,_that.tableId,_that.customerName,_that.customerPhone,_that.notes,_that.status,_that.message,_that.lastOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CartItem> cart,  PosTotals totals,  OrderType orderType,  PaymentMethod paymentMethod,  int? tableId,  String? customerName,  String? customerPhone,  String? notes,  PosProcessStatus status,  String? message,  Order? lastOrder)?  $default,) {final _that = this;
switch (_that) {
case _PosState() when $default != null:
return $default(_that.cart,_that.totals,_that.orderType,_that.paymentMethod,_that.tableId,_that.customerName,_that.customerPhone,_that.notes,_that.status,_that.message,_that.lastOrder);case _:
  return null;

}
}

}

/// @nodoc


class _PosState extends PosState {
  const _PosState({final  List<CartItem> cart = const <CartItem>[], this.totals = const PosTotals(), this.orderType = OrderType.dineIn, this.paymentMethod = PaymentMethod.cash, this.tableId, this.customerName, this.customerPhone, this.notes, this.status = PosProcessStatus.idle, this.message, this.lastOrder}): _cart = cart,super._();
  

 final  List<CartItem> _cart;
@override@JsonKey() List<CartItem> get cart {
  if (_cart is EqualUnmodifiableListView) return _cart;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cart);
}

@override@JsonKey() final  PosTotals totals;
@override@JsonKey() final  OrderType orderType;
@override@JsonKey() final  PaymentMethod paymentMethod;
@override final  int? tableId;
@override final  String? customerName;
@override final  String? customerPhone;
@override final  String? notes;
@override@JsonKey() final  PosProcessStatus status;
@override final  String? message;
@override final  Order? lastOrder;

/// Create a copy of PosState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PosStateCopyWith<_PosState> get copyWith => __$PosStateCopyWithImpl<_PosState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PosState&&const DeepCollectionEquality().equals(other._cart, _cart)&&(identical(other.totals, totals) || other.totals == totals)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.tableId, tableId) || other.tableId == tableId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.lastOrder, lastOrder) || other.lastOrder == lastOrder));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_cart),totals,orderType,paymentMethod,tableId,customerName,customerPhone,notes,status,message,lastOrder);

@override
String toString() {
  return 'PosState(cart: $cart, totals: $totals, orderType: $orderType, paymentMethod: $paymentMethod, tableId: $tableId, customerName: $customerName, customerPhone: $customerPhone, notes: $notes, status: $status, message: $message, lastOrder: $lastOrder)';
}


}

/// @nodoc
abstract mixin class _$PosStateCopyWith<$Res> implements $PosStateCopyWith<$Res> {
  factory _$PosStateCopyWith(_PosState value, $Res Function(_PosState) _then) = __$PosStateCopyWithImpl;
@override @useResult
$Res call({
 List<CartItem> cart, PosTotals totals, OrderType orderType, PaymentMethod paymentMethod, int? tableId, String? customerName, String? customerPhone, String? notes, PosProcessStatus status, String? message, Order? lastOrder
});


@override $PosTotalsCopyWith<$Res> get totals;@override $OrderCopyWith<$Res>? get lastOrder;

}
/// @nodoc
class __$PosStateCopyWithImpl<$Res>
    implements _$PosStateCopyWith<$Res> {
  __$PosStateCopyWithImpl(this._self, this._then);

  final _PosState _self;
  final $Res Function(_PosState) _then;

/// Create a copy of PosState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cart = null,Object? totals = null,Object? orderType = null,Object? paymentMethod = null,Object? tableId = freezed,Object? customerName = freezed,Object? customerPhone = freezed,Object? notes = freezed,Object? status = null,Object? message = freezed,Object? lastOrder = freezed,}) {
  return _then(_PosState(
cart: null == cart ? _self._cart : cart // ignore: cast_nullable_to_non_nullable
as List<CartItem>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as PosTotals,orderType: null == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as OrderType,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,tableId: freezed == tableId ? _self.tableId : tableId // ignore: cast_nullable_to_non_nullable
as int?,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,customerPhone: freezed == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PosProcessStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,lastOrder: freezed == lastOrder ? _self.lastOrder : lastOrder // ignore: cast_nullable_to_non_nullable
as Order?,
  ));
}

/// Create a copy of PosState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PosTotalsCopyWith<$Res> get totals {
  
  return $PosTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}/// Create a copy of PosState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res>? get lastOrder {
    if (_self.lastOrder == null) {
    return null;
  }

  return $OrderCopyWith<$Res>(_self.lastOrder!, (value) {
    return _then(_self.copyWith(lastOrder: value));
  });
}
}

// dart format on
