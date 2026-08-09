// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sales_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SalesReport {

 DateTime get from; DateTime get to; int get ordersCount; int get subtotalMilli; int get discountsMilli; int get taxesMilli; int get totalSalesMilli; PaymentReport get payment; List<ProductSalesReport> get topProducts;
/// Create a copy of SalesReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalesReportCopyWith<SalesReport> get copyWith => _$SalesReportCopyWithImpl<SalesReport>(this as SalesReport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SalesReport&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.ordersCount, ordersCount) || other.ordersCount == ordersCount)&&(identical(other.subtotalMilli, subtotalMilli) || other.subtotalMilli == subtotalMilli)&&(identical(other.discountsMilli, discountsMilli) || other.discountsMilli == discountsMilli)&&(identical(other.taxesMilli, taxesMilli) || other.taxesMilli == taxesMilli)&&(identical(other.totalSalesMilli, totalSalesMilli) || other.totalSalesMilli == totalSalesMilli)&&(identical(other.payment, payment) || other.payment == payment)&&const DeepCollectionEquality().equals(other.topProducts, topProducts));
}


@override
int get hashCode => Object.hash(runtimeType,from,to,ordersCount,subtotalMilli,discountsMilli,taxesMilli,totalSalesMilli,payment,const DeepCollectionEquality().hash(topProducts));

@override
String toString() {
  return 'SalesReport(from: $from, to: $to, ordersCount: $ordersCount, subtotalMilli: $subtotalMilli, discountsMilli: $discountsMilli, taxesMilli: $taxesMilli, totalSalesMilli: $totalSalesMilli, payment: $payment, topProducts: $topProducts)';
}


}

/// @nodoc
abstract mixin class $SalesReportCopyWith<$Res>  {
  factory $SalesReportCopyWith(SalesReport value, $Res Function(SalesReport) _then) = _$SalesReportCopyWithImpl;
@useResult
$Res call({
 DateTime from, DateTime to, int ordersCount, int subtotalMilli, int discountsMilli, int taxesMilli, int totalSalesMilli, PaymentReport payment, List<ProductSalesReport> topProducts
});


$PaymentReportCopyWith<$Res> get payment;

}
/// @nodoc
class _$SalesReportCopyWithImpl<$Res>
    implements $SalesReportCopyWith<$Res> {
  _$SalesReportCopyWithImpl(this._self, this._then);

  final SalesReport _self;
  final $Res Function(SalesReport) _then;

/// Create a copy of SalesReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? ordersCount = null,Object? subtotalMilli = null,Object? discountsMilli = null,Object? taxesMilli = null,Object? totalSalesMilli = null,Object? payment = null,Object? topProducts = null,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,ordersCount: null == ordersCount ? _self.ordersCount : ordersCount // ignore: cast_nullable_to_non_nullable
as int,subtotalMilli: null == subtotalMilli ? _self.subtotalMilli : subtotalMilli // ignore: cast_nullable_to_non_nullable
as int,discountsMilli: null == discountsMilli ? _self.discountsMilli : discountsMilli // ignore: cast_nullable_to_non_nullable
as int,taxesMilli: null == taxesMilli ? _self.taxesMilli : taxesMilli // ignore: cast_nullable_to_non_nullable
as int,totalSalesMilli: null == totalSalesMilli ? _self.totalSalesMilli : totalSalesMilli // ignore: cast_nullable_to_non_nullable
as int,payment: null == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as PaymentReport,topProducts: null == topProducts ? _self.topProducts : topProducts // ignore: cast_nullable_to_non_nullable
as List<ProductSalesReport>,
  ));
}
/// Create a copy of SalesReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentReportCopyWith<$Res> get payment {
  
  return $PaymentReportCopyWith<$Res>(_self.payment, (value) {
    return _then(_self.copyWith(payment: value));
  });
}
}


/// Adds pattern-matching-related methods to [SalesReport].
extension SalesReportPatterns on SalesReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SalesReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SalesReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SalesReport value)  $default,){
final _that = this;
switch (_that) {
case _SalesReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SalesReport value)?  $default,){
final _that = this;
switch (_that) {
case _SalesReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime from,  DateTime to,  int ordersCount,  int subtotalMilli,  int discountsMilli,  int taxesMilli,  int totalSalesMilli,  PaymentReport payment,  List<ProductSalesReport> topProducts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SalesReport() when $default != null:
return $default(_that.from,_that.to,_that.ordersCount,_that.subtotalMilli,_that.discountsMilli,_that.taxesMilli,_that.totalSalesMilli,_that.payment,_that.topProducts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime from,  DateTime to,  int ordersCount,  int subtotalMilli,  int discountsMilli,  int taxesMilli,  int totalSalesMilli,  PaymentReport payment,  List<ProductSalesReport> topProducts)  $default,) {final _that = this;
switch (_that) {
case _SalesReport():
return $default(_that.from,_that.to,_that.ordersCount,_that.subtotalMilli,_that.discountsMilli,_that.taxesMilli,_that.totalSalesMilli,_that.payment,_that.topProducts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime from,  DateTime to,  int ordersCount,  int subtotalMilli,  int discountsMilli,  int taxesMilli,  int totalSalesMilli,  PaymentReport payment,  List<ProductSalesReport> topProducts)?  $default,) {final _that = this;
switch (_that) {
case _SalesReport() when $default != null:
return $default(_that.from,_that.to,_that.ordersCount,_that.subtotalMilli,_that.discountsMilli,_that.taxesMilli,_that.totalSalesMilli,_that.payment,_that.topProducts);case _:
  return null;

}
}

}

/// @nodoc


class _SalesReport extends SalesReport {
  const _SalesReport({required this.from, required this.to, this.ordersCount = 0, this.subtotalMilli = 0, this.discountsMilli = 0, this.taxesMilli = 0, this.totalSalesMilli = 0, this.payment = const PaymentReport(), final  List<ProductSalesReport> topProducts = const <ProductSalesReport>[]}): _topProducts = topProducts,super._();
  

@override final  DateTime from;
@override final  DateTime to;
@override@JsonKey() final  int ordersCount;
@override@JsonKey() final  int subtotalMilli;
@override@JsonKey() final  int discountsMilli;
@override@JsonKey() final  int taxesMilli;
@override@JsonKey() final  int totalSalesMilli;
@override@JsonKey() final  PaymentReport payment;
 final  List<ProductSalesReport> _topProducts;
@override@JsonKey() List<ProductSalesReport> get topProducts {
  if (_topProducts is EqualUnmodifiableListView) return _topProducts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topProducts);
}


/// Create a copy of SalesReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalesReportCopyWith<_SalesReport> get copyWith => __$SalesReportCopyWithImpl<_SalesReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SalesReport&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.ordersCount, ordersCount) || other.ordersCount == ordersCount)&&(identical(other.subtotalMilli, subtotalMilli) || other.subtotalMilli == subtotalMilli)&&(identical(other.discountsMilli, discountsMilli) || other.discountsMilli == discountsMilli)&&(identical(other.taxesMilli, taxesMilli) || other.taxesMilli == taxesMilli)&&(identical(other.totalSalesMilli, totalSalesMilli) || other.totalSalesMilli == totalSalesMilli)&&(identical(other.payment, payment) || other.payment == payment)&&const DeepCollectionEquality().equals(other._topProducts, _topProducts));
}


@override
int get hashCode => Object.hash(runtimeType,from,to,ordersCount,subtotalMilli,discountsMilli,taxesMilli,totalSalesMilli,payment,const DeepCollectionEquality().hash(_topProducts));

@override
String toString() {
  return 'SalesReport(from: $from, to: $to, ordersCount: $ordersCount, subtotalMilli: $subtotalMilli, discountsMilli: $discountsMilli, taxesMilli: $taxesMilli, totalSalesMilli: $totalSalesMilli, payment: $payment, topProducts: $topProducts)';
}


}

/// @nodoc
abstract mixin class _$SalesReportCopyWith<$Res> implements $SalesReportCopyWith<$Res> {
  factory _$SalesReportCopyWith(_SalesReport value, $Res Function(_SalesReport) _then) = __$SalesReportCopyWithImpl;
@override @useResult
$Res call({
 DateTime from, DateTime to, int ordersCount, int subtotalMilli, int discountsMilli, int taxesMilli, int totalSalesMilli, PaymentReport payment, List<ProductSalesReport> topProducts
});


@override $PaymentReportCopyWith<$Res> get payment;

}
/// @nodoc
class __$SalesReportCopyWithImpl<$Res>
    implements _$SalesReportCopyWith<$Res> {
  __$SalesReportCopyWithImpl(this._self, this._then);

  final _SalesReport _self;
  final $Res Function(_SalesReport) _then;

/// Create a copy of SalesReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? ordersCount = null,Object? subtotalMilli = null,Object? discountsMilli = null,Object? taxesMilli = null,Object? totalSalesMilli = null,Object? payment = null,Object? topProducts = null,}) {
  return _then(_SalesReport(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,ordersCount: null == ordersCount ? _self.ordersCount : ordersCount // ignore: cast_nullable_to_non_nullable
as int,subtotalMilli: null == subtotalMilli ? _self.subtotalMilli : subtotalMilli // ignore: cast_nullable_to_non_nullable
as int,discountsMilli: null == discountsMilli ? _self.discountsMilli : discountsMilli // ignore: cast_nullable_to_non_nullable
as int,taxesMilli: null == taxesMilli ? _self.taxesMilli : taxesMilli // ignore: cast_nullable_to_non_nullable
as int,totalSalesMilli: null == totalSalesMilli ? _self.totalSalesMilli : totalSalesMilli // ignore: cast_nullable_to_non_nullable
as int,payment: null == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as PaymentReport,topProducts: null == topProducts ? _self._topProducts : topProducts // ignore: cast_nullable_to_non_nullable
as List<ProductSalesReport>,
  ));
}

/// Create a copy of SalesReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentReportCopyWith<$Res> get payment {
  
  return $PaymentReportCopyWith<$Res>(_self.payment, (value) {
    return _then(_self.copyWith(payment: value));
  });
}
}

// dart format on
