// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Order {

 int get id; String get uuid; String get invoiceNumber; OrderType get type; OrderStatus get status; PaymentMethod get paymentMethod; int? get tableId; List<OrderItem> get items; int get subtotalMilli; int get discountMilli; int get taxMilli; int get totalMilli; int get receivedMilli; int get changeMilli; String? get customerName; String? get customerPhone; String? get notes; DateTime get createdAt; DateTime? get completedAt; DateTime? get cancelledAt;
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCopyWith<Order> get copyWith => _$OrderCopyWithImpl<Order>(this as Order, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Order&&(identical(other.id, id) || other.id == id)&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.tableId, tableId) || other.tableId == tableId)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.subtotalMilli, subtotalMilli) || other.subtotalMilli == subtotalMilli)&&(identical(other.discountMilli, discountMilli) || other.discountMilli == discountMilli)&&(identical(other.taxMilli, taxMilli) || other.taxMilli == taxMilli)&&(identical(other.totalMilli, totalMilli) || other.totalMilli == totalMilli)&&(identical(other.receivedMilli, receivedMilli) || other.receivedMilli == receivedMilli)&&(identical(other.changeMilli, changeMilli) || other.changeMilli == changeMilli)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,uuid,invoiceNumber,type,status,paymentMethod,tableId,const DeepCollectionEquality().hash(items),subtotalMilli,discountMilli,taxMilli,totalMilli,receivedMilli,changeMilli,customerName,customerPhone,notes,createdAt,completedAt,cancelledAt]);

@override
String toString() {
  return 'Order(id: $id, uuid: $uuid, invoiceNumber: $invoiceNumber, type: $type, status: $status, paymentMethod: $paymentMethod, tableId: $tableId, items: $items, subtotalMilli: $subtotalMilli, discountMilli: $discountMilli, taxMilli: $taxMilli, totalMilli: $totalMilli, receivedMilli: $receivedMilli, changeMilli: $changeMilli, customerName: $customerName, customerPhone: $customerPhone, notes: $notes, createdAt: $createdAt, completedAt: $completedAt, cancelledAt: $cancelledAt)';
}


}

/// @nodoc
abstract mixin class $OrderCopyWith<$Res>  {
  factory $OrderCopyWith(Order value, $Res Function(Order) _then) = _$OrderCopyWithImpl;
@useResult
$Res call({
 int id, String uuid, String invoiceNumber, OrderType type, OrderStatus status, PaymentMethod paymentMethod, int? tableId, List<OrderItem> items, int subtotalMilli, int discountMilli, int taxMilli, int totalMilli, int receivedMilli, int changeMilli, String? customerName, String? customerPhone, String? notes, DateTime createdAt, DateTime? completedAt, DateTime? cancelledAt
});




}
/// @nodoc
class _$OrderCopyWithImpl<$Res>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._self, this._then);

  final Order _self;
  final $Res Function(Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? uuid = null,Object? invoiceNumber = null,Object? type = null,Object? status = null,Object? paymentMethod = null,Object? tableId = freezed,Object? items = null,Object? subtotalMilli = null,Object? discountMilli = null,Object? taxMilli = null,Object? totalMilli = null,Object? receivedMilli = null,Object? changeMilli = null,Object? customerName = freezed,Object? customerPhone = freezed,Object? notes = freezed,Object? createdAt = null,Object? completedAt = freezed,Object? cancelledAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OrderType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,tableId: freezed == tableId ? _self.tableId : tableId // ignore: cast_nullable_to_non_nullable
as int?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItem>,subtotalMilli: null == subtotalMilli ? _self.subtotalMilli : subtotalMilli // ignore: cast_nullable_to_non_nullable
as int,discountMilli: null == discountMilli ? _self.discountMilli : discountMilli // ignore: cast_nullable_to_non_nullable
as int,taxMilli: null == taxMilli ? _self.taxMilli : taxMilli // ignore: cast_nullable_to_non_nullable
as int,totalMilli: null == totalMilli ? _self.totalMilli : totalMilli // ignore: cast_nullable_to_non_nullable
as int,receivedMilli: null == receivedMilli ? _self.receivedMilli : receivedMilli // ignore: cast_nullable_to_non_nullable
as int,changeMilli: null == changeMilli ? _self.changeMilli : changeMilli // ignore: cast_nullable_to_non_nullable
as int,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,customerPhone: freezed == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Order].
extension OrderPatterns on Order {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Order value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Order value)  $default,){
final _that = this;
switch (_that) {
case _Order():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Order value)?  $default,){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String uuid,  String invoiceNumber,  OrderType type,  OrderStatus status,  PaymentMethod paymentMethod,  int? tableId,  List<OrderItem> items,  int subtotalMilli,  int discountMilli,  int taxMilli,  int totalMilli,  int receivedMilli,  int changeMilli,  String? customerName,  String? customerPhone,  String? notes,  DateTime createdAt,  DateTime? completedAt,  DateTime? cancelledAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.id,_that.uuid,_that.invoiceNumber,_that.type,_that.status,_that.paymentMethod,_that.tableId,_that.items,_that.subtotalMilli,_that.discountMilli,_that.taxMilli,_that.totalMilli,_that.receivedMilli,_that.changeMilli,_that.customerName,_that.customerPhone,_that.notes,_that.createdAt,_that.completedAt,_that.cancelledAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String uuid,  String invoiceNumber,  OrderType type,  OrderStatus status,  PaymentMethod paymentMethod,  int? tableId,  List<OrderItem> items,  int subtotalMilli,  int discountMilli,  int taxMilli,  int totalMilli,  int receivedMilli,  int changeMilli,  String? customerName,  String? customerPhone,  String? notes,  DateTime createdAt,  DateTime? completedAt,  DateTime? cancelledAt)  $default,) {final _that = this;
switch (_that) {
case _Order():
return $default(_that.id,_that.uuid,_that.invoiceNumber,_that.type,_that.status,_that.paymentMethod,_that.tableId,_that.items,_that.subtotalMilli,_that.discountMilli,_that.taxMilli,_that.totalMilli,_that.receivedMilli,_that.changeMilli,_that.customerName,_that.customerPhone,_that.notes,_that.createdAt,_that.completedAt,_that.cancelledAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String uuid,  String invoiceNumber,  OrderType type,  OrderStatus status,  PaymentMethod paymentMethod,  int? tableId,  List<OrderItem> items,  int subtotalMilli,  int discountMilli,  int taxMilli,  int totalMilli,  int receivedMilli,  int changeMilli,  String? customerName,  String? customerPhone,  String? notes,  DateTime createdAt,  DateTime? completedAt,  DateTime? cancelledAt)?  $default,) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.id,_that.uuid,_that.invoiceNumber,_that.type,_that.status,_that.paymentMethod,_that.tableId,_that.items,_that.subtotalMilli,_that.discountMilli,_that.taxMilli,_that.totalMilli,_that.receivedMilli,_that.changeMilli,_that.customerName,_that.customerPhone,_that.notes,_that.createdAt,_that.completedAt,_that.cancelledAt);case _:
  return null;

}
}

}

/// @nodoc


class _Order extends Order {
  const _Order({required this.id, required this.uuid, required this.invoiceNumber, this.type = OrderType.dineIn, this.status = OrderStatus.completed, this.paymentMethod = PaymentMethod.cash, this.tableId, final  List<OrderItem> items = const <OrderItem>[], this.subtotalMilli = 0, this.discountMilli = 0, this.taxMilli = 0, this.totalMilli = 0, this.receivedMilli = 0, this.changeMilli = 0, this.customerName, this.customerPhone, this.notes, required this.createdAt, this.completedAt, this.cancelledAt}): _items = items,super._();
  

@override final  int id;
@override final  String uuid;
@override final  String invoiceNumber;
@override@JsonKey() final  OrderType type;
@override@JsonKey() final  OrderStatus status;
@override@JsonKey() final  PaymentMethod paymentMethod;
@override final  int? tableId;
 final  List<OrderItem> _items;
@override@JsonKey() List<OrderItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int subtotalMilli;
@override@JsonKey() final  int discountMilli;
@override@JsonKey() final  int taxMilli;
@override@JsonKey() final  int totalMilli;
@override@JsonKey() final  int receivedMilli;
@override@JsonKey() final  int changeMilli;
@override final  String? customerName;
@override final  String? customerPhone;
@override final  String? notes;
@override final  DateTime createdAt;
@override final  DateTime? completedAt;
@override final  DateTime? cancelledAt;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCopyWith<_Order> get copyWith => __$OrderCopyWithImpl<_Order>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Order&&(identical(other.id, id) || other.id == id)&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.tableId, tableId) || other.tableId == tableId)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.subtotalMilli, subtotalMilli) || other.subtotalMilli == subtotalMilli)&&(identical(other.discountMilli, discountMilli) || other.discountMilli == discountMilli)&&(identical(other.taxMilli, taxMilli) || other.taxMilli == taxMilli)&&(identical(other.totalMilli, totalMilli) || other.totalMilli == totalMilli)&&(identical(other.receivedMilli, receivedMilli) || other.receivedMilli == receivedMilli)&&(identical(other.changeMilli, changeMilli) || other.changeMilli == changeMilli)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,uuid,invoiceNumber,type,status,paymentMethod,tableId,const DeepCollectionEquality().hash(_items),subtotalMilli,discountMilli,taxMilli,totalMilli,receivedMilli,changeMilli,customerName,customerPhone,notes,createdAt,completedAt,cancelledAt]);

@override
String toString() {
  return 'Order(id: $id, uuid: $uuid, invoiceNumber: $invoiceNumber, type: $type, status: $status, paymentMethod: $paymentMethod, tableId: $tableId, items: $items, subtotalMilli: $subtotalMilli, discountMilli: $discountMilli, taxMilli: $taxMilli, totalMilli: $totalMilli, receivedMilli: $receivedMilli, changeMilli: $changeMilli, customerName: $customerName, customerPhone: $customerPhone, notes: $notes, createdAt: $createdAt, completedAt: $completedAt, cancelledAt: $cancelledAt)';
}


}

/// @nodoc
abstract mixin class _$OrderCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$OrderCopyWith(_Order value, $Res Function(_Order) _then) = __$OrderCopyWithImpl;
@override @useResult
$Res call({
 int id, String uuid, String invoiceNumber, OrderType type, OrderStatus status, PaymentMethod paymentMethod, int? tableId, List<OrderItem> items, int subtotalMilli, int discountMilli, int taxMilli, int totalMilli, int receivedMilli, int changeMilli, String? customerName, String? customerPhone, String? notes, DateTime createdAt, DateTime? completedAt, DateTime? cancelledAt
});




}
/// @nodoc
class __$OrderCopyWithImpl<$Res>
    implements _$OrderCopyWith<$Res> {
  __$OrderCopyWithImpl(this._self, this._then);

  final _Order _self;
  final $Res Function(_Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? uuid = null,Object? invoiceNumber = null,Object? type = null,Object? status = null,Object? paymentMethod = null,Object? tableId = freezed,Object? items = null,Object? subtotalMilli = null,Object? discountMilli = null,Object? taxMilli = null,Object? totalMilli = null,Object? receivedMilli = null,Object? changeMilli = null,Object? customerName = freezed,Object? customerPhone = freezed,Object? notes = freezed,Object? createdAt = null,Object? completedAt = freezed,Object? cancelledAt = freezed,}) {
  return _then(_Order(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OrderType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,tableId: freezed == tableId ? _self.tableId : tableId // ignore: cast_nullable_to_non_nullable
as int?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItem>,subtotalMilli: null == subtotalMilli ? _self.subtotalMilli : subtotalMilli // ignore: cast_nullable_to_non_nullable
as int,discountMilli: null == discountMilli ? _self.discountMilli : discountMilli // ignore: cast_nullable_to_non_nullable
as int,taxMilli: null == taxMilli ? _self.taxMilli : taxMilli // ignore: cast_nullable_to_non_nullable
as int,totalMilli: null == totalMilli ? _self.totalMilli : totalMilli // ignore: cast_nullable_to_non_nullable
as int,receivedMilli: null == receivedMilli ? _self.receivedMilli : receivedMilli // ignore: cast_nullable_to_non_nullable
as int,changeMilli: null == changeMilli ? _self.changeMilli : changeMilli // ignore: cast_nullable_to_non_nullable
as int,customerName: freezed == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String?,customerPhone: freezed == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
